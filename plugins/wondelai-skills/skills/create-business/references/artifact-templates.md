# Artifact Templates — create-business

Skeletons for every docs/ file this journey writes. If a file exists, extend it under the headings each phase names and preserve everyone else's sections; if it is missing, create it from the skeleton below, copied in full. The headings are shared with other journeys: do not rename or reorder them.

## docs/CREATE-BUSINESS-PLAN.md (tracker)

The Phase Status table is pre-filled with this journey's ten phases.

```markdown
# Create a Business Plan

## Context
Intake answers, date started, project specifics.

## Phase Status
| Phase | Skill | Status | Artifact | Date |
|---|---|---|---|---|
| 1 Find the real job | jobs-to-be-done | pending | CUSTOMER.md | |
| 2 Validate the job | mom-test | pending | CUSTOMER.md | |
| 3 Test riskiest assumption | design-sprint | pending | EXPERIMENTS.md | |
| 4 Smallest MVP + BML loop | lean-startup | pending | PRODUCT.md, EXPERIMENTS.md | |
| 5 Strategy kernel | good-strategy-bad-strategy | pending | STRATEGY.md | |
| 6 Uncontested space | blue-ocean-strategy | pending | STRATEGY.md | |
| 7 Positioning | obviously-awesome | pending | POSITIONING.md | |
| 8 Grand Slam offer | hundred-million-offers | pending | OFFER.md | |
| 9 Pricing | monetizing-innovation | pending | OFFER.md | |
| 10 Beachhead | crossing-the-chasm | pending | STRATEGY.md | |
Statuses: pending · in-progress · awaiting-evidence · done · deferred: <reason> · skipped: <reason>

## Key Decisions
| Date | Phase | Decision | Rationale |
|---|---|---|---|

## Next Actions
- [ ] action (owner, due)
```

## docs/CUSTOMER.md

Created in Phase 1, extended in Phase 2 (and optional continuous-discovery).

```markdown
# Customer

## Job Statement
When [situation], I want to [motivation], so I can [outcome].

## Job Dimensions
| Dimension | Description |
|---|---|
| Functional | |
| Emotional | |
| Social | |

## Competing Alternatives
| Alternative (incl. non-consumption) | Why hired today | Weakness |
|---|---|---|

## Interview Evidence
| Date | Who | Concrete facts (past behavior) | Commitment given |
|---|---|---|---|

## Validation Verdict
Decision (proceed / revise / stop) and reasoning.

## Segments & Best-Fit Customer
```

## docs/EXPERIMENTS.md

Created in Phase 3, extended in Phase 4.

```markdown
# Experiments

## Experiment Cards
### EXP-001 — [name]
- Hypothesis: We believe [outcome] if [who] [does what] because [reason]
- Type: sprint / smoke test / concierge / painted door / A-B
- Primary metric & threshold (pre-committed):
- Guardrail metric:
- Decision rule (pivot / persevere / iterate):
- Result & verdict:

## Experiment Backlog
| Idea | ICE (impact/confidence/ease) | Status |
|---|---|---|
```

## docs/PRODUCT.md

Created in Phase 4.

```markdown
# Product

## Vision
One paragraph.

## MVP Definition
Type, scope, what it deliberately excludes.

## Outcome Roadmap
| Outcome / problem | Job served | Priority | Status |
|---|---|---|---|

## Opportunity Solution Tree Notes

## Hook Model
Trigger → Action → Variable reward → Investment; weakest phase.

## Activation & Retention Plan
| Friction / moment | Fix | Owner | Status |
|---|---|---|---|

## Discovery Cadence
Weekly touchpoint plan.
```

## docs/STRATEGY.md

Created in Phase 5, extended in Phases 6 and 10 (and optional cold-start-problem).

```markdown
# Strategy

## Diagnosis
The single critical challenge.

## Guiding Policy

## Coherent Actions
| Action | Owner | Due | Status |
|---|---|---|---|

## No-List
What we explicitly will not do.

## Strategy Canvas & ERRC Grid
| Factor | Eliminate | Reduce | Raise | Create |
|---|---|---|---|---|

## Beachhead
Target segment, scoring rationale.

## Whole-Product Checklist
- [ ] gap (owner, priority)
```

## docs/POSITIONING.md

Created in Phase 7 (Brand Script and Key Messages via optional storybrand-messaging).

```markdown
# Positioning & Messaging

## Competitive Alternatives

## Unique Attributes → Value Themes
| Attribute | Value ("so what") | Proof |
|---|---|---|

## Best-Fit Customer

## Market Category
Choice (existing / subcategory / new) and rationale.

## One-Liner

## Brand Script (StoryBrand)
Character · Problem (external/internal/philosophical) · Guide · Plan · Call to action · Failure · Success.

## Key Messages
| Surface | Message | Status |
|---|---|---|
```

## docs/OFFER.md

Created in Phase 8, extended in Phase 9.

```markdown
# Offer & Pricing

## Offer Stack
| Element | Description | Honest value | Objection it kills |
|---|---|---|---|
Core offer · Bonuses · Guarantee · Scarcity/urgency (real only) · Name.

## Willingness-to-Pay Evidence
| Segment | Acceptable | Expensive | Prohibitive | Source |
|---|---|---|---|---|

## Leader / Filler / Killer Features
| Feature | Class | Tier placement |
|---|---|---|

## Tiers (Good / Better / Best)

## Price Metric
What we charge per, and why.
```

## docs/MARKETING.md

Created by the optional one-page-marketing phase; extended by predictable-revenue.

```markdown
# Marketing

## Target Market & Avatar
PVP niche choice · one-paragraph avatar.

## Before / During / After Grid
| Phase | Square | Current state | Plan |
|---|---|---|---|

## Channels
| Channel | Approach | Owner | Status |
|---|---|---|---|

## Word-of-Mouth (STEPPS)
| Lever | Idea | Status |
|---|---|---|

## Outbound Process
Roles, sequences, qualification, handoff.

## Referral & Invite Mechanics

## Nurture Sequences
```

## docs/METRICS.md

Created by the optional lean-analytics phase.

```markdown
# Metrics

## Stage & One Metric That Matters
OMTM · counter-metric · why now.

## KPI Definitions
| Metric | Definition | Actionable ratio? | Owner |
|---|---|---|---|

## Baselines & Targets
| Metric | Baseline (date) | Target | Line in the sand (miss response) |
|---|---|---|---|

## Funnel
| Stage | Conversion | Benchmark | Bottleneck? |
|---|---|---|---|

## Cohort Notes
```
