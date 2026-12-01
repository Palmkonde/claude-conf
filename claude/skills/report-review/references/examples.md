# Examples (synthetic)

All examples below are invented. They use an imaginary report comparing two OCR models (ReadFast and ScanPro) on scanned invoices.

## Example 1: claim with no evidence (Blocker, M8 + M1)

**Report text:**
> ScanPro is clearly the better model and handles most invoices well.

**Finding:**

### B1. §5 Conclusion — "better" with no metric
> "ScanPro is clearly the better model and handles most invoices well."

❓ **Manager:** Better by which metric? How much better than ReadFast? What does "most" mean as a number?

✏️ **Fix:** ScanPro is better on field accuracy: [TODO: need ScanPro field accuracy x/N] vs ReadFast [TODO: need ReadFast field accuracy x/N] on the [TODO: need N] test invoices (§4, Table 2).

Note: the fix does not invent the numbers. The report had none, so they are TODOs.

## Example 2: hypothesis from examples only (Blocker, M4)

**Report text:**
> ReadFast fails on handwritten totals, as shown in the three examples below.

**Finding:**

### B2. §4.2 Errors — general claim from 3 examples
> "ReadFast fails on handwritten totals, as shown in the three examples below."

❓ **Manager:** Is that true for every handwritten total, or only these three? How many handwritten totals are in the test set?

✏️ **Fix:** Hypothesis: ReadFast misreads handwritten totals. Population: all [TODO: need count] invoices in the test set with a handwritten total. Result: [TODO: need k/N misread].

**Suggested structure addition:**

```markdown
### Suggested §4.3. Experiment: handwritten totals, full set
- **Run:** run both models on every test invoice with a handwritten total.
- **Produces:** misread rate per model, k/N.
- **Answers:** "Is the handwritten-total failure general?" (B2)
- **Effort:** S
- [IMAGE (chart, matplotlib): paired bar, x = model, y = misread rate, printed vs handwritten totals]
```

## Example 3: unexplained metric (Blocker, M7)

**Report text:**
> We scored both models with NED.

**Finding:**

### B3. §3 Method — NED not explained
> "We scored both models with NED."

❓ **Manager:** What is NED, how does it work, and why this metric instead of plain accuracy?

✏️ **Fix:** We scored both models with NED (normalized edit distance): the number of character insertions, deletions and substitutions needed to turn the model's output into the correct text, divided by the length of the correct text. 0 means a perfect read; higher is worse. We used it instead of exact-match accuracy because one wrong character in a 40-character address should cost less than a fully wrong field. [VERIFY: definition, source: none given]

## Example 4: verdict buried (Should fix, S-verdict)

**Report text (first paragraph):**
> This report describes the dataset, the setup of both models, and the scoring method used in the comparison.

**Finding:**

### S1. §1 Purpose — no verdict up front
❓ **Manager:** So which one should we use?

✏️ **Fix:** Add as the first line: "**Result:** [TODO: need verdict, e.g. 'use ScanPro for printed invoices; neither is ready for handwritten totals'] — details in §5."

## Example 5: already answered elsewhere, no finding

**Report text, §4 Results:**
> ScanPro's latency (0.4 s) is not directly comparable with ReadFast's (2.1 s).

**Report text, §6 Limitations:**
> ScanPro only offers a streaming API and ReadFast only a batch API ([ScanPro API docs](https://example.com/scanpro), [ReadFast API docs](https://example.com/readfast)), so latency is measured differently for each.

The question "why not comparable?" is answered in §6 with a reason and a source. No finding. If §6 had said only "latency is not comparable" with no reason or link, it would be one Should fix asking for the reference.

## Example 6: total that doesn't add up (Blocker if the decision rests on it)

**Report text:**
> Overall field accuracy: 46/50 (92%). [table rows: printed 20/20, mixed 15/15, handwritten 9/15]

**Finding:**

### B4. §4 Results — total does not match its rows
> "Overall field accuracy: 46/50 (92%)"

❓ **Manager:** The rows add up to 20 + 15 + 9 = 44 correct out of 50 (88%), not 46. Which is right?

✏️ **Fix:** Overall field accuracy: [TODO: which is correct, 46/50 or 44/50?]

## Example 7: good, no finding

> **F1** combines precision and recall into one score; 1.0 means an exact match with the reference. Both models were scored on the same 300 invoices (100 printed, 100 mixed, 100 handwritten), and a field counted as correct only if every character matched.

This defines the metric, gives the split with counts and states the pass rule. Nothing for the manager to ask.
