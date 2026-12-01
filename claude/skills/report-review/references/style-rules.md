# Style rules (Should fix and Polish) and suggestions

These rules describe the report style the author prefers: plain, explicit, evidence-first. They are less severe than the manager rules but still cost the manager time.

## Should fix

### S-verdict. The verdict comes first

The opening of the report (or of each experiment's results) states the answer before the detail, e.g. "Result: yes, we can use it" or "Model A is best on 4 of 5 categories". A reader who stops after the first paragraph should know the outcome.

### S-purpose. The purpose says what the report is for

The first section states the question being answered and the decision it supports. A report that starts with method or setup has no frame for the reader.

### S-method. The method can be followed step by step

Data, setup, and scoring are described in order, with enough detail that another engineer could repeat it: what data, how much, how it was prepared, which settings, how it was scored.

### S-limits. Limitations and untested items are listed

A section names what the results do not cover, what was not tested and why, and what could make the result wrong. An "open questions" or "not tried yet" list counts.

### S-priority. Comparison conclusions say what matters most

When the report compares options or lists errors, the conclusion ranks them: which option, which error type to fix first, and why (by impact on the decision). The manager has wondered aloud whether reports should show this, so treat a missing ranking as Should fix, not Blocker.

### S-caption. Every image, table and chart has a caption

Each figure says what it shows and what to notice. An uncaptioned image gets the manager question "What am I looking at here?"

### S-chart. Number-heavy tables have a chart

A table with more than about 5 rows of numbers that the reader must compare in their head should also be a chart. Suggest it with an `[IMAGE (chart, matplotlib): ...]` placeholder using the mapping below.

### S-placeholder. Leftover placeholders and broken references

Text like "follow the graph in the app", "screenshot: section 11", or an empty table cell is a gap the manager will notice.

## Polish

### P-language. English body

The body is English. Another language is fine inside examples, test data, quoted model output, and names. A paragraph or section whose explanation is in another language is one Polish finding for that section; mixing languages within a sentence is one finding per section too.

### P-duplicate. No repeated paragraphs

The same point written twice (often an edited and an unedited version of one paragraph) is noise.

### P-typo. Typos and inconsistent names

Misspelled words, and one thing named several ways (a model or metric spelled differently across sections).

### P-internal. Internal bookkeeping in the body

Task-split lists, owner names on sections, and raw reviewer comment lists belong outside the report sent to the manager, or in a short appendix.

## Suggestions: making results explicit

When a finding would be fixed by more evidence rather than better wording, suggest it. Suggestions go into the review file under "Suggested structure additions", written as **new sections in the report's own numbering**, placed after the section they extend. For example, if the report has "3. Experiment: difference between 2 models on one video", suggest:

```markdown
### Suggested §4. Experiment: same comparison on more videos and categories
- **Run:** repeat §3 on <N> more videos covering <categories>.
- **Produces:** <metric> per model per video, and the mean with spread.
- **Answers:** "Does the §3 result hold beyond one video?" (Manager question from finding B2.)
- **Effort:** M
- [IMAGE (chart, matplotlib): grouped bar, x = category, y = <metric>, one bar per model]
```

Effort is S (under an hour, data already exists), M (a few hours, new runs on existing setup) or L (new data, new setup, or human labeling).

Link each suggestion to the finding it resolves, and only suggest what answers a real manager question. Two or three strong suggestions beat ten weak ones.

### Chart mapping

| What the data shows | Chart |
|---|---|
| Several options compared on one or more metrics | Grouped bar |
| A metric across a parameter sweep (threshold, size, time) | Line |
| Before vs after a change | Paired bar, or a delta column in the table |
| How errors or results break down into types | Stacked bar |
| Two metrics traded against each other (speed vs accuracy) | Scatter, one point per option |

Images come from two sources: a chart generated from the report's data (`chart, matplotlib`), or a screenshot from an official document, tool or model output (`screenshot, <where>`). Name the source in the placeholder.
