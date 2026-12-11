#!/usr/bin/env bash
# Copy the template into a repo. Existing files are never overwritten.
set -euo pipefail

usage="usage: install.sh <repo-dir> [--github]"
src="$(cd "$(dirname "$0")" && pwd)/template"
cd "${1:?$usage}"

(cd "$src" && find . -type f ! -name .DS_Store) | while read -r file; do
  if [ -e "$file" ]; then
    echo "skipped (exists, merge by hand): $file"
  else
    mkdir -p "$(dirname "$file")"
    cp "$src/$file" "$file"
    echo "added: $file"
  fi
done

if [ "${2:-}" != --github ]; then
  echo "Files only. Add --github to also create labels and set merge settings."
  exit 0
fi

echo "Configuring GitHub repo: $(gh repo view --json nameWithOwner --jq .nameWithOwner)"

# --force updates the color and description of a label that already exists.
label() { gh label create "$1" --color "$2" --description "$3" --force; }
label bug d73a4a "Something isn't working"
label enhancement a2eeef "New feature or request"
label wontfix ffffff "This will not be worked on"
label needs-triage FBCA04 "Maintainer needs to evaluate"
label needs-info D4C5F9 "Waiting on the filer for more information"
label ready-for-agent 0E8A16 "Ready for an agent to pick up and implement"
for type in map research prototype grilling task; do
  label "wayfinder:$type" 5319E7 "Wayfinder $type"
done

gh repo edit --enable-rebase-merge --enable-squash-merge=false --delete-branch-on-merge
