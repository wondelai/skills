# Stakes and Effort

How to rate the four signals, what each tier buys, and how the budget bends when the user adds a deadline or a new fact. The tier table in `SKILL.md` is the single source for targets, lens counts and round limits. This file explains how to get to a tier and what "operate the artifact" means once you are there.

## Contents

- Rating the four signals
- Twenty scored examples
- Announcing the tier, and when to ask
- What the user says about importance
- Verification depth by medium and tier
- Deadlines
- Re-tiering mid-run
- Small artifacts and large ones

## Rating the four signals

Rate each signal from the owner's side of the table. The same document can be disposable for one person and critical for another, and the owner is the one paying for the rounds.

**Reach: who sees or uses it.** Count the people who matter to the owner, not the head count. One investor is reach 2; forty colleagues at an all-hands are reach 1, because they are known and forgiving. Rate the widest audience the artifact is likely to meet: an internal memo that will be forwarded to the board is rated for the board.

**Consequence: what rides on it for its owner.** Ask what the owner loses if the artifact is mediocre. Nothing is 0. Someone else's time, or a routine decision that could be revisited next week, is 1. Money, a job, funding, a customer relationship, legal exposure or public reputation is 2. Rate against the owner's scale: a 2,000 euro proposal is consequence 2 for a freelancer whose month depends on it and consequence 1 for an agency that sends ten a week. And rate what rides on the artifact being good, not on how serious its subject is: notes about a tax deadline are still notes, and a wrong date in them is caught by the T0 read-through against the source.

**Permanence: can it be fixed after delivery.** A wiki page nobody has read yet is 0. A live web page is 1: it can be fixed in minutes, and the people who saw the first version saw it. A page that a one-time send points at (a launch email to the whole list) is 2 for that send, because its audience arrives once. Anything that leaves the owner's hands in one piece is 2: an email, a printed handout, a submitted application, a presentation given once, a release that app stores have already distributed.

**Lifespan: how long it works for its owner.** A reply read once is 0. A sprint plan or a campaign page is 1. A template, a component, a README, an onboarding flow or a pricing page is 2, because every later use inherits its quality. Templates deserve special attention: a canned reply sent a thousand times is one artifact with a thousand deliveries.

When a signal sits between two values, take the higher one for consequence and permanence (errors there are expensive) and the lower one for reach and lifespan (they are easy to overestimate).

**Author-only artifacts stay at T0.** With reach 0 nobody but the author is there to be helped by polish, so the tier is T0 unless consequence is 2 or the author asks for more. The read-through still checks every fact against its source.

## Twenty scored examples

Consequence gates the top tier: consequence 2 guarantees T2 or higher, and T3 requires it. Reach gates the bottom: author-only is T0 unless consequence is 2.

| Artifact | Reach | Conseq. | Perm. | Life | Sum | Tier |
|---|---|---|---|---|---|---|
| Notes to self after a call | 0 | 0 | 0 | 0 | 0 | T0 |
| Throwaway prototype to test an idea alone | 0 | 0 | 0 | 0 | 0 | T0 |
| Personal budgeting spreadsheet | 0 | 1 | 0 | 1 | 2 | T0 (author only) |
| Agenda for a weekly team meeting | 1 | 0 | 1 | 0 | 2 | T1 |
| Status update to the team | 1 | 1 | 1 | 0 | 3 | T1 |
| Product spec for the next sprint | 1 | 1 | 0 | 1 | 3 | T1 |
| Prototype screen for a five-person usability test | 1 | 1 | 1 | 0 | 3 | T1 |
| Runbook page in the internal wiki | 1 | 1 | 0 | 2 | 4 | T2 |
| Reply to one customer's support ticket | 1 | 1 | 2 | 0 | 4 | T2 |
| Slides for an internal all-hands | 1 | 1 | 2 | 0 | 4 | T2 |
| README of a public repository | 2 | 1 | 0 | 2 | 5 | T2 |
| Post on the company blog | 2 | 1 | 1 | 1 | 5 | T2 |
| Monthly update email to investors | 2 | 1 | 2 | 0 | 5 | T2 |
| Proposal to a client, worth a month of a freelancer's income | 1 | 2 | 2 | 0 | 5 | T2 |
| Settings screen in a shipped app | 2 | 1 | 1 | 2 | 6 | T2 (consequence below 2) |
| Canned reply used by the whole support team | 2 | 1 | 1 | 2 | 6 | T2 (consequence below 2) |
| Email to the whole customer list announcing a price change | 2 | 2 | 2 | 0 | 6 | T3 |
| Launch landing page | 2 | 2 | 1 | 2 | 7 | T3 |
| Seed-round pitch deck | 2 | 2 | 2 | 1 | 7 | T3 |
| Onboarding flow of a paid product | 2 | 2 | 1 | 2 | 7 | T3 |

Two patterns are worth noticing. A one-shot artifact reaches T2 even with a small audience, because permanence 2 leaves no second chance. And a long-lived surface with modest consequence stops at T2: it deserves a real loop and an independent judge, without the restart that T3 pays for.

## Announcing the tier, and when to ask

When the user asked for a run on a file or a page, announce the tier in one line and keep working. When they asked for a finished reply, put the tier in the line that says how it was checked. The announcement carries the four ratings so the user can correct the one that is wrong:

- `Stakes: T0 Disposable (0). One read-through, no loop.`
- `Stakes: T1 Working (reach 1, consequence 1, permanence 1, lifespan 0 = 3). Target 7, up to 2 rounds. Tell me if it matters more or less.`
- `Stakes: T3 Critical (reach 2, consequence 2, permanence 1, lifespan 2 = 7). Target 8, up to 7 rounds, independent judge. Tell me if it matters more or less.`

The numbers in those lines come from the tier table in `SKILL.md`; quote them from there.

Ask before starting only when one missing fact could move the result by two tiers or more. That happens in three situations:

- The audience is unknown and could be anyone from the author to the public ("improve this page").
- The artifact could be a rehearsal or the real thing (a draft deck versus the deck for Thursday's partner meeting).
- The owner's scale is unknown and the consequence could be 0 or 2 (a proposal with no hint of what it is worth to them).

Ask one question with the candidate answers in it, for example: "Who will see this page: only your team while you iterate, or visitors at launch?" Then rate, announce and start. A gap of one tier is not worth a question: take the higher tier when the doubt is about consequence or permanence, the lower one otherwise, and let the announcement invite a correction.

## What the user says about importance

The user's words outrank the ratings, in both directions.

| The user says | Effect |
|---|---|
| "Quick draft", "rough", "just for now", "don't spend long on it" | Cap at T1 |
| "For the board", "we launch with this", "this has to be perfect", "my dream job" | T3 |
| "Get it to 9", "make it a 10" | That target replaces the tier's; the tier still sets lenses and judging |
| "Two rounds at most", "one pass" | That round limit replaces the tier's |
| A plain request to make something that rates T0 | Make it, read it once against its source, fix what is plainly wrong, say so in one line |
| "Hillclimb this" on something that rates T0 | Run at T1: the request itself says it matters |
| "Skip the judge", "no subagents" | Use the cold read and report it as such |

A target above the tier's raises the bar without raising the budget. If the rounds run out first, stop on budget and say so; the user can extend it.

## Verification depth by medium and tier

"Operate the real thing" grows with the tier. Each cell includes the cells above it.

### Documents (memo, report, proposal, spec, README)

| Tier | What operating it means |
|---|---|
| T1 | One cold read from the first line to the last. Check the names, numbers and links the job depends on |
| T2 | Skim test: read only the headings and the first sentence of each paragraph, and check the argument survives. Check every number, name and link. View it in the format the reader will use (a phone mail client, a PDF) |
| T3 | Every claim traced to its source. A cold reader's one-sentence summary compared with the job. A read-aloud pass for sentences that stumble. The delivered file itself opened: the exported PDF, the test email, the printed page |

### Decks and other visual artifacts

| Tier | What operating it means |
|---|---|
| T1 | Titles-only read: the slide titles alone should tell the story |
| T2 | Each slide viewed at presentation size. One idea per slide. Text legible from the back of the room (about 24 pt and up, a common convention) |
| T3 | A full timed run-through. The exported file opened on another machine. An appendix for the three most likely questions |

### UIs (page, screen, flow, component)

| Tier | What operating it means |
|---|---|
| T1 | Rendered once at the reader's main width. The main path walked from start to finish |
| T2 | Two widths (phone and desktop). The main path including one error. The primary action reachable by keyboard |
| T3 | Phone, tablet and desktop. Light and dark where both ship. A keyboard-only pass. Text at 200% zoom. Empty, loading, error and longest-content states. Reduced motion. Contrast measured, not estimated. Real content, never placeholder text |

### Emails and messages

| Tier | What operating it means |
|---|---|
| T1 | Read as the recipient: the subject and the first line decide whether the rest is read |
| T2 | Previewed at phone width. Every link opened. One ask, stated once |
| T3 | A test sent to a real inbox and opened in two mail clients. The plain-text version checked. For a list send: sender name, footer and unsubscribe link |

### Data artifacts (chart, dashboard, spreadsheet)

| Tier | What operating it means |
|---|---|
| T1 | The title states the takeaway. One number spot-checked against its source |
| T2 | Every headline number re-derived. Axes, units and date ranges labelled. Colour is not the only carrier of meaning |
| T3 | Formulas or queries audited. Edge cases checked (empty periods, nulls, time zones). Key totals recomputed independently. Viewed at delivery size |

When a depth cannot be reached here (no browser, no way to send a test email), do what can be done, fail the rows that depend on the rest, and say in the report what was not operated. A row that needs a rendered view never passes on a reading of the source. A Markdown file counts as rendered in any Markdown preview, or as plain text when that is how its reader will open it.

## Deadlines

A deadline changes the budget, never the target. "I'm sending this in ten minutes" at T3 means: keep the T3 scorecard, spend the minutes on blockers and the highest-gain root cause, and stop on budget with the remaining rows listed. Say plainly what a full run would still do. Lowering the target to make the run look complete hides the gap the user most needs to see.

Order the work for a short budget like this: blockers, then Purpose rows, then the lens closest to the job. Finish lenses wait.

## Re-tiering mid-run

New facts arrive in the middle of runs: the page is going to the whole list after all, or the deck was only a rehearsal.

- **Up a tier:** add the lenses the new tier allows, score their rows on the current artifact, and recompute. Earlier verdicts stand. The round count continues; the limit becomes the new tier's. Bring in the independent judge the new tier requires before stopping.
- **Down a tier:** keep the scorecard, apply the lower target, and stop as soon as it is met. Do not discard kept rounds.
- **Either way,** put the change in the report: `Stakes: T2 → T3 after round 2 (the owner said the page goes to the full list)`.

Re-tiering, a missed blocker and a gap named by the judge are the only ways the scorecard grows after the freeze. A new target from the owner takes effect at the next stop check, and rows already on the scorecard stay.

## Small artifacts and large ones

The tier sets the budget's ceiling, and size decides how much of it is used.

- **A tagline, a subject line, a button label** at T3: few rows apply, rounds are cheap, and variants cost almost nothing. Go to the restart early and compare three structurally different candidates on the scorecard rather than polishing one.
- **A long document or a multi-screen flow:** climb the part with the highest stakes first (the opening page, the first screen, the pricing section). A lens scored over forty pages loses resolution; score the critical part in full and sample the rest.
- **A set of artifacts** (a deck plus its follow-up email): one run each, highest stakes first. The second run reuses the frame.

A run that hits its target at the baseline is a good result, and reporting it takes two lines. The point of rating stakes is to make that outcome normal for work that does not need more.
