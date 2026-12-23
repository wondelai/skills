# Fallback Rubrics

Built-in lenses for runs where no installed skill covers the medium, or where the tier calls for more lenses than are installed. Each rubric is eight pass/fail rows. They are Wondel.ai conventions, deliberately plain; an installed skill that covers the same ground replaces the matching rubric.

## Contents

- When to use these
- How each Purpose row is tested
- Document
- Deck
- UI screen or flow
- Landing or marketing page
- Email or message
- Data artifact
- Blockers by medium
- Where the thresholds come from

## When to use these

- **No relevant skill is installed.** Use the rubric for the medium as the job lens.
- **The tier wants more lenses than exist.** Fill the count from here.
- **A lens came out thin** (fewer than four rows after clean-up). Fold its rows into the nearest lens, and use the rubric for the medium if no other candidate skill is left.

A rubric counts as one lens. Its rows go on the scorecard before the freeze like any others, and they are cleaned up the same way: drop what cannot apply, merge exact duplicates.

## How each Purpose row is tested

The five Purpose rows are listed in `SKILL.md` and are on every scorecard. These are the tests that produce their evidence.

**P1, the job is visible at first sight: the five-second test.** Look at the first screen, the first paragraph or the first slide for five seconds, or read only that much. Then write one sentence saying what the artifact is for. Compare it with the job in the frame. It passes when the two match without help from anything further down. This test is strongest when someone who has never seen the artifact does it, which is one reason for the independent judge.

**P2, fit to the reader: the stranger's word list.** List every term the named reader might not know and every piece of knowledge the text assumes. Then check length against the reader's time: people read about 200 to 250 words a minute, so a reader with five minutes gets about a thousand words. Check the device as well: a phone reader gets a version that works at phone width. It passes when the word list is empty or every item is explained, and the length fits.

**P3, the next step is explicit: find the ask.** Locate the one thing the reader should do, know or decide. It passes when it is stated in plain words, appears where a reader ends up (the top and the end of a page, the first lines of an email, the last slide of a deck), and there is one primary ask, not three of equal weight. Where the owner really has several asks (a status update with two requests), it passes when they sit together in one place, in order, each with its deadline.

**P4, everything is true: the fact ledger.** List every fact, number, name, date and link. Mark each as *given by the owner*, *checked against a source*, or *unchecked*. Open every link. It passes when nothing is unchecked. A fact the owner supplied counts as sourced: keep it, and raise any doubt as a question. Deleting an owner's fact because it could not be verified here changes their message without their consent.

**P5, nothing extra: the deletion test.** For each section, paragraph, slide or element, name what the reader would lose if it were removed. Anything that survives only because it "might be useful" fails the row. This is the row that catches a loop adding its way to a higher score. It does not ask for the shortest artifact: a product screenshot, a worked example or an answered objection passes when the reader would miss it.

## Document

For memos, reports, proposals, specs and other prose.

| # | Row | How to check |
|---|---|---|
| D1 | The first paragraph states the conclusion or the ask | Read only the first paragraph; the point of the document is in it |
| D2 | The headings alone outline the argument | Read only the headings, in order |
| D3 | Each paragraph makes one point, stated in its first sentence | Read the first sentence of every paragraph; the document still makes sense |
| D4 | Every claim the argument rests on has its evidence beside it | For each key claim, point to the number, example or source in the same section |
| D5 | Each thing has one name throughout | List the key terms; no synonyms for the same thing |
| D6 | No sentence needs a second reading | Flag sentences over about 30 words and any that had to be re-read |
| D7 | The document says what happens next | Every next step has an owner, an action and a date; a requested decision says who decides and by when |
| D8 | The length fits the reader's time and nothing is repeated by accident | Word count against the reader's time from the frame |

For a document made mostly of lists (notes, a checklist, a status update), read D3 as "each item makes one point" and drop D4 at the clean-up when no claim in it needs evidence.

## Deck

For presentations, whether presented live or sent to be read.

| # | Row | How to check |
|---|---|---|
| K1 | Slide titles are full statements that tell the story in order | Read the titles alone |
| K2 | Each slide carries one idea | Name each slide's idea in a few words; "and" means two slides |
| K3 | The opening states the audience's problem or stake before the solution | Check the first two slides |
| K4 | Every number has a unit, a period and a source, and the key number is the largest thing on its slide | Inspect each slide with a number |
| K5 | Text is legible at presentation size and slides are not scripts | Body text about 24 pt or larger; about 40 words or fewer on a presented slide |
| K6 | Every visual carries information | Each chart has a takeaway title; decoration is absent |
| K7 | Layout is consistent | Titles in the same position, one type scale, one meaning per colour |
| K8 | The last slide states the ask or the next step | The final slide is not "Thank you" or "Questions?" |

## UI screen or flow

For web and app screens, flows and components.

| # | Row | How to check |
|---|---|---|
| U1 | The screen's purpose and its primary action are evident without reading body text | One primary action, visually dominant, on a rendered view |
| U2 | Hierarchy survives a blur | Blur or squint at a screenshot; the eye lands on the most important element first |
| U3 | Text is readable | Contrast of 4.5:1 or more (3:1 for large text), measured; body text 16px or more on the web |
| U4 | Interactive elements look interactive and can be reached | Visible focus state; keyboard reaches everything; targets at least 24 by 24 CSS pixels (44 by 44 points on iOS) |
| U5 | Every action gives feedback | Loading, success and error states exist and say what happened and what to do next |
| U6 | The layout holds at the reader's widths | No horizontal scroll, clipping or overlap at phone and desktop widths |
| U7 | Spacing and type follow a scale | Measure a sample of gaps and sizes; no near-misses, no one-off values |
| U8 | Empty, long and failed content are designed | Rendered with real content at its shortest, longest and missing |

## Landing or marketing page

| # | Row | How to check |
|---|---|---|
| L1 | The headline says what the visitor gets, in their words, on the first screen | Five-second test on the first screen |
| L2 | One primary call to action, worded the same everywhere, visible without scrolling | Count distinct calls to action at phone and desktop widths |
| L3 | The page names who it is for and the problem before it lists features | Order of sections |
| L4 | Claims have proof beside them that the owner really has | For each claim, point to the number, named customer or demonstration |
| L5 | The main objections are answered on the page | Price, risk, effort and trust each have an answer |
| L6 | The page can be scanned | Headings carry the story; body 16px or more; lines of 45 to 75 characters |
| L7 | It loads fast and stays still | Largest Contentful Paint within 2.5 seconds and layout shift of 0.1 or less on a mobile profile |
| L8 | The page says what happens after the click | What the visitor gets, how long it takes, what it costs |

## Email or message

| # | Row | How to check |
|---|---|---|
| E1 | The subject line names the topic or the ask specifically | Read the subject alone |
| E2 | The first two lines carry the reason for writing and the ask | Read only those lines |
| E3 | One ask, or several that are numbered | Count the asks |
| E4 | It is as short as the ask allows and reads on a phone | Paragraphs of four lines or fewer at phone width |
| E5 | Tone and form of address fit this recipient | Compare with the reader in the frame |
| E6 | Everything needed to act is in the message | Date, link, file and context are present; no follow-up question is needed |
| E7 | Names, dates, amounts and links are right, and attachments are attached | Fact ledger; open each link |
| E8 | The close says what happens next and by when | Read the last two lines |

## Data artifact

For charts, dashboards and spreadsheets someone else will read.

| # | Row | How to check |
|---|---|---|
| X1 | The title states the takeaway, not the topic | Read the title alone |
| X2 | The chart type fits the question | Comparison, trend, share or distribution: the form matches |
| X3 | Axes, units, period and source are labelled | Inspect each chart; a shortened axis is marked |
| X4 | The scale does not distort | Bars start at zero; no unexplained second axis |
| X5 | Colour has one meaning and is not the only carrier | View in greyscale; labels or position still tell the series apart |
| X6 | The numbers are right | Re-derive each headline figure from the source |
| X7 | Nothing competes with the data | Gridlines, legends and decimals the reader does not need are gone |
| X8 | The number has a comparison | A target, a previous period or a benchmark is shown |

## Blockers by medium

A blocker caps the artifact score until it is fixed, so it is always the first move. Check for these at the baseline, whatever lenses are on the scorecard.

| Medium | Blockers |
|---|---|
| Document | A wrong fact or number; a wrong name or recipient; a required section missing (the price in a proposal); confidential content that should not be there; a contradiction on the main point |
| Deck | Unreadable at presentation size; wrong numbers; far too long for its time slot |
| UI | The primary action does not work; content clipped or unreadable on the reader's device; a keyboard trap; a path that loses the user's data |
| Landing page | The call to action is broken or leads nowhere; a claim about results, price or terms that the owner cannot support (looser unsupported wording fails P4 without capping the score); wrong price or terms; the page fails to load on a phone |
| Email | Wrong recipient or name; a broken primary link; a missing attachment; an unintended audience |
| Data artifact | Wrong totals; mislabelled units or period; a chart that contradicts its own numbers |

A blocker found after the freeze is added as a row, one of the few cases where the scorecard may still grow. Add it, re-score the baseline with it, and fix it first.

## Where the thresholds come from

- **Contrast of 4.5:1 and 3:1, and the 24 by 24 pixel target:** WCAG 2.2, success criteria 1.4.3 and 2.5.8 (level AA).
- **44 by 44 points on iOS:** Apple's Human Interface Guidelines.
- **Largest Contentful Paint within 2.5 seconds, layout shift of 0.1 or less:** the "good" thresholds of Google's Core Web Vitals.
- **Lines of 45 to 75 characters:** the range given in Robert Bringhurst's *The Elements of Typographic Style*.
- **Everything else** (16px body text, 24 pt slide text, 40 words a slide, 30-word sentences, eight rows a rubric): common conventions, used here as defaults. The project's own standards replace them.
