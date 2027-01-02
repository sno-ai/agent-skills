#!/usr/bin/env bash
# Tests for check-unit.sh's personal-bindings scan: a pattern hidden in a binary
# file (a NUL byte anywhere in it) must be refused the same way the plain-text
# one is, and a clean binary file must still pass.
set -Eeuo pipefail

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf -- "$tmp"' EXIT

failures=0
test_no=0
pass() { test_no=$((test_no + 1)); printf 'ok %d - %s\n' "$test_no" "$1"; }
fail() {
    test_no=$((test_no + 1)); failures=$((failures + 1))
    printf 'not ok %d - %s\n' "$test_no" "$1"
    [[ -z "${2:-}" ]] || printf '#   %s\n' "$2"
}

# A throwaway repo holding the real check-unit.sh and one minimal unit; only the
# personal-bindings scan is under test, so the unit's self-test just exits 0.
unit="$tmp/repo/skills/H-reporting-and-visibility/demo"
mkdir -p "$tmp/repo/scripts" "$unit/skill/scripts/selftest"
cp -- "$script_dir/check-unit.sh" "$script_dir/validate-requirements.py" \
      "$script_dir/requirements-contract.json" "$tmp/repo/scripts/"
printf 'units:\n  demo: {cat: H, tier: candidate}\n' > "$tmp/repo/registry.yaml"
printf 'MIT\n' > "$tmp/repo/LICENSE"
printf 'notice\n' > "$tmp/repo/NOTICE"
cat > "$unit/skill/SKILL.md" <<'EOF'
---
name: demo
description: demo unit
requires:
  programs: []
  harness:
    - {slot: 4.shell, need: required}
---
# Demo
EOF
printf '#!/usr/bin/env bash\nexit 0\n' > "$unit/skill/scripts/selftest/run-selftest.sh"
cd "$tmp/repo"
git init -q
git config user.email test@example.invalid
git config user.name test
git add -A
git commit -qm base

run_check() { # echoes the exit code; stderr lands in $tmp/err
    local rc=0
    bash scripts/check-unit.sh demo >"$tmp/out" 2>"$tmp/err" || rc=$?
    printf '%s' "$rc"
}

# Split so this file itself carries no absolute home path for check.sh to refuse.
home_path="/ho""me/alice/private"

# A home path inside a binary file is refused, and the hit is named.
printf 'x\0%s\0y' "$home_path" > "$unit/skill/blob.bin"
rc="$(run_check)"
if [[ "$rc" == 1 ]] && grep -q 'personal bindings' "$tmp/err" &&
   grep -qF "skill/blob.bin:1:${home_path%/private}" "$tmp/err"; then
    pass 'a home path in a binary file is refused'
else
    fail 'a home path in a binary file is refused' "exit $rc; stderr: $(cat "$tmp/err")"
fi

# Another pattern class in a binary file is refused too, not only home paths.
rm -- "$unit/skill/blob.bin"
printf 'x\0model gpt-5 here\0y' > "$unit/skill/blob.bin"
rc="$(run_check)"
if [[ "$rc" == 1 ]] && grep -q 'skill/blob.bin:1:gpt-5' "$tmp/err"; then
    pass 'a model name in a binary file is refused'
else
    fail 'a model name in a binary file is refused' "exit $rc; stderr: $(cat "$tmp/err")"
fi

# A model name touching high bytes is refused even under a UTF-8 locale, where
# grep would otherwise read a high byte as a letter and \b would miss the match.
rm -- "$unit/skill/blob.bin"
printf '\223\245gpt-5\303\0y' > "$unit/skill/blob.bin"
rc="$(export LC_ALL=C.UTF-8; run_check)"
if [[ "$rc" == 1 ]] && grep -q 'skill/blob.bin:1:gpt-5' "$tmp/err"; then
    pass 'a model name beside high bytes is refused under a UTF-8 locale'
else
    fail 'a model name beside high bytes is refused under a UTF-8 locale' "exit $rc; stderr: $(cat "$tmp/err")"
fi

# The plain-text hit is still refused.
rm -- "$unit/skill/blob.bin"
printf '%s\n' "$home_path" > "$unit/skill/notes.txt"
rc="$(run_check)"
if [[ "$rc" == 1 ]] && grep -qF "skill/notes.txt:1:${home_path%/private}" "$tmp/err"; then
    pass 'a home path in a text file is still refused'
else
    fail 'a home path in a text file is still refused' "exit $rc; stderr: $(cat "$tmp/err")"
fi

# Korean text is refused like Chinese: Hangul syllables sit outside the Han
# ranges the scan started with. Escapes, so this file holds no CJK itself.
printf 'text \355\225\234\352\265\255 here\n' > "$unit/skill/notes.txt"
rc="$(run_check)"
if [[ "$rc" == 1 ]] && grep -q 'non-English characters' "$tmp/err" &&
   grep -q 'skill/notes.txt:1:' "$tmp/err"; then
    pass 'Korean syllables are refused'
else
    fail 'Korean syllables are refused' "exit $rc; stderr: $(cat "$tmp/err")"
fi

# Compatibility jamo and a CJK extension-plane character are refused too.
printf 'text \343\204\261 and \360\240\200\200 here\n' > "$unit/skill/notes.txt"
rc="$(run_check)"
if [[ "$rc" == 1 ]] && grep -q 'non-English characters' "$tmp/err"; then
    pass 'compatibility jamo and CJK extension characters are refused'
else
    fail 'compatibility jamo and CJK extension characters are refused' "exit $rc; stderr: $(cat "$tmp/err")"
fi

# A clean binary file passes: binary alone is not a refusal.
rm -- "$unit/skill/notes.txt"
printf 'x\0clean bytes\0y' > "$unit/skill/blob.bin"
rc="$(run_check)"
if [[ "$rc" == 0 ]]; then
    pass 'a clean binary file still passes'
else
    fail 'a clean binary file still passes' "exit $rc; stderr: $(cat "$tmp/err")"
fi

printf '%d tests, %d failures\n' "$test_no" "$failures"
[[ "$failures" -eq 0 ]]
