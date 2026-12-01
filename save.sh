#!/bin/sh
# Copy the live Claude Code setup into this repo. Replaces the previous snapshot.
set -eu
cd "$(dirname "$0")"

# Fail before deleting anything if a source is missing.
[ -f "$HOME/.agents/.skill-lock.json" ] && [ -f "$HOME/.claude/settings.json" ] || { echo "No Claude setup found in $HOME" >&2; exit 1; }
command -v jq >/dev/null || { echo "jq is required" >&2; exit 1; }

rm -rf agents claude config
mkdir -p agents claude/skills claude/hooks config/caveman

# Third-party skills are not copied: the lock file records which repo each one came from.
cp "$HOME/.agents/.skill-lock.json" agents/

# Own skills are real directories. Symlinks point into ~/.agents; "synced" belongs to claude.ai.
for d in "$HOME/.claude/skills"/*; do
  [ -d "$d" ] && [ ! -L "$d" ] && [ "${d##*/}" != synced ] && cp -R "$d" claude/skills/
done

cp "$HOME/.claude/hooks/"* claude/hooks/
# permissions are machine-specific and can hold local paths
jq 'del(.permissions)' "$HOME/.claude/settings.json" > claude/settings.json
cp "$HOME/.config/caveman/config.json" config/caveman/

find . -name .DS_Store -delete
echo "Saved. Review with: git status"
