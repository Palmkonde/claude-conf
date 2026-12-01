# Manager rules (Blockers)

These rules come from a manager's real review comments on past reports. Breaking any one means the report comes back with questions. A violation is a **Blocker** when it touches what the decision rests on, and **Should fix · M<n>** otherwise (see "Grading severity" in SKILL.md). A violation the report already answers elsewhere, with a reason or source, is not a violation.

This file is swappable: if you share this skill, replace these rules with your own manager's. Keep the format: rule, why, what a violation looks like, what the fix needs.

## M1. Every result is a number

**Why:** The manager decides from numbers. "Mostly correct", "performs well" or "struggles with X" cannot be compared or acted on.

**Violation:** A result stated only in words, or a result table with descriptive cells and no counts.

**Fix needs:** count over total and a percentage, e.g. "47/50 (94%)". If the count is not in the report, `[TODO: need count/total for <what>]`.

## M2. The test-case split is explicit, with counts

**Why:** The manager has to know what was tested before trusting the result. A percentage without its denominator and categories hides how the test set was built.

**Violation:** No statement of how test cases were grouped, a category with no count, or subsets mentioned but not listed.

**Fix needs:** a table or list of categories and sub-categories, each with the number of test cases.

## M3. Categories cannot be confused with each other

**Why:** If two categories overlap, the manager will ask "how is A different from B?" and cannot tell where an item was counted.

**Violation:** Two categories whose names or contents overlap with no definition separating them; an item that could belong to either.

**Fix needs:** a one-line definition per category that states what goes in and what goes elsewhere.

## M4. The hypothesis is stated and tested on the full set

**Why:** A claim like "the model fails on X" from a few examples invites "is that true for all X?" The manager wants the hypothesis stated, then checked against every member of the population, with the result as a number.

**Violation:** A general claim backed only by examples; an experiment with no stated hypothesis; a population that was sampled when it could have been tested in full.

**Fix needs:** "Hypothesis: <claim>. Population: <all N items that match>. Result: <k>/<N> confirm it." If the full population was not tested, a suggested experiment that does.

## M5. Pass criteria are defined, and the judge is named

**Why:** "Accurate" means nothing until the manager knows what counted as a pass and who decided. Human judgement varies between judges.

**Violation:** An accuracy number with no pass rule; human judgement with no note of who judged or how many judges.

**Fix needs:** the pass rule (and an acceptable / unacceptable split where results are graded), who judged, and a note that human-judged scores may vary by judge.

## M6. The metrics the decision needs are all present

**Why:** If the decision depends on a property the report never measures (for example, latency for a real-time feature), the manager has to ask for it.

**Violation:** The decision (from the grill) depends on something with no metric in the report.

**Fix needs:** the missing metric named, defined, and either filled in or `[TODO: measure <metric>]` plus a suggested experiment.

## M7. Every term, tool and metric is explained on first use

**Why:** The manager is technical but not deep in every topic. Any unexplained acronym, library, model name or metric triggers "what is that, and how does it work?"

**Violation:** An acronym, tool, model or metric used before it is defined, or defined without saying how it works or why it was chosen.

**Fix needs:** one or two sentences on what it is, how it works at a level a non-specialist engineer follows, and why it was used here (with a source link where the definition comes from outside).

## M8. Every claim shows where it came from

**Why:** "How did you know?" is the manager's default question. A claim with no number, no source and no test behind it cannot be trusted.

**Violation:** A comparative or factual claim ("X is the best", "Y is faster", "Z is the standard") with no metric, no citation and no pointer to the experiment that shows it.

**Fix needs:** the metric or experiment that shows it, a source link (`[VERIFY: ...]`), or `[TODO: need evidence for <claim>]`.
