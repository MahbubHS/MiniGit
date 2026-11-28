#!/bin/sh
set -eu

program=${1:-./minigit}
tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT HUP INT TERM

"$program" --help >"$tmpdir/help.out"
grep -Fq 'Usage:' "$tmpdir/help.out"

"$program" --version >"$tmpdir/version.out"
grep -Fq 'MiniGit 0.1.0' "$tmpdir/version.out"

if "$program" invalid >"$tmpdir/invalid.out" 2>&1; then
    echo "Expected an invalid command to fail" >&2
    exit 1
fi
grep -Fq 'Usage:' "$tmpdir/invalid.out"

echo "CLI smoke tests passed."
