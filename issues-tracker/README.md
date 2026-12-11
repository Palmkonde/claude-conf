# issues-tracker

A reusable GitHub Issues setup for repos that use [mattpocock/skills](https://github.com/mattpocock/skills). It replaces running `/setup-matt-pocock-skills` in each new repo.

## Install

```sh
./install.sh ~/path/to/repo            # copy files only
./install.sh ~/path/to/repo --github   # also create labels and set merge settings
```

Existing files are never overwritten. If the repo already has a `CLAUDE.md`, copy the sections you want from `template/CLAUDE.md` by hand. Then fill in the `<...>` placeholders.

`--github` needs `gh` 2.94+. It creates or updates the labels, enables rebase merge, disables squash merge, and deletes branches on merge.

## What you get

| File | Purpose |
| --- | --- |
| `CLAUDE.md` | Workflow, commit rules, where decisions live |
| `docs/agents/issue-tracker.md` | Ticket conventions and `gh` commands |
| `docs/agents/triage-labels.md` | Label mapping for `/triage` |
| `docs/agents/domain.md` | How skills read the glossary and ADRs |
| `docs/spec/README.md` | Spec index |
| `.github/ISSUE_TEMPLATE/ticket.md` | One buildable slice of the spec |
| `.github/ISSUE_TEMPLATE/feature-request.yml` | "Should we, and how?" |

`GLOSSARY.md`, `docs/adr/` and `.out-of-scope/` are not included. The skills create them when there is something to write.

## The style

1. A feature request is a question. It closes with a Decision comment: Accepted, Declined or Deferred.
2. Accepted requests go `/grill-with-docs` → `/to-spec` → `/to-tickets` → `/implement`.
3. The spec lives in the repo, not in issues.
4. A ticket title is a behaviour sentence. Open or closed is the only status.
5. Blockers are native GitHub issue dependencies. The body says why.
6. One branch and one PR per ticket, merged by rebase.

## Test

```sh
./test.sh
```
