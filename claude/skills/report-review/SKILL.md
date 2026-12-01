---
name: report-review
description: Review a technical report before it goes to a manager. Grills the author about the decision, verdict and hypothesis, validates the Markdown draft against the manager's rules, and drafts fixes plus suggested experiments and charts into `<report>.review.md`. Use whenever the user asks to review, validate, check or critique a report, write-up, experiment result, model comparison or tool evaluation, or says anything like "check before I send to my manager", "is this report ready", "will my boss ask questions about this", or runs /report-review, even if they don't say "review".
---

# Report review

The reader of these reports is a manager who is technical across the board but not deep in every topic. They make a decision from the report. When something is not explicit, they come back with questions: "What is that? How does it work? Where does that come from? How did you know? What's the number?" Each of those questions costs the author a round trip. This skill finds those questions before the manager does and drafts the answers.

The job is to **validate and draft fixes**, never to rewrite the whole report. The author owns the report; you hand them findings and replacement text they can paste.

## Before you start: `grilling` is required

Check the available-skills list for `grilling`. If it is not installed, stop and tell the user: "This skill needs the `grilling` skill. Install it first, then run the review again." Do not fall back to asking the questions yourself: the agreed setup is one grilling style everywhere.

## Input

A Markdown export of the report (usually from Lark Docs or a similar editor). Ignore export noise: backslash escaping like `\.` or `\(`, image URLs, `[file.mp3]`-style attachment placeholders, and empty lines. You cannot see images, so judge each image by its caption and the text around it.

## Step 1: Grill the author

Read the whole report first. Then invoke the `grilling` skill, seeded with the questions below. **Skip any question the report or the user's message already answers clearly**, and say which ones you skipped and why (quote the line that answers it). If all seven are answered, skip the grill entirely and say so.

1. **Decision:** What decision should the manager make after reading this?
2. **Verdict:** What is your one-line verdict?
3. **Hypothesis:** What was the hypothesis, and what result would have proved it wrong?
4. **Test split:** How were test cases split into categories, and how many per category?
5. **Pass criterion:** What counts as pass or acceptable, and who judged it?
6. **Not tested:** What did you not test, and why?
7. **Reader:** Who reads this, and what do they already know?

Step 1 is done when each of the seven is either answered by the user or skipped with a quoted reason. Then go straight to Step 2. Do not keep grilling past these seven: further doubts become findings, not questions.

## Step 2: Validate

Read both rule files and apply every rule to every section:

- `references/manager-rules.md`: the manager's own rules (M1 to M8). Breaking one means the manager comes back with questions; how severe depends on the decision (see "Grading severity").
- `references/style-rules.md`: **Should fix** and **Polish** rules, plus how to suggest experiments and charts.

Also check the report against the grill answers. If the author said the decision is X, the report must state a verdict on X. If they named a hypothesis, the report must state it and show the test of it. A grill answer that never made it into the report is a finding.

The core test for every sentence: **would the manager ask a follow-up question here?** If yes, it is a candidate finding. For any claim that is not explicit, ask what the manager would ask: "Where does that come from? How did you know?"

**Before you write a candidate finding, search the whole report for its answer.** Reports often answer a question in a different section from where it arises, most often in Limitations, Methodology or Model Settings. Then:

- **Answered with a reason or a source** (for example, "latency is not comparable because vendor A only offers a streaming endpoint and B and C only batch", with a link to each vendor's docs): drop it. The manager's question already has an answer. Do not report it.
- **Acknowledged but with no reason or source** (for example, "latency is not comparable" and nothing more): Should fix, asking only for the missing reason or reference.
- **Not addressed anywhere:** keep it, and grade it below.

**Recheck the arithmetic.** Recompute totals, sums of table rows, percentages and averages from the report's own numbers. When a stated total disagrees with its parts, or the same number differs between sections, quote both and show your sum. Do not guess which one is right: write `[TODO: which is correct, <a> or <b>?]`.

### Grading severity

A finding is a **Blocker** only if fixing it could change the decision from the grill (the vendor, the model, the go / no-go). Ask: "If the author fixed this, could the manager decide differently?" A report that never states its verdict is always a Blocker: the manager cannot decide without one. Other typical Blockers: the recommended option was never tested on what the decision rests on; a headline number contradicts itself; a decision factor (cost, latency, licence) is missing; the verdict's main claim is not supported.

A broken manager rule (M1 to M8) that does not touch the decision is **Should fix**, tagged with the rule, e.g. "Should fix · M1". The manager will still ask about it, but it will not flip the decision. Expect a handful of Blockers on a typical report, not dozens; if you have more than about six, re-check each against the question above.

One finding per problem per section. If the same problem repeats across a section (for example, a whole section written in another language), write one finding for the section, not one per sentence, so Blockers don't drown.

## Step 3: Draft fixes and suggestions

For each finding, draft the replacement text. Rules for drafting:

- **Never invent a number, source or result.** If the fix needs a number that is not anywhere in the report, write `[TODO: need <what>]`. Inventing a number is the worst thing this skill can do: the author may paste it and send it.
- If a claim needs outside checking, write `[VERIFY: <claim>, source: <link or "none given">]`. Do not open links; the author checks them by hand.
- If a visual would answer the manager's question, write an image placeholder that names its source:
  - `[IMAGE (chart, matplotlib): <chart type>, x = <...>, y = <...>, data from <table/section>]`
  - `[IMAGE (screenshot, <where>): <what it should show>]`
  Do not write the plotting code; give the placeholder only. The author can ask for the script separately.
- Suggested experiments go **inline as proposed sections in the report's own numbering**, placed where they belong. See `references/style-rules.md` for the shape.

## Output

Write `<report-name>.review.md` next to the report (or wherever the user asks). Use this structure:

```markdown
# Review: <report title>

**Verdict on readiness:** <Not ready / Ready after Blockers / Ready> — <N> Blockers, <N> Should fix, <N> Polish.

## Grill answers used
- Decision: ... (from user / from report §X)
- ... (one line each, all seven)

## Blockers
### B1. §<section heading> — <short label>
> "<exact quote from the report>"

❓ **Manager:** <the follow-up question the manager would ask>

✏️ **Fix:** <drafted replacement text, with placeholders where needed>

## Should fix
### S1. ...

## Polish
### P1. ...

## Suggested structure additions
<proposed new sections in the report's own numbering, each with Run / Produces / Answers / Effort, and chart placeholders>
```

Order inside each tier: by how much the finding affects the decision, most first.

Then reply in chat with a short summary only: the readiness verdict, the counts, the top 3 Blockers by label, and the path of the review file. The file holds the detail.

## Examples

`references/examples.md` has synthetic before/after pairs showing findings, fixes and suggestions. Read it once before your first review in a session if you are unsure what a good finding looks like.
