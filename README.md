# claude-setup

My Claude Code setup: skills, plugins, status line, hook and settings.

**Keep this repo private.** `claude/skills/report-review` contains notes about how my manager reviews reports.

## What is inside

| Path | Content |
|---|---|
| `agents/.skill-lock.json` | List of third-party skills and the repo each one came from |
| `claude/skills/` | My own skills (`report-review`) |
| `claude/hooks/` | `caveman-start.sh`, turns on caveman voice at session start |
| `claude/settings.json` | Status line, hooks, plugins, model, theme (no `permissions`) |
| `config/caveman/` | Default caveman mode |
| `issues-tracker/` | GitHub Issues template for new repos, used instead of `/setup-matt-pocock-skills` |

## Third-party skills and plugins

Neither is copied here. `install.sh` installs them from these repos, at the latest version.

| Repo | Kind | What |
|---|---|---|
| [mattpocock/skills](https://github.com/mattpocock/skills) | skills | engineering and writing skills |
| [JuliusBrussee/caveman](https://github.com/JuliusBrussee/caveman) | skills | caveman voice and related skills |
| [vercel-labs/skills](https://github.com/vercel-labs/skills) | skills | `find-skills` |
| [DietrichGebert/ponytail](https://github.com/DietrichGebert/ponytail) | plugin | `ponytail` |
| [cursor/plugins](https://github.com/cursor/plugins) | plugin | `pstack` |
| [Imbad0202/academic-research-skills](https://github.com/Imbad0202/academic-research-skills) | plugin | `academic-research-skills` |

The exact skill names are in `agents/.skill-lock.json`. To reinstall by hand:

```sh
# one skill repo (drop --skill to choose from a list)
npx skills add mattpocock/skills -g -a claude-code codex --skill tdd research

# one plugin
claude plugin marketplace add DietrichGebert/ponytail
claude plugin install ponytail@ponytail
```

## Set up a repo for mattpocock/skills

Use `issues-tracker/` instead of running `/setup-matt-pocock-skills` in each new repo. From this repo:

```sh
./issues-tracker/install.sh ~/path/to/repo            # copy files only
./issues-tracker/install.sh ~/path/to/repo --github   # also create labels and set merge settings
```

Existing files are never overwritten. `--github` needs `gh` 2.94+. See [`issues-tracker/README.md`](issues-tracker/README.md) for what gets added.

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

Needs `git`, `jq`, `npx` (Node.js) and the `claude` CLI.

```sh
gh repo clone claude-setup
cd claude-setup
./install.sh
```

Existing files are first copied to `~/.claude-setup-backup-<time>/`.

## Not saved

Credentials, chat history, memory, permission rules, claude.ai synced skills and connectors.
