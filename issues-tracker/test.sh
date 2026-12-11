#!/usr/bin/env bash
# Self-check for install.sh. gh is stubbed, so nothing touches GitHub.
set -euo pipefail

root="$(cd "$(dirname "$0")" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

mkdir "$tmp/repo" "$tmp/bin"
echo mine > "$tmp/repo/CLAUDE.md"
printf '#!/bin/sh\necho "$@" >> "%s/gh.log"\n' "$tmp" > "$tmp/bin/gh"
chmod +x "$tmp/bin/gh"

PATH="$tmp/bin:$PATH" "$root/install.sh" "$tmp/repo" --github > /dev/null

[ "$(cat "$tmp/repo/CLAUDE.md")" = mine ]
cmp "$root/template/docs/agents/issue-tracker.md" "$tmp/repo/docs/agents/issue-tracker.md"
cmp "$root/template/.github/ISSUE_TEMPLATE/ticket.md" "$tmp/repo/.github/ISSUE_TEMPLATE/ticket.md"
[ "$(grep -c '^label create' "$tmp/gh.log")" = 11 ]
grep -q '^repo edit' "$tmp/gh.log"
echo ok
