# Lenses

How to choose the skills that will judge an artifact, and how to turn each one into rows on the scorecard. The number of lenses per tier is set in `SKILL.md`; this file covers which ones and how.

## Contents

- What makes a skill a lens
- Finding candidates
- Ranking: job, craft, finish
- Routing by medium and job
- Lenses from outside this library
- Turning a skill into rows
- What a good row looks like
- Rows that need evidence outside the artifact
- Duplicates, conflicts and thin lenses
- A worked scorecard
- The lens is also the method

## What makes a skill a lens

A skill is a lens when it says what good looks like in terms that can be checked against an artifact. A skill that scores messaging, typography, usability or strategy is a lens. A skill that only describes a procedure (how to deploy, how to file a ticket) is not, because nothing in it can pass or fail a page.

Most skills in this library end in a Quick Diagnostic table and a 0-10 scoring rule. Those are ready-made lenses.

## Finding candidates

Read the descriptions of the skills available in the session, not only their names. A name says what a skill is called; the description says which artifacts and qualities it claims. When the agent shows names only, open each plausible skill's `SKILL.md` frontmatter and read the description before deciding.

A skill is a candidate when its description matches any of three things from the frame:

- the **medium** (landing page, screen, deck, email, README, dashboard),
- the **job** (convert, persuade, explain, onboard, decide, retain),
- a **quality** the artifact needs (clarity, hierarchy, readability, accessibility, speed, memorability).

Add the project's own standards as candidates: a design system, a brand book, a style guide, a glossary. They are part of the settled ground from the frame, they become a lens whose rows are their rules, and they outrank every skill.

When a skill that would clearly help is not installed, keep going with what is there and name it at the end of the report (for this library: `npx skills add wondelai/skills/<slug> --global`). A run is not paused to install things.

## Ranking: job, craft, finish

Rank the candidates in three groups and fill the tier's lens count from the top.

1. **Job lenses** judge whether the artifact does what it exists to do. For a landing page that is conversion and message; for a strategy memo, the quality of the strategy; for an onboarding flow, activation.
2. **Craft lenses** judge the medium: hierarchy and typography for a page, usability for a flow, structure for a document.
3. **Finish lenses** judge what separates good from memorable: stickiness, micro-details, performance, the hard simplicity review.

At T1 the one lens beside Purpose is the job lens. When no installed skill judges the artifact itself (a status update, meeting notes, a checklist), the job lens is the built-in rubric for its medium. At T2 add craft. Finish lenses arrive at T3, where polish on a sound base pays for itself. Finish lenses on an artifact that fails its job lens are wasted rounds.

## Routing by medium and job

Starting points from this library. Any installed skill that fits the medium, job or quality joins the same three groups.

| Artifact | Job lenses | Craft lenses | Finish lenses |
|---|---|---|---|
| Landing or marketing page | cro-methodology, storybrand-messaging | refactoring-ui, web-typography, ux-heuristics | made-to-stick, influence-psychology, high-perf-browser, top-design (brand pages), steve-jobs-design-review |
| Pricing page or offer | hundred-million-offers, monetizing-innovation | cro-methodology, refactoring-ui | influence-psychology, web-typography |
| Web app screen or flow | ux-heuristics, design-everyday-things | refactoring-ui, web-typography | microinteractions, steve-jobs-design-review |
| iOS screen or flow | ios-hig-design | design-everyday-things, ux-heuristics | microinteractions, steve-jobs-design-review |
| Onboarding, activation or retention surface | improve-retention, hooked-ux | ux-heuristics, design-everyday-things | microinteractions, drive-motivation |
| Lead quiz or assessment | scorecard-marketing | cro-methodology, ux-heuristics | influence-psychology |
| Strategy memo or plan | good-strategy-bad-strategy | The topic's own: blue-ocean-strategy, crossing-the-chasm, cold-start-problem, traction-eos | made-to-stick |
| Positioning or messaging document | obviously-awesome | storybrand-messaging | made-to-stick |
| Pitch or sales deck | made-to-stick, storybrand-messaging | hundred-million-offers, crossing-the-chasm | influence-psychology |
| Product spec, pitch or PRD | jobs-to-be-done, 37signals-way | inspired-product, lean-startup, continuous-discovery | made-to-stick |
| Experiment or MVP plan | lean-startup | design-sprint, lean-ux, lean-analytics | None |
| Marketing plan or campaign | one-page-marketing | contagious, storybrand-messaging | influence-psychology |
| Cold email or outbound sequence | predictable-revenue | made-to-stick | influence-psychology |
| Customer interview guide | mom-test | jobs-to-be-done, continuous-discovery | None |
| Developer docs, README, changelog | technical-documentation | None | None |
| Architecture or design document | system-design, clean-architecture | ddia-systems, release-it, software-design-philosophy, domain-driven-design | technical-documentation |
| Metrics plan or dashboard | lean-analytics | refactoring-ui | None |
| Team or management document (OKRs, one-on-one plan, org design) | high-output-management | drive-motivation, team-topologies, traction-eos | None |
| Negotiation brief | negotiation | influence-psychology | None |
| Status update, meeting notes, checklist, personal notes | Built-in Document rubric | None | None |

Where a cell says "None", fill the tier's count from the built-in rubrics in [fallback-rubrics.md](fallback-rubrics.md).

The table is a starting point, and the rows decide. A skill is a lens for this artifact only when its rows can be answered from the artifact: high-output-management can judge a set of OKRs, and its rows about how a manager runs one-on-ones say nothing about a status update. Read a skill's rows before choosing it.

## Lenses from outside this library

Skills from other libraries qualify on the same test. The kinds that most often add rows this library does not have:

| Kind of skill | What it adds | Group |
|---|---|---|
| Copy editing and voice | Sentence-level clarity, a named voice, removal of filler | Craft |
| Accessibility audit | WCAG checks: contrast, focus, labels, keyboard, screen reader | Craft |
| Performance and Core Web Vitals | Measured load and interaction speed | Finish |
| Platform guidelines (Apple, Material) | Native conventions for the target platform | Job, for native apps |
| Data visualisation | Chart choice, colour, labelling | Craft, for data artifacts |
| Search and discoverability | Titles, structure, metadata | Finish |
| A domain style guide (legal, medical, academic) | Required sections and wording | Job, where compliance is the job |

## Turning a skill into rows

Load the chosen skill, then take one of three paths.

**Case A: the skill has a diagnostic or checklist table.** Use its questions as the rows, in its wording. "Yes" is a pass. This is the normal case for this library.

**Case B: the skill has a scoring rubric with bands and no table.** Take the criteria of its top band and make each clause a row. A band that reads "body 16px+, measure under 75 characters, line-height 1.4+" is three rows.

**Case C: the skill is prose.** Write 5-8 rows from its named rules. Prefer rules it states as requirements, that can be observed in the artifact, and that are commonly broken. Keep the skill's own vocabulary so a failing row leads straight back to the section that explains the fix.

Some skills score a row on a scale instead of yes or no (0, 1 or 2 points; 1 to 10 per trait). A row passes at the level the skill itself calls strong: the top value of a three-step scale, 8 or more on a ten-point one. "Present but weak" is a fail. That is the point of a loop that aims high.

A skill's own penalty rules carry over. If it says one failure costs double or blocks shipping, treat that failure as a blocker.

Cap a lens at 12 rows. A longer checklist is trimmed to the rows that fit this artifact's job.

## What a good row looks like

Whatever the source, every row on the scorecard should be:

- **Binary:** it passes or fails, with nothing in between.
- **Observable:** a quote, a location, a screenshot or a measurement can decide it.
- **About the artifact:** it judges what is on the page, not how the team worked.
- **Single:** one thing per row. "Clear and concise" is two rows.

Rewrite a vague source row into this shape before the freeze, keeping its intent. "Is there enough white space?" becomes "No two unrelated groups sit closer together than related elements within a group." After the freeze the wording stays.

## Rows that need evidence outside the artifact

Some diagnostics ask about work behind the artifact: "Have we researched why visitors don't convert?", "Was this tested with five users?". The page alone cannot answer them.

Ask the owner once, at the freeze, as part of the stakes line or right after it. Then:

- **The evidence exists** (survey notes, interview snapshots, analytics): score the row against it.
- **The evidence does not exist, or nobody can say:** move the row to "Not judged" in the report. The gap is real and the owner should see it, but a row no move can pass only caps the score.

Where such a row has a core that can be seen on the page, keep the core as a row and move only the rest: "Do we have an objection table?" becomes "Each main objection has an answer on the page", and the table itself is not judged.

Rows about production (served over HTTP/2, cached at the edge) are judged where the artifact really runs: a preview or staging URL. If only a local file exists, they wait in "Not judged" too.

## Duplicates, conflicts and thin lenses

**Merge two rows only when one piece of evidence would always decide both the same way.** "Is text width constrained?" and "Is line length under 75 characters?" are one row: keep the measurable wording, in the lens closer to the job. Rows that look at the same element for different reasons stay separate. A headline can be instantly recognisable for usability and still fail the message lens because it talks about the company instead of the customer. That overlap is useful: a single cause that fails rows in several lenses is exactly what the climb ranks first.

The Purpose rows are never merged away. They are the guard, and they keep their full weight.

**Conflicts are settled at the freeze, by precedence:** the project's own standards, then Purpose, then the lens closest to the job, then the rest. Typical conflicts:

| Conflict | Settled as |
|---|---|
| A finish lens wants heavy motion; a performance lens caps load time | The job decides: on a conversion page speed wins, on a brand showcase the motion row stays and the budget is set for it |
| A message lens wants a story; the frame sets a length limit | The limit is settled ground; the story row is judged within it |
| A persuasion lens asks for scarcity or proof the owner does not have | The row fails until the owner supplies something true; nothing is written to pass it |
| The design system's type scale differs from a typography lens's ideal | The design system wins; drop the conflicting row |

The losing row is dropped at the freeze with a one-line note. Nothing is dropped later.

A row that can pass only with something the owner has not supplied (a real customer story, a guarantee, a surprising true fact) is marked *owner needed* with the question it raises, at the freeze or as soon as a round shows it. It stays on the scorecard and stays failed, no round is spent on it, and it does not count against the rule that no lens sits more than 2 below the target. Check the finish lenses for such rows before the first round: their top marks often depend on material only the owner has.

**A lens left with fewer than four rows is too thin to score:** one row would move it by a quarter of the scale. Fold its rows into the nearest lens or choose the next candidate.

## A worked scorecard

A launch landing page at T3, served from a preview URL. Seven lenses beside Purpose.

| Lens | Group | Rows in the skill | After clean-up | What changed |
|---|---|---|---|---|
| Purpose | Guard | 5 | 5 | Never changed |
| cro-methodology | Job | 7 | 5 | Two rows about documents behind the page (the objection table, the funnel map) moved to "Not judged"; the research row stays, scored against the owner's exit-survey notes |
| storybrand-messaging | Job | 7 | 5 | The five-second row and the single call-to-action row are decided by the same evidence as two cro-methodology rows; kept there |
| refactoring-ui | Craft | 8 | 7 | The text-width row merged into web-typography's measured line-length row |
| web-typography | Craft | 10 | 10 | Unchanged |
| ux-heuristics | Craft | 10 | 9 | "Can I find the search?" does not apply to a single page |
| made-to-stick | Finish | 6 | 6 | Each trait passes at 8 or more on the skill's ten-point scale |
| high-perf-browser | Finish | 8 | 8 | Measured on the preview URL |
| **Total** | | **61** | **55** | Frozen |

The scorecard is written out in this form, with every row listed under its lens, before the first score. Fifty-five rows is a normal size for T3. A T1 run on a team update would hold Purpose and one lens, about a dozen rows.

## The lens is also the method

A failing row says what is wrong. The skill it came from says how to fix it, in the section that owns that row. When a move targets a row, go back into that skill (and into its own references, if it points to one for the situation) and use its technique, its examples and its vocabulary instead of improvising.

Load that depth only when it is needed. Reading every lens's references before the baseline spends context on rows that may already pass. The order that works: descriptions to choose lenses, each skill's main file to extract rows, and a skill's deeper material when one of its rows becomes the target of a move.
