# CLAUDE.md

<One line: what this project is.> Spec: `docs/spec/` (index `docs/spec/README.md`); domain vocab: `GLOSSARY.md`.

## Workflow

New feature work flow, in order:

1. `/grill-with-docs` — sharpen idea, write decisions into `GLOSSARY.md` and `docs/adr/`
2. `/to-spec` — collapse grilled thread into `docs/spec/<domain>/<feature>.md` (new file, or amend existing), indexed in `docs/spec/README.md`
3. `/to-tickets` — split spec into tracer-bullet tickets, published as GitHub issues (convention: `docs/agents/issue-tracker.md`)
4. `/implement` per ticket

Unsure which skill next? `/ask-matt`.

Ticket needs proof that tests can't give → ask user to test manually and report result before committing.

`<lint command>` must pass clean before `/code-review`.

## Commits

Changes reach `main` only by PR: branch `<issue>-<slug>` → PR (`Closes #N` in body) → rebase merge once CI passes, so each atomic commit lands on `main` as-is. Never commit on `main`. Details: `docs/agents/issue-tracker.md`.

After `/code-review`, user reviews diff too. Wait for go-ahead before `git commit`.

Atomic: group by logical concern, not one commit per session.

## Where decisions live

- Hard-to-reverse architectural decisions → `docs/adr/`, sequentially numbered
- Domain vocab → `GLOSSARY.md`, pure glossary, no implementation detail
- Ticket completion → GitHub issue closes when PR merges. Issue open/closed state = "is this finished" signal

## Agent skills

### Issue tracker

GitHub Issues on repo `origin`, via `gh` CLI. Spec = one file per feature under `docs/spec/<domain>/`, never published to tracker. See `docs/agents/issue-tracker.md`, which also holds the feature-request lifecycle.

### Triage labels

See `docs/agents/triage-labels.md`.

### Domain docs

Single context: `GLOSSARY.md` and `docs/adr/` at repo root. See `docs/agents/domain.md`.
