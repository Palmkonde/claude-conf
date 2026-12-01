#!/bin/sh
# Restore this snapshot into $HOME. Existing files are backed up first.
set -eu
cd "$(dirname "$0")"
command -v jq >/dev/null || { echo "jq is required" >&2; exit 1; }

backup="$HOME/.claude-setup-backup-$(date +%Y%m%d-%H%M%S)"
for p in .agents/skills .agents/.skill-lock.json .claude/skills .claude/hooks .claude/settings.json .config/caveman/config.json; do
  [ -e "$HOME/$p" ] || continue
  mkdir -p "$backup/$(dirname "$p")"
  cp -R "$HOME/$p" "$backup/$p"
done

mkdir -p "$HOME/.agents/skills" "$HOME/.claude/skills" "$HOME/.claude/hooks" "$HOME/.config/caveman"
cp -R agents/skills/. "$HOME/.agents/skills/"
cp agents/.skill-lock.json "$HOME/.agents/"
cp -R claude/skills/. "$HOME/.claude/skills/"
cp claude/hooks/* "$HOME/.claude/hooks/"
cp config/caveman/config.json "$HOME/.config/caveman/"

for d in agents/skills/*; do
  name=${d##*/}
  link="$HOME/.claude/skills/$name"
  [ -e "$link" ] || ln -sfn "../../.agents/skills/$name" "$link"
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
