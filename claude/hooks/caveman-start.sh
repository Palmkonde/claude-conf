#!/bin/sh
# SessionStart: load the caveman voice for the default mode.
# Resolution: CAVEMAN_DEFAULT_MODE > <project>/.caveman.json > ~/.config/caveman/config.json > caveman
read_mode() { [ -f "$1" ] && jq -r '.defaultMode // empty' "$1" 2>/dev/null; }

mode=${CAVEMAN_DEFAULT_MODE:-}
[ -n "$mode" ] || mode=$(read_mode "${CLAUDE_PROJECT_DIR:-.}/.caveman.json")
[ -n "$mode" ] || mode=$(read_mode "$HOME/.config/caveman/config.json")

case "${mode:-caveman}" in
  lite|full|caveman) mode=caveman ;;
  ultra|ultracave) mode=ultracave ;;
  wenyan*|megacave) mode=megacave ;;
  manual|off) echo "Caveman mode: off"; exit 0 ;;
  *) mode=caveman ;;
esac

skill="$HOME/.agents/skills/$mode/SKILL.md"
[ -f "$skill" ] || exit 0
printf 'Caveman mode: %s\nThe %s voice is on by default this session. Follow the skill below for every reply until the user says "stop caveman" or "normal mode".\n\n' "$mode" "$mode"
cat "$skill"
