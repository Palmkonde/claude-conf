#!/bin/sh
# Restore this snapshot into $HOME. Existing files are backed up first.
set -eu
cd "$(dirname "$0")"
for c in jq git npx; do
  command -v "$c" >/dev/null || { echo "$c is required" >&2; exit 1; }
done

backup="$HOME/.claude-setup-backup-$(date +%Y%m%d-%H%M%S)"
for p in .agents/skills .agents/.skill-lock.json .claude/skills .claude/hooks .claude/settings.json .config/caveman/config.json; do
  [ -e "$HOME/$p" ] || continue
  mkdir -p "$backup/$(dirname "$p")"
  cp -R "$HOME/$p" "$backup/$p"
done

mkdir -p "$HOME/.claude/skills" "$HOME/.claude/hooks" "$HOME/.config/caveman"
cp -R claude/skills/. "$HOME/.claude/skills/"
cp claude/hooks/* "$HOME/.claude/hooks/"
cp config/caveman/config.json "$HOME/.config/caveman/"

# Reinstall third-party skills from their source repos. The codex target makes the CLI keep them
# in ~/.agents/skills (where caveman-start.sh reads them) and symlink them into ~/.claude/skills.
jq -r '.skills | to_entries | group_by(.value.source)[] | "\(.[0].value.source) \(map(.key) | join(" "))"' agents/.skill-lock.json |
  while read -r repo names; do
    # $names is split on purpose: one argument per skill
    npx -y skills add "$repo" -g -a claude-code codex -y --skill $names </dev/null || echo "WARN: skills from $repo not installed" >&2
  done

# Repo values win; keys only on this machine (such as permissions) stay.
settings="$HOME/.claude/settings.json"
if [ -f "$settings" ]; then
  jq -s '.[0] * .[1]' "$settings" claude/settings.json > "$settings.tmp" && mv "$settings.tmp" "$settings"
else
  cp claude/settings.json "$settings"
fi

if command -v claude >/dev/null; then
  jq -r '.extraKnownMarketplaces[].source.repo' claude/settings.json | while read -r repo; do
    claude plugin marketplace add "$repo" </dev/null || echo "WARN: marketplace $repo not added" >&2
  done
  jq -r '.enabledPlugins | to_entries[] | select(.value) | .key' claude/settings.json | while read -r plugin; do
    claude plugin install "$plugin" </dev/null || echo "WARN: plugin $plugin not installed" >&2
  done
else
  echo "claude CLI not found: install it, then run this again to get the plugins." >&2
fi

[ -d "$backup" ] && echo "Backup: $backup"
echo "Done. Restart Claude Code."
