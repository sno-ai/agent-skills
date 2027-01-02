#!/usr/bin/env bash
# Tests for check-unit.sh's symlink scan: a link in public-bin/ may climb with
# .. to anywhere inside the unit, but a link anywhere else is refused when its
# target contains a .. component, because each skill folder is copied on its
# own and such a link would dangle in the copy. Absolute, escaping and
# dangling links are refused everywhere, public-bin/ included.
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

# A throwaway repo holding the real check-unit.sh and one minimal unit; only
# the symlink scan is under test, so the unit's self-test just exits 0.
unit="$tmp/repo/skills/H-reporting-and-visibility/demo"
mkdir -p "$tmp/repo/scripts" "$unit/skill/scripts/selftest" "$unit/skill/sub" \
         "$unit/overlay/codex" "$unit/public-bin"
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
printf '#!/usr/bin/env bash\nexit 0\n' > "$unit/skill/scripts/tool"
printf 'shared\n' > "$unit/skill/shared-real.md"
printf 'shared\n' > "$unit/overlay/codex/shared.md"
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

expect_pass() { # name
    local rc; rc="$(run_check)"
    if [[ "$rc" == 0 ]]; then
        pass "$1"
    else
        fail "$1" "exit $rc; stderr: $(cat "$tmp/err")"
    fi
}

expect_refused() { # name, text the refusal must name
    local rc; rc="$(run_check)"
    if [[ "$rc" == 1 ]] && grep -q 'unsafe symlinks' "$tmp/err" &&
       grep -qF "$2" "$tmp/err"; then
        pass "$1"
    else
        fail "$1" "exit $rc; stderr: $(cat "$tmp/err")"
    fi
}

# The nine links in the tree today: public-bin/ climbing into skill/.
ln -s ../skill/scripts/tool "$unit/public-bin/tool"
expect_pass 'a public-bin link with .. into the unit passes'

# Only a link directly in public-bin/ may climb; sno setup refuses deeper ones.
mkdir -p "$unit/public-bin/sub"
ln -s ../../skill/scripts/tool "$unit/public-bin/sub/tool"
expect_refused 'a link deeper in public-bin with .. is refused' \
    'public-bin/sub/tool: symlink target ../../skill/scripts/tool'
rm -rf -- "$unit/public-bin/sub"

# The same climb from a skill folder dangles once that folder is copied alone.
ln -s ../overlay/codex/shared.md "$unit/skill/shared.md"
expect_refused 'a skill link with .. to overlay is refused' \
    'skill/shared.md: symlink target ../overlay/codex/shared.md'
rm -- "$unit/skill/shared.md"

# .. is refused outside public-bin/ even when it stays inside the skill folder.
ln -s ../shared-real.md "$unit/skill/sub/link"
expect_refused 'a skill link with .. staying inside skill is refused' \
    'skill/sub/link: symlink target ../shared-real.md'
rm -- "$unit/skill/sub/link"

# An overlay folder is copied on its own too.
ln -s ../../skill/shared-real.md "$unit/overlay/codex/link"
expect_refused 'an overlay link with .. is refused' \
    'overlay/codex/link: symlink target ../../skill/shared-real.md'
rm -- "$unit/overlay/codex/link"

# A public-bin folder nested inside skill/ is not the unit public-bin/.
mkdir -p "$unit/skill/public-bin"
ln -s ../../overlay/codex/shared.md "$unit/skill/public-bin/link"
expect_refused 'a nested public-bin link with .. is refused' \
    'skill/public-bin/link: symlink target ../../overlay/codex/shared.md'
rm -rf -- "$unit/skill/public-bin"

# A plain relative link inside the skill folder still passes.
ln -s scripts/tool "$unit/skill/tool-link"
expect_pass 'a skill link without .. passes'
rm -- "$unit/skill/tool-link"

# Absolute, escaping and dangling links stay refused, in public-bin/ too.
ln -s /etc/hosts "$unit/skill/evil"
expect_refused 'an absolute skill link is refused' \
    'skill/evil: absolute symlink target /etc/hosts'
rm -- "$unit/skill/evil"
ln -s /etc/hosts "$unit/public-bin/evil"
expect_refused 'an absolute public-bin link is refused' \
    'public-bin/evil: absolute symlink target /etc/hosts'
rm -- "$unit/public-bin/evil"
ln -s ../../../../etc "$unit/public-bin/evil"
expect_refused 'an escaping public-bin link is refused' \
    'public-bin/evil: symlink target ../../../../etc resolves outside the payload'
rm -- "$unit/public-bin/evil"
ln -s scripts/nope "$unit/skill/evil"
expect_refused 'a dangling skill link is refused' \
    'skill/evil: symlink target scripts/nope does not exist in the payload'
rm -- "$unit/skill/evil"

# public-bin itself is not a link in public-bin/: its own .. is refused.
rm -- "$unit/public-bin/tool"
rmdir -- "$unit/public-bin"
ln -s skill/../skill/scripts "$unit/public-bin"
expect_refused 'a public-bin link itself with .. is refused' \
    'public-bin: symlink target skill/../skill/scripts'
rm -- "$unit/public-bin"
mkdir -- "$unit/public-bin"
ln -s ../skill/scripts/tool "$unit/public-bin/tool"
expect_pass 'the restored public-bin link passes again'

printf '%d tests, %d failures\n' "$test_no" "$failures"
[[ "$failures" -eq 0 ]]
