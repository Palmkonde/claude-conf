# claude-setup

My Claude Code setup: skills, plugins, status line, hook and settings.

**Keep this repo private.** `claude/skills/report-review` contains notes about how my manager reviews reports.

## What is inside

| Path | Content |
|---|---|
| `agents/skills/` | Skills from [mattpocock/skills](https://github.com/mattpocock/skills), [JuliusBrussee/caveman](https://github.com/JuliusBrussee/caveman) and [vercel-labs/skills](https://github.com/vercel-labs/skills) (`find-skills`) |
| `agents/.skill-lock.json` | Source of each of those skills |
| `claude/skills/` | My own skills (`report-review`) |
| `claude/hooks/` | `caveman-start.sh`, turns on caveman voice at session start |
| `claude/settings.json` | Status line, hooks, plugins, model, theme (no `permissions`) |
| `config/caveman/` | Default caveman mode |

Plugins are not copied. `install.sh` installs them from their marketplaces, at the latest version:

- `ponytail` from [DietrichGebert/ponytail](https://github.com/DietrichGebert/ponytail)
- `pstack` from [cursor/plugins](https://github.com/cursor/plugins)
- `academic-research-skills` from [Imbad0202/academic-research-skills](https://github.com/Imbad0202/academic-research-skills)

The skills in `agents/` are third-party work under their own licenses.

## Status line

Shows `model | ctx: N%/100% | 5h: N%/100% | 7d: N%/100%`. A field is hidden when Claude Code does not report it. It is the `statusLine` command in `claude/settings.json` and needs `jq`.

## First push

```sh
cd ~/Desktop/claude-setup
git add -A
git commit -m "Initial Claude setup"
gh repo create claude-setup --private --source=. --push
```

## Update after changing your setup

```sh
./save.sh
git add -A && git commit -m "Update setup" && git push
```

`save.sh` replaces `agents/`, `claude/` and `config/`. Do not edit those by hand.

## Restore on a new machine

Needs `git`, `jq` and the `claude` CLI.

```sh
gh repo clone claude-setup
cd claude-setup
./install.sh
```

Existing files are first copied to `~/.claude-setup-backup-<time>/`.

## Not saved

Credentials, chat history, memory, permission rules, claude.ai synced skills and connectors.
