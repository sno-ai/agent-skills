#!/usr/bin/env bash
# Tests for check.sh step 1 (private paths): a .gitignore name with no slash in it
# matches at any depth, and a name that matches a folder ignores everything inside
# that folder too, so a private path nested in a folder, or a folder named like a
# private file, must be refused the same way the root one is. Every path created
# here is asserted on by name, so dropping any one pattern fails this test, and a
# lookalike name must still pass.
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

# A throwaway repo holding the real check.sh; gitleaks and the generated-files
# step are stubbed out, since only the private-path step is under test.
mkdir -p "$tmp/bin" "$tmp/repo/scripts"
printf '#!/bin/sh\nexit 0\n' > "$tmp/bin/gitleaks"
chmod +x "$tmp/bin/gitleaks"
cp -- "$script_dir/check.sh" "$tmp/repo/scripts/check.sh"
printf '#!/usr/bin/env bash\nexit 0\n' > "$tmp/repo/scripts/build.sh"
printf 'units: [pl]\n' > "$tmp/repo/registry.yaml"
cd "$tmp/repo"
git init -q
git config user.email test@example.invalid
git config user.name test
git add -A
git commit -qm base
base="$(git rev-parse HEAD)"

run_check() { # echoes the exit code; stderr lands in $tmp/err
    local rc=0
    PATH="$tmp/bin:$PATH" bash scripts/check.sh "$base" >"$tmp/out" 2>"$tmp/err" || rc=$?
    printf '%s' "$rc"
}

# Create every path in "$@" with private content, commit them in one commit, and
# require check.sh to refuse each one by name.
assert_refused() { # $1 = test name, rest = paths
    local name="$1" path missing=""
    shift
    git reset -q --hard "$base"
    for path in "$@"; do
        mkdir -p -- "$(dirname -- "$path")"
        printf 'private\n' > "$path"
    done
    git add -A -f
    git commit -qm refused
    local rc
    rc="$(run_check)"
    for path in "$@"; do
        grep -qF -- "private path: $path" "$tmp/err" || missing="$missing $path"
    done
    if [[ "$rc" == 1 && -z "$missing" ]]; then
        pass "$name"
    else
        fail "$name" "exit $rc; not refused:$missing; stderr: $(cat "$tmp/err")"
    fi
}

# Every unanchored private name nested in a folder, and every private name used
# as a folder itself, at the root and nested.
assert_refused 'nested and folder-named private paths are refused' \
    notes/ai-doc/secret.md notes/openspec/secret.md notes/staging/secret.md \
    notes/dev-scripts/secret.sh notes/.claude/settings.json notes/.codex/config.toml \
    other/ai-doc other/openspec other/staging other/dev-scripts other/.claude other/.codex \
    notes/CLAUDE.md CLAUDE.md/inside.md deep/notes/CLAUDE.md/inside.md \
    notes/TODO.md.bak TODO.md/inside.md deep/TODO.md.bak/inside.md \
    other/.env .env/production notes/.env/production \
    other/.env.local .env.local/inside notes/.env.local/inside \
    notes/cert.pem cert.pem/inside notes/cert.key cert.key/inside \
    notes/cert.p12 cert.p12/inside notes/cert.pfx cert.pfx/inside \
    other/.npmrc .npmrc/inside notes/.npmrc/inside \
    tests/inside deploy.sh/inside scripts/publish.sh/inside \
    scripts/e2e/inside scripts/fixtures/inside scripts/selftest/inside \
    skills/a/b/docs/secret.md skills/a/b/tests/secret.md skills/a/b/sidecar/secret.md \
    skills/a/b/PRD-secret.md skills/a/b/PRDfoo/inside.md \
    skills/a/reports/secret.md skills/reports/secret.md \
    skills/a/prd/secret.md skills/prd/secret.md \
    skills/a/PROBE-RESULTS.txt skills/PROBE-RESULTS.txt \
    skills/a/LESSIONS.md skills/LESSIONS.md/inside.md skills/b/LESSIONS.md/inside.md \
    skills/x.private.y skills/a/y.private.z \
    skills/a/y.sha256 skills/x.sha256/inside \
    skills/a/.managed-by-sno-skills skills/.managed-by-sno-skills/inside

# The same names at the root, and the anchored names as plain files.
assert_refused 'root and anchored private paths are refused' \
    ai-doc openspec staging dev-scripts .claude .codex \
    CLAUDE.md TODO.md .env .env.local cert.pem cert.key cert.p12 cert.pfx .npmrc \
    tests deploy.sh scripts/publish.sh scripts/e2e scripts/fixtures scripts/selftest

# Lookalike names are not private: only the exact component names are, anchored
# names stay at the root, and .env.example is the one allowed env file.
git reset -q --hard "$base"
for path in notes/my-CLAUDE.md notes/CLAUDE.md.bak other/CLAUDE.md.bak/inside.md \
            notes/ai-doc-notes/readme.md notes/staging-notes/readme.md notes/.clauderc \
            notes/.codexrc notes/TODO.txt notes/.envrc .env.example notes/.env.example \
            notes/cert.pem.bak notes/my.pem.txt other/tests/inside.md other/deploy.sh \
            skills/a/reports.txt skills/a/docs/secret.md; do
    mkdir -p -- "$(dirname -- "$path")"
    printf 'public\n' > "$path"
done
git add -A
git commit -qm lookalikes
rc="$(run_check)"
if [[ "$rc" == 0 ]]; then
    pass 'lookalike names still pass'
else
    fail 'lookalike names still pass' "exit $rc; stderr: $(cat "$tmp/err")"
fi

printf '%d tests, %d failures\n' "$test_no" "$failures"
[[ "$failures" -eq 0 ]]
