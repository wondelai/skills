# Loop and Judging

The working detail behind steps 4 to 7 of the loop: how to snapshot and undo, how to pick a move, when to keep it, what to do on a plateau, and how to brief a judge so the score means something. Which tier gets which judge pass is set in `SKILL.md`.

## Contents

- Snapshots and undo
- Ranking the failing rows
- Choosing the move
- What to re-score
- Keep or revert
- The tried list
- Plateaus, structural moves and restarts
- Counting rounds
- Briefing an independent judge
- When the judge and the builder disagree
- The cold read
- Keeping a long run on track
- A worked run

## Snapshots and undo

Take a snapshot at the baseline and after every kept round: a move that cannot be undone cannot be judged honestly.

| Where the artifact lives | Snapshot | Undo |
|---|---|---|
| Files in a git repository | A commit on a working branch, one per kept round | Restore the files from the last kept commit |
| Files outside git | A copy per round (`page.r0.html`, `page.r1.html`) in a scratch folder, away from the deliverable | Copy the last kept version back |
| A hosted document or artifact with version history | A named version per kept round | Restore that version |
| Text that exists only in the conversation | The full text of the best version, kept in the log | Re-issue it |

Commit only where the owner's conventions allow it; use copies elsewhere. When the run ends, the deliverable holds the last kept version. Keep the owner's original and whatever the log or the report cites until the owner has read it, and remove the rest.

## Ranking the failing rows

Sort the failing rows in four passes.

1. **Blockers.** They cap the score.
2. **Root causes.** Group failing rows by the element they point at. A headline that fails a message row, a conversion row and P1 is one cause: one move, several flips.
3. **The weakest lens.** A lens more than 2 below the target (owner-needed rows aside) blocks the stop on its own, however good the mean looks.
4. **Cheap flips.** A row one small edit away, such as a missing label.
## Choosing the move

A move is the smallest change that can flip its rows. From smallest to largest:

| Move | Example | Risk to other rows |
|---|---|---|
| Cut | Remove a section that fails P5 | Low |
| Reorder | Bring the ask to the top | Low |
| Rewrite | A headline in the reader's words | Low, local |
| Restyle | One spacing scale, a stronger contrast | Medium, visual rows |
| Add | A missing guarantee the owner really offers | Medium: length, P5 |
| Restructure | A new order of sections, a new layout, a new angle | High: everything |

Try them roughly in that order. Adding comes late because every lens can be satisfied by adding something. But when a row or a judge's gap calls for something the reader needs to see (the product, a proof point, the answer to a doubt), add it, then re-check P5.

**Independent moves may share a round** when they touch different sections and target different rows. **A restructure travels alone,** and so does any move whose effect you are unsure of.

## What to re-score

After a move, re-score:

- the rows it **targeted**;
- every row whose evidence quoted text or pointed at an element that **changed**;
- every row about the **section or component** it touched;
- the **global rows** (length, load time, consistency, the Purpose rows) after any add or restructure.

Other rows keep their verdicts, the judge's where a judge has scored them. If you are unsure whether a row was touched, it was.

## Keep or revert

| After the re-score | Decision |
|---|---|
| Score higher, no new blocker, no Purpose row newly failing | Keep. Snapshot |
| Score higher, but a Purpose row that passed now fails | Revert. The rubric went up and the reader lost |
| Score higher, but a new blocker appeared | Revert, then try the move again without what caused the blocker |
| Score equal | Keep only when the artifact became shorter or simpler; otherwise revert |
| Score lower | Revert. Add the move to the tried list |
| A row fails on something the move did not touch | Check that row on the previous snapshot. If it fails there too, the earlier score was wrong: correct it, and decide the move on the other rows |
| A judge does not prefer the current version to the last judged one | Restore the last judged version. The keeps in between were decided on your rows, and the judge's verdict replaces them |

The comparison is always with the last kept snapshot, using the same rows.

## The tried list

Each reverted move goes on a list with one line on why, so the loop does not make the same move twice. The same idea in a smaller form counts as a new move.

## Plateaus, structural moves and restarts

Two rounds in a row without a kept move is a plateau. At T2 and T3 so is a judge who does not prefer the current version to the last judged one, or a read that has not risen in two passes: the rows may still climb, but the artifact has reached the top of the hill its current shape allows.

**A structural move** changes the shape, not the wording:

| Medium | Structural moves |
|---|---|
| Document | Lead with the conclusion; organise by decision instead of chronology; split into a summary and an appendix |
| Landing page | A different angle for the first screen (outcome, problem or proof); a new section order |
| UI | A different layout pattern; split one screen into steps or merge them; promote a different element to primary |

**A restart** (T3) makes two or three variants and lets a fresh reader choose:

1. Name each variant's idea in one line before making it. If two lines say the same thing in different words, they are one variant.
2. Build each to the same level of finish as the current version, complete enough to be used.
3. Give the variants and the current version to a fresh judge for a ranking pass, unlabelled and in random order.
4. Continue from its first choice, taking from the others what the judge says the winner should borrow. Score the result on the frozen scorecard before the next round; fixing rows the last judge failed is that next round, not part of the restart.
5. If the judge ranks the current version first, stop on plateau and keep it.

A first version, or a rebuild from a baseline of 4 or lower, is one version made at full effort with the scorecard put aside. Variants are for a plateau, when the current shape has been tried.

For a large artifact, make variants of its weakest or most important part only.

## Counting rounds

A round is one keep-or-revert decision. A reverted round counts; a judge pass does not. A restart is one round however many variants it compares. A rebuild from a baseline of 4 or lower is round 1, and first versions made on a request to create are not rounds. Cutting or correcting a claim that fails P4 is not a round either, so it is done even when the budget is spent, and the version being reported always gets a judge pass at T2 and T3, which is not a round.

## Briefing an independent judge

The judge is useful because it knows nothing. **Send** what a real reader would have, plus the scorecard: the artifact and how to open it, the reader, the job, the settled ground, the depth to operate at. **Withhold** what changed, earlier scores and verdicts, which rows were failing, the target, the tier and any opinion of the work. A judge that knows the target tends to land on it.

Full pass:

```text
You are judging an artifact you have not seen before. Judge only what is in front of you.

Artifact: [path or URL]. To open it: [how to render or run it, which states to reach and how].
Reader: [who they are, their device, their time and context].
Job: [the one thing it must make the reader do, know or decide].
Settled, not to be judged as defects: [facts, brand, design system, length limit].
Depth: [what to operate: widths, states, checks].

Scorecard: [path to a file with every lens and its rows, numbered]. Do not open it until Part 1 is
written to the output file.

Part 1, the read. Use the artifact as this reader would. Then
write a score from 0 to 10 for how well it does its job (10 means you cannot name a change that
would help this reader), and up to three changes that would most raise that score, the most
valuable first. Stay inside the settled ground.

Part 2, the rows. For each row, operate or read the artifact, write the evidence first (a quote,
a location, a screenshot path, a measurement), then the verdict: pass or fail. A row you cannot
verify fails; say what stopped you. List any blocker no row covers: something that defeats the
job or would harm the owner.

Write both parts to [file path]: the read, then a table of row | evidence | verdict. No rewriting.
```

The scorecard sits in its own file because a judge reads its whole brief before it writes a word: rows pasted into the brief shape the read. Where the judge cannot open files, send Part 1 alone first and the rows after the read comes back.

Ranking pass (the read from the second judge pass on, and a T3 restart):

```text
You are comparing [n] versions of one artifact. You do not know how any of them was made.

Versions: [paths, labelled A, B, C in random order]. To open them: [how].
Reader: [...]  Job: [...]  Settled: [...]  Depth: [...]

Use each as this reader would. For each, write a score from 0 to 10 for how well it does its job,
and what most helps and most hurts the reader. Then rank them, best first, and name up to three
changes that would most raise the best one, including what it should take from the others.
Write the result to [file path].
```

To check single rows, send a fresh judge the artifact, the reader, the job and those rows as plain statements, with no hint of which ones failed.

Ask for every result in a file: a judge may report back late or in summary.

**Handing over a UI.** Give the judge an address it can reach, the steps to each state, test data where a state needs it, a folder for screenshots, and a browser session of its own.

**Large scorecards.** Above about thirty rows, split the rows by lens across two or three judges in parallel. One of them also gives the read; the others get rows only.

The session that owns the run computes the row score from the judge's table; the judge never does.

## When the judge and the builder disagree

The judge's verdict stands. Then read its evidence:

- **The read is below the row score.** The rows have run out of things to catch. Write each named change that no row covers as a pass/fail row ("The first screen shows the product in use"), add it to the lens whose quality it names (the lens closest to the job when none does), count it as failed in each earlier version that had the defect, and climb it. A change that a row already covers adds no row: if that row had passed, it now fails. With the read at or above target, or no round left, the named changes go into the report.
- **The judge missed something that is there.** A real reader would miss it too: the thing is too hard to find, and the row stays failed.
- **The judge misread a fact** (misquoted a number, measured the wrong element), or a verdict flipped on something that has not changed since the last pass. Send that row to one more fresh judge, once, and take the majority. Overruling the judge yourself puts the builder back in the judge's chair.
- **Two judges disagree across passes.** Facts and settled ground win, then the rows.
- **The judge failed a row because of settled ground** (it wanted a longer page than the limit allows). Add the missing item to the brief and re-check that row.

## The cold read

When no second agent can be started, the builder has to read as a stranger:

1. **Change the representation.** Read the exported or rendered artifact, not the file you were editing.
2. **Re-read the frame.** At T2 and T3, write your read first: the overall 0-10 and up to three changes.
3. **Take the rows in order,** every one, in writing.
4. **Evidence before verdict.** A pass with nothing to quote is a fail.
5. **Argue the other side** for the three rows you most expect to pass. If "fail" is easy to argue, fail them.
6. **In a run report, state it** as `Judge: self, cold read`.
## Keeping a long run on track

For a run of more than three rounds, keep the frame, the frozen scorecard, the round log and the tried list in a working file, and re-read it at the start of each round: a scorecard reconstructed from memory is no longer frozen.

## A worked run

A pricing page for a small software product. Stakes: reach 2, consequence 2, permanence 1, lifespan 0 while the campaign runs, sum 5, T2. Four lenses after clean-up: Purpose (5 rows), storybrand-messaging (5), cro-methodology (5, with two process rows moved to "Not judged"), refactoring-ui (8).

**Baseline.** Purpose 3 of 5, storybrand-messaging 2 of 5, cro-methodology 2 of 5, refactoring-ui 5 of 8. Score 5.1. No blockers.

**Round 1.** Cause: the first screen talks about the company and offers three buttons of equal weight. It fails P1, P3, two conversion rows and the message lens's customer-is-the-hero row. Move: a headline in the customer's words and one primary button. Purpose 5 of 5, storybrand-messaging 3 of 5, cro-methodology 4 of 5. Score 7.6. Kept.

**Round 2.** Target: the message lens's three-step-plan row. Move: add a plan section and a feature comparison grid. The plan row flips, but the grid repeats the pricing table (P5 fails) and breaks the spacing scale (a refactoring-ui row fails). Score 7.3. Reverted: the score fell and a Purpose row that passed now fails.
**Round 3.** Weakest lens: refactoring-ui. Move: one spacing scale, labels quieter than values. Refactoring-ui 7 of 8. Score 8.2, at target by the builder's count, so the judge is called.

**Judge, full pass.** The read: 7, with three changes named. Two of them are rows the builder had passed and the judge now fails: the primary button sits below the first screen at phone width (a conversion row), and the three plans are told apart by colour alone (the greyscale row). Row score 7.4, read 7, so the score is 7.0. The third change is already covered by the open persuasion-assets row, so no row is added.

**Round 4.** Two independent moves in one round: the button moves into the first screen at phone width, and the plans gain labels and weight. Row score 8.2 by the builder's count. A fresh judge ranks it above the version from the first pass with a read of 8, and another confirms the rows, so the score is 8.0 and the target is met.

```markdown
# Hillclimb: pricing page
**Score:** 5.1 → 8.0 / 10 (rows 8.2, judge's read 8) · **Target:** 8 (T2 Important) · **Rounds:** 4 of 4 · **Stopped:** target met, confirmed by the judge
**Stakes:** reach 2 · consequence 2 · permanence 1 · lifespan 0 · **Judge:** independent · rendered

| Lens | Baseline | Final | Open rows |
|---|---|---|---|
| Purpose | 6.0 | 10.0 | None |
| storybrand-messaging | 4.0 | 6.0 | Three-step plan; success and failure stakes |
| cro-methodology | 4.0 | 8.0 | Persuasion assets visible |
| refactoring-ui | 6.3 | 8.8 | Shadows match elevation |

| Round | Move | Rows flipped | Score | Kept |
|---|---|---|---|---|
| 0 | Baseline | | 5.1 | |
| 1 | Headline in the customer's words, one primary button | +5 | 7.6 | Yes |
| 2 | Plan section and feature grid | +1, -2 | 7.3 | No |
| 3 | One spacing scale, quieter labels | +2 | 8.2 | Yes |
| | Judge: read 7, rows 7.4 | -2 | 7.0 | |
| 4 | Button in the first screen on phones; plans told apart without colour | +2 | 8.2 | Yes |
| | Judge: read 8, rows 8.2 | 0 | 8.0 | |

## Still open
- Persuasion assets visible: the page has no testimonial or guarantee → needs a real one from you; none was written.
- Three-step plan: failed as a full section in round 2 → a one-line version under the button is the next move if you extend the budget.
- Success and failure stakes, shadows match elevation: not reached within four rounds.

## Not judged
- cro-methodology's objection table and funnel map: they live outside the page and none was supplied.
```

The same run at T1 ends in two lines:

```text
Hillclimb: team update. 6.1 → 8.4 / 10 (target 7, T1 Working), 1 round of 2, stopped: target met (self, cold read).
Still open: "says what happens next" needs the release date from you.
```
