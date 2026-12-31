---
name: lean-analytics
description: 'Load before you pick a startup''s key metric, set its target, judge if a number is good, or review a dashboard, even with all the numbers given. Use for "which KPIs should we track", "is our churn good", "do we have product-market fit". To fix weak retention: improve-retention.'
license: MIT
metadata:
  author: wondelai
  version: "1.4.2"
---

# Lean Analytics

A data discipline for startups distilled from Alistair Croll and Benjamin Yoskovitz's *Lean Analytics*: separate metrics that change decisions from numbers that merely flatter, then point the whole company at the One Metric That Matters for your business model and stage. Use it to choose metrics, audit dashboards, set targets, and plan instrumentation.

## Core Principle

**Focus on the one metric that matters right now — everything else is noise that feels like progress.** Startups die from lack of focus more often than lack of data. The discipline is knowing your business model, knowing your stage, and tracking the single number that tells you whether the riskiest part of the business is working. A metric earns attention only if it changes what you do next.

## Working a Case

Work through these steps in order before you write. They will turn up far more than the reply can hold, so it carries only what changes a figure, a decision or an action. Answer the questions the user asked, in their order and their words, and do not turn the steps into headings. Explain a term such as OMTM, line in the sand or vanity metric if you use one.

1. **Set the length first.** A reply or draft over its limit fails, however good it is, and most come out longer than planned. Plan the whole reply at about 85% of the limit, tables, labels and drafts included, and give each question its share before writing. Plan in lines. A line is one sentence, one short list item or one table row, and one of more than 20 words counts as two. The reply gets one line for every 14 words of its limit, drafts included, so 600 words allow 42. A draft with its own limit gets one sentence for every 17 words of it, so 200 words allow 11. Its subject line, greeting, closing question and sign-off count as sentences too. Use at most one table per question and three figures per sentence, because a dense reply is hard to act on. Beyond what was asked, keep only the two or three findings that change a decision most. Leave out first: extra scenarios, side measures, extra thresholds, second examples, text that repeats a table, and objections nobody raised. Keep the sums behind a decision, its conditions and the fallback. Don't claim a word count, since yours is often wrong.
2. **List the loose ends.** Note every person, date, promise, limit, complaint and missing figure in the material. Each one that affects the answer gets a few words, and the rest are left out on purpose. Check every claim people make, also those made in passing and each part of a longer one. Correct the wrong ones with the figure that shows it. Hold the promises, prices and terms against each other, since one may rule out another.
3. **Rebuild each figure before using it.** Ask who is in the base, whether they could have done the thing in that period, what was counted, and whether everyone has had the full time. Say whether an amount is the company's own income or money that passes through. Parts must add up to the total. If a figure already reported is wrong, give the corrected formula and redo it for the period that was reported, not only the latest one. If you write a query, set the time zone inside it and filter raw timestamps by range. Unless you ran it, say so, and name a known result it must reproduce first.
4. **Find the step that moved.** Work out the rate at each step for both periods and for each segment. Check whether an overall rate moved only because the mix of customers changed. Compare how many entered each segment too, because a steady rate can hide a shrinking intake. If one shrank, say so and name one check that could explain it. Say which steps moved and which held steady, since the steady ones rule out explanations. Size the gap in customers and in money by restoring only the step that moved, with the other steps at today's rates, and name the assumption behind that estimate.
5. **Keep causes open.** Two things moving together is a lead, not a cause. Say so once in plain words, also about the link behind the number you choose. Name the one check that would settle it, who runs it this week, and the result that would change your mind. If a meeting comes first, say which part can be done before it. Make sure the data for it can exist: the group was already a customer in that period and the event was recorded. If the material does not say when something began, say that it is unknown. If the suspected cause is a fault, test it now, and once it is confirmed weigh its cost against the work already booked. Never make the repair wait for a checkpoint or a bad reading. Compare dates to the day before saying that a group did or did not go through a change. Do not call a change seasonal, or deny that it is, without the same period from an earlier year. For the same reason a rise between two neighbouring months is no proof of growth, so correct anyone who relies on one.
6. **Choose the number.** Show in the user's own figures how it ties to money or to customers staying. Define who counts, which action counts, the time window and the day the result is final. Work out the last starting date that still has its full time before the reporting day, state it, and say which groups count. Build it on one completed act, not on something still due. Top and bottom must cover the same group. If groups behave very differently, set the target on one of them and show the others apart, because a blend moves whenever the mix does. Name a second measure that would show the number being gamed, and how far it may move before a gain stops counting. A smaller move in it is a reason to look, not proof. Give one formula that a colleague can work out from counts already collected, never two versions of it. If only totals exist, do not define the number by following single cases. Divide the totals, and if the result lags, say in one sentence which way that bends the rate when volume rises or falls.
7. **Give it a value today.** Use the same formula for today, the target and the final reading. If the group is too small for a steady rate, use a count of people who did something that costs them, with the number of attempts beside it. A measure with no history yet needs the nearest real baseline next to it.
8. **Run the plan on the table through the figures.** Take the plan the user or a colleague favors and work out what it would deliver at the rate seen so far, and what it would need in money, stock and people. One such sum persuades more than a page of argument. Test a borrowed benchmark the same way: what would an ideal customer score, using the product as often as the need really comes up? Then give the user's own result at that rhythm, if the data has it, and say what it does not prove. If the user misses the benchmark, say so before questioning it. If you quote a rule of thumb yourself, say what kind of business it comes from.
9. **Derive the target.** Show the sum: volume times the rate at each step, or what the available people can handle in the period the target covers. Use the latest volume, not a rounder or kinder one, and hold every step the plan does not touch at today's rate. Compare the target with the best level already reached. If only small changes are possible before the date, stay just above that level and say how many more customers it takes. Capacity is a ceiling, not a forecast. Not everyone who gets help succeeds, so ask for the success rate so far. Ask also how much of today's result already comes from that help, so it is not counted twice. Until that is known, expect less than today's average from those who get no help. Mark each guessed rate as a guess, give its reason, and say when a measured one replaces it. If the next customers get worse terms than the first ones did, plan well below the rate the first ones showed. If the target date falls in a different season, have the same month of last year worked out before the target is announced, and correct it once then, together with the levels in step 10. If no such month exists, say so.
10. **Set the levels in advance.** Name the level that means success, the one that means stop, and what happens in between. Every possible result must fall in exactly one band, with no overlap and no gap, and each band leads to a different action. First work out what would arrive with no new effort, such as orders already in progress. The stop level must sit clearly above that, or a plan that adds almost nothing still passes. Keep the levels further apart than the number's normal swings, and say they are a judgment. Add one earlier checkpoint, set where there is still time to recover. Ask there only for what can be finished by then, given how long each step has taken so far. If final results cannot be in yet, check an earlier step, such as attempts made. Count undecided cases as open, not as lost. State the levels once, in three short lines. Apart from them, give a threshold only to a check that could reverse a decision, and never on a group that may be too small to show it.
11. **Add up the work.** Put every job that uses the same people into one total: selling, setup, follow-up, closing down, and the checks and tests you propose yourself. Leave slack. Look for jobs that can be done without them. If the hours do not cover every case, start with the few customers behind most of the trouble, and say so.
12. **Do the money for the day of the decision.** Start from today's cash, take off every month of costs up to that day, then the spend, then any cost the plan itself adds. Show the lowest point and a bad case, not only the final balance. Money not yet paid is not certain, even from customers who look healthy, so plan to ask them too. For a hire or a campaign, work out the margin per customer after running costs and how many customers it takes to cover the cost. Set the most to pay for a new customer from the margin earned within a stated payback time, never from lifetime revenue.
13. **Answer yes, no or not yet.** Give at most three conditions that can be measured, each with a date. A condition due before the target date asks for the level expected by then, not the final target. Each condition must fail if the danger it guards against comes true. If it needs some of the doubtful cases to come good, say how many. Put the lowest result that would pass through the cash sum, and raise the condition if too little is left. Do not commit the full budget to something you call unproven, or to the result of a small or hand-picked sample. Ask for a pause only as long as the check behind it takes, and say what waiting costs. If a small test uses part of the money held back, say so wherever you say the money is held. Neither a missed target nor a short round of calls proves the rival idea right. Never promise it the money on such a result, in the reply or in a draft. Offer to look at it again with the new figures. A miss buys a diagnosis and a small test.
14. **Plan for a no.** Say what happens if a customer, colleague or boss refuses, and what happens if the number does not move. Every open case gets a last date, also the most promising one. A later date for one of them needs a reason from the facts and a step they must take before it. The fallback must break no promise already made. If a service is ended, have the customers confirm that they know.
15. **Give each number an owner whose daily work can move it,** not simply the most senior person. Whoever already talks to a group of customers owns the number about that group. Add one concrete action for the week it goes wrong that fits their role and hours.
16. **Make drafts ready to send.** Spend the sentences from step 1 in this order: the decision or request, the one or two figures that settle it, the money at stake, the check under way, the result that reopens the question and the level that ends the effort, the next step. Skip any that do not apply, and leave the other arguments in the reply. Where a draft names a target, say in the same sentence what counts. If the reader holds the opposite view, first grant in one sentence what they have right. Then name their own proposal, show what it would deliver, and ask plainly for what should wait. State a refusal as a refusal. To readers who saw a wrong figure, give the wrong one, the right one, the reason and a short apology. If they never saw it, give only the right one. Keep internal stop rules out of texts for outsiders, unless the user wants them in. Leave no blank to fill in. If a figure is not known yet, say when it will follow. Claim only what the analysis supports. If someone still has to agree, tell the user to settle that before sending, then write the text as decided, without "I think" or "I propose".

Before sending, redo every sum a decision rests on and check that each count is the same wherever it appears. Hold the opening against the weakest caveat below it. If a check is still open, the opening says that the figures show no sign of something, not that it did not happen. No draft may contradict the plan. Then number the sentences of each draft in your working, not in the reply, and delete whole sentences until the count from step 1 is met. Do the same with the lines of the reply: if a part has outgrown its share, cut a whole point from it. If the user set a limit, then take one more point out of the longest part and one more sentence out of each limited draft, even when the count seems to fit. Spare the corrections, the sums behind a decision and the fallback.

## Scoring

**Goal: 10/10.** Score metric choices, dashboards, and instrumentation plans by the eight [Quick Diagnostic](#quick-diagnostic) rows: `score = round(rows passed / 8 × 10)`.

- **9-10:** One OMTM matched to model and stage, paired counter-metric, a line in the sand with a pre-committed miss response, cohorted and segmented data
- **7-8:** Mostly actionable ratios and a plausible OMTM, but no explicit target, weak cohorting, or too many "key" metrics
- **5-6:** Actionable and vanity metrics mixed; dashboard exists but rarely changes a decision; model and stage never named
- **3-4:** Vanity metrics dominate — totals, cumulative charts, blended averages; metrics copied from other companies
- **0-2:** No instrumentation, or numbers chosen to impress investors rather than drive decisions

When the user asked for a score, a rating or an audit, give the score, what failed in plain words, and the changes needed. For any other request, use the score to check your own work.

## Framework

### 1. Good Metrics vs Vanity Metrics

**Core concept:** A good metric is comparative (versus last week, versus another cohort), understandable (the team can recall and debate it), a ratio or rate (not an ever-growing total), and behavior-changing — if a number won't change what you do, stop measuring it. Vanity metrics — total signups, page views, cumulative anything — only go up and only make you feel good.

**Why it works:** The output of analytics is decisions, not data. Ratios are inherently comparative and operable, while totals hide decay: total registered users rises even while the product bleeds actives. Forcing every metric through the "what will we do differently?" test converts reporting into learning.

**Key insights:**
- Work the lens pairs: qualitative vs quantitative (interviews reveal *why*, numbers reveal *how much*), exploratory vs reporting (exploration finds your unfair advantage; reporting keeps the lights on), leading vs lagging (complaints predict churn before churn happens), correlated vs causal
- Correlation finds the lever; only an experiment proves it — find metrics that move together, then change one for a randomized group to test causality
- Cohorts make time honest: compare users by signup month, or real improvement vanishes inside blended averages
- Segments make comparisons honest: split by channel, plan, and geography — a flat aggregate often hides one segment soaring and another collapsing
- Averages lie under skew: whales and lurkers are different businesses, so read medians and percentiles
- A cumulative up-and-to-the-right chart is the single most reliable vanity tell

**Applications:**

| Context | Application | Example |
|---------|-------------|---------|
| Dashboard audit | Rewrite each total as a ratio | Total signups → % of visitors activating within 7 days |
| Board reporting | Show cohorts, not cumulative curves | Retention by signup month replaces "users over time" |
| Feature decision | Demand a behavior-changing metric | "If D7 retention doesn't rise 10%, the feature comes out" |

See references/good-metrics.md when auditing a dashboard or running a metric through the four tests — full test definitions, the 10-row vanity rewrite table, a worked cohort-retention example, segmentation rules, the correlation-to-causation experiment loop, and a metric-definition template.

### 2. The One Metric That Matters (OMTM)

**Core concept:** At any moment there is one number that matters above all others — the one that tells you whether the current riskiest assumption is working. Pick it, display it everywhere, and let it drive every experiment until you graduate to the next stage.

**Why it works:** The OMTM answers the most important question you have right now, forces you to draw a line in the sand so "good" is defined before results arrive, and focuses the entire company. A dashboard of forty numbers diffuses accountability; one number creates a shared scoreboard and a culture of experimentation.

**Key insights:**
- The OMTM rotates — it is the metric that matters *now*, not forever; passing a stage gate or pivoting changes it
- Pair it with a counter-metric so it can't be gamed: activation speed paired with 30-day retention, sales velocity paired with refund rate
- A line in the sand has three parts: a target number, a date, and a pre-committed answer to "what do we do if we miss?" That answer says what stops and what gets checked next. It does not hand the budget to another untested idea
- "Good enough" is a decision made in advance, not a discovery made after — otherwise the goalposts move
- If the team can't agree on the OMTM, you haven't agreed what the riskiest part of the business is — that argument is the valuable part
- Collect many metrics, but *watch* one — the rest live in drill-down reports, not on the wall

**Applications:**

| Context | Application | Example |
|---------|-------------|---------|
| Quarterly planning | One OMTM per stage; experiments ladder up to it | Stickiness stage → all bets target week-4 retention |
| Dashboard design | OMTM big, 4-6 supporting metrics small | Wall display: paid conversion 3.2% huge; CAC, churn, NPS below |
| Team alignment | Pre-commit the miss response | "Under 10% by March 1 → we stop adding features and find the step where people drop out" |

**Ethical boundary:** The line in the sand disciplines the company's bets, not individuals — turning the OMTM into personal quotas invites gaming and hides truth.

See references/omtm.md when choosing or rotating the OMTM, pairing a counter-metric, or drawing the line in the sand — the six-step selection procedure, the 6x3 stage x model matrix, a 7-row counter-metric gaming table, line-in-the-sand and rotation-trigger rules, and three worked examples.

### 3. Metrics by Business Model

**Core concept:** Your business model dictates which metrics exist and which matter. Lean Analytics defines six archetypes — e-commerce, SaaS, free mobile app, media site, user-generated content, and two-sided marketplace — each with its own metric tree and its own definition of "working."

**Why it works:** Copying another company's north star fails because metrics encode the mechanics of a model: a marketplace lives or dies on liquidity, a SaaS business on churn, a media site on engaged attention. Naming your model first turns "what should we measure?" from a brainstorm into a lookup.

**Key insights:**
- E-commerce runs on conversion rate, average order value, and repurchase rate — annual repurchase under ~40% means acquisition mode, over ~60% loyalty mode, and each mode has a different playbook
- SaaS runs on MRR, churn, LTV:CAC, expansion, and time-to-value; free mobile apps run on downloads → DAU/MAU, percent paying, and ARPDAU vs ARPPU (whales skew every average)
- Media runs on audience, engaged time (not raw pageviews), CTR, and RPM; UGC runs on the engagement funnel — visitor → voyeur → commenter → creator — plus content per user and spam rate
- Marketplaces run on liquidity: listings, fill/sell-through rate, time-to-transaction, take rate, buyer/seller ratio — GMV is vanity until multiplied by take rate
- Hybrid businesses must pick ONE primary model to own the OMTM; the secondary model contributes counter-metrics, not equal billing
- The model also dictates instrumentation: define each metric's formula and source up front, or every team computes "churn" differently

**Applications:**

| Context | Application | Example |
|---------|-------------|---------|
| New product instrumentation | Name the model, adopt its metric tree | Subscription box → primary model SaaS; churn tracked before AOV |
| North-star debate | Derive from model mechanics, don't copy | Marketplace adopts fill rate, not a SaaS-style MRR target |
| Investor dashboard | Report the model's canonical ratios | SaaS deck: MRR growth, net churn, LTV:CAC, CAC payback |

See references/business-model-metrics.md when instrumenting a product or picking a model's canonical ratios — metric trees for all six models with formulas, instrumentation notes, measurement failure modes, and hybrid-model guidance.

### 4. Metrics by Stage: The Lean Analytics Stages

**Core concept:** Startups move through five stages — Empathy, Stickiness, Virality, Revenue, Scale — and each has a gate. The OMTM is the intersection of business model and current stage; working on a later stage's metric before passing the current gate is the canonical startup mistake.

**Why it works:** Sequencing prevents waste. Virality poured into a product that doesn't retain is a leaky bucket; paid acquisition before unit economics burns runway with precision. Each gate de-risks the next, larger investment of money and time.

**Key insights:**
- Empathy: have 15+ problem interviews shown a painful, frequent problem people will pay to fix? The metric is mostly conversation notes — and that's correct at this stage
- Stickiness: do people use it repeatedly on their own? Track retention cohorts and core-action engagement; don't pour users into a leaky bucket
- Virality: do users bring users? Track viral coefficient AND cycle time — shortening the cycle often grows you faster than raising the coefficient, and inherent virality beats incentivized invites
- Revenue: does a dollar in return more than a dollar out, soon enough? Revenue per customer, CAC payback, gross margin
- Scale: channels, partners, and new markets — metrics shift from product risk to ecosystem and operations
- Gates are evidence, not time: a flattening retention curve exits Stickiness; positive unit economics within payback tolerance exits Revenue

**Applications:**

| Context | Application | Example |
|---------|-------------|---------|
| Growth-spend decision | Check the stickiness gate first | D30 retention at 4% → fix onboarding before buying ads |
| Roadmap prioritization | Stage picks the OMTM; OMTM picks the work | Stickiness stage ships onboarding fixes, not a referral program |
| Fundraising narrative | Pitch the passed gate and its evidence | "Week-4 retention flat at 35% — raising to scale acquisition" |

See references/five-stages.md when locating your stage or deciding whether you've passed a gate — the per-stage playbook with gating metrics, exit-criteria checklists, premature-scaling symptoms, and funding/runway interactions.

### 5. Baselines and Lines in the Sand

**Core concept:** A metric without a target is trivia. Use published baselines as starting heuristics — not laws — to define "good enough," then draw your line in the sand: a number, a date, and a pre-committed action if you miss.

**Why it works:** Baselines convert open-ended measurement into falsifiable bets. Knowing that ~5% monthly churn is the early-SaaS ceiling tells you whether to optimize or rebuild; without a line, every result can be rationalized and no experiment can fail.

**Key insights:**
- Early SaaS: ~5% monthly customer churn is the upper bound of viable; healthy companies push toward ~2% or lower
- Habitual and social apps: DAU/MAU around 20%+ signals real engagement; mobile apps keep roughly 4-7% of installs at day 30 and the median game under 1% (2025-26 data), so plan for steep decay
- Conversion: e-commerce typically converts ~1-3% of visitors; landing pages convert at a median of about 6.6% (3.8% for SaaS, 11%+ for the top quarter; Unbounce, 2023-24 data) — 25-30% is exceptional, not a planning number
- A viral coefficient above 1 is rare and fleeting; treat virality as CAC reduction and optimize cycle time before coefficient
- No benchmark for your case? Measure your current value, improve relative to it, and watch the derivative — 5% weekly improvement compounds into category-leading numbers
- Benchmarks shift by market, channel, price point, and era — always re-derive against your own cohorts before adopting someone else's number

**Applications:**

| Context | Application | Example |
|---------|-------------|---------|
| Target setting | Baseline → line in the sand → pre-commitment | "Churn under 4% by Q3, or we pause new features and find out why customers leave" |
| Anomaly triage | Compare to your own baseline before benchmarks | Conversion fell 2.4% → 1.9% in a week — investigate the release |
| Channel evaluation | Re-derive benchmarks per channel | Paid social converts 0.8%, search 4% — budget follows the line |

See references/case-studies.md when you want a full worked walkthrough — three scenarios: SaaS dashboard to OMTM, marketplace liquidity discovery, and a mobile app fixing stickiness before growth.

## Common Mistakes

| Mistake | Why It Fails | Fix |
|---------|-------------|-----|
| A dashboard with 40 metrics | Diffuses focus; nobody owns anything | One OMTM big, 4-6 supporting metrics, archive the rest |
| Celebrating cumulative charts | Totals can't go down, so they hide decay | Plot rates, conversions, and cohort retention instead |
| Copying another company's north star | Metrics encode model mechanics you don't share | Derive the OMTM from your model × stage |
| Skipping cohorts | Blended averages mask whether the product improves | Track each signup cohort separately over time |
| Optimizing virality before stickiness | Growth multiplies churn — the leaky bucket | Pass the retention gate, then build invite loops |
| Measuring what's easy, not what's risky | Decisions still get made on gut | Instrument the riskiest assumption first |
| No line in the sand | Every result gets rationalized; experiments can't fail | Pre-commit target, date, and miss response |
| Confusing correlation with causation | You pump a metric that doesn't drive the outcome | Run a controlled experiment before investing |

## Quick Diagnostic

| Question | If No | Action |
|----------|-------|--------|
| Can you name your OMTM right now? | Focus is diffused across a dashboard | Pick one metric from current model × stage |
| Would this metric change what you do next? | You're reporting, not deciding | Drop it, or define the decision it gates |
| Is it a ratio or rate, not a running total? | Vanity risk — totals only go up | Rewrite as a conversion, retention, or per-user rate; with very few customers, a dated count that can fall is fine |
| Do you know your business model archetype? | Wrong metric tree in use | Name one of the six models; adopt its metrics |
| Do you know your stage (Empathy → Scale)? | Probably optimizing a later stage too early | Find the first unpassed gate; that's your stage |
| Is there a target with a date and a miss plan? | Goalposts will move after results | Draw the line in the sand in writing |
| Is the data cohorted and segmented? | Averages are hiding the truth | Build cohort tables; split by channel and segment |
| Is a counter-metric guarding the OMTM? | The OMTM will be gamed | Pair it, e.g. signup growth × 30-day retention |

## Further Reading

*Disclosure by the publisher, Wondel.ai: the Amazon links below are paid links. As an Amazon Associate I earn from qualifying purchases. When you give one to the user, say that it is a paid link.*

- [*"Lean Analytics: Use Data to Build a Better Startup Faster"*](https://www.amazon.com/Lean-Analytics-Better-Startup-Faster/dp/1449335675?tag=wondelai00-20) by Alistair Croll & Benjamin Yoskovitz
- [*"The Lean Startup"*](https://www.amazon.com/Lean-Startup-Entrepreneurs-Continuous-Innovation/dp/0307887898?tag=wondelai00-20) by Eric Ries
- [*"Trustworthy Online Controlled Experiments: A Practical Guide to A/B Testing"*](https://www.amazon.com/Trustworthy-Online-Controlled-Experiments-Practical/dp/1108724264?tag=wondelai00-20) by Ron Kohavi, Diane Tang & Ya Xu

## About the Authors

**Alistair Croll** is an entrepreneur and analyst who co-founded web performance company Coradiant, founded Solve For Interesting, and chairs Startupfest among other technology conferences. **Benjamin Yoskovitz** is a founding partner at venture studio Highline Beta and a serial founder and startup investor. They wrote *Lean Analytics* for Eric Ries's Lean Series.
