# Artifact templates — grow-app

Skeletons for every docs/ file this journey writes. If a file exists, extend it under the headings each phase names and preserve everyone else's sections; if it is missing, create it from the skeleton below, copied in full. The headings are shared with other journeys: do not rename or reorder them.

## Tracker: docs/GROW-APP-PLAN.md

Create this on first run (Intake). Phase rows are pre-filled; fill Status and Date as the journey advances.

```markdown
# Grow an App Plan

## Context
Intake answers, date started, project specifics.

## Phase Status
| Phase | Skill | Status | Artifact | Date |
|---|---|---|---|---|
| 1. Habit loop | hooked-ux | pending | PRODUCT.md | |
| 2. Activation | improve-retention | pending | PRODUCT.md | |
| 3. Continuous discovery | continuous-discovery | pending | PRODUCT.md, CUSTOMER.md | |
| 4. Lean UX experiments | lean-ux | pending | EXPERIMENTS.md | |
| 5. Empowered team | inspired-product | pending | PRODUCT.md | |
| 6. One metric that matters | lean-analytics | pending | METRICS.md | |
| 7. Microinteractions | microinteractions | pending | DESIGN.md | |
| 8. Intrinsic motivation | drive-motivation | pending | PRODUCT.md | |
Statuses: pending · in-progress · awaiting-evidence · done · deferred: <reason> · skipped: <reason>

## Key Decisions
| Date | Phase | Decision | Rationale |
|---|---|---|---|

## Next Actions
- [ ] action (owner, due)
```

## docs/METRICS.md

Created in Phase 6 (lean-analytics). Creates: improve-business, grow-app.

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

## docs/PRODUCT.md

Extended across Phases 1, 2, 3, 5, and 8; create it here if the project has no PRODUCT.md yet. Creates: create-app, create-business. Extends: grow-app, improve-app.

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

## docs/CUSTOMER.md

Extended in Phase 3 (and optional jobs-to-be-done).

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

Extended in Phase 4.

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

## docs/DESIGN.md

Extended in Phase 7 (Microinteraction Inventory).

```markdown
# Design System

## Design Direction
Signature moment, personality, references.

## Typography
Typefaces, scale, measure, line height, loading strategy.

## Tokens
Spacing scale · color palette (shades, tinted grays) · shadows.

## Components
| Component | Decision | Status |
|---|---|---|

## UX Audit Findings
| Issue | Heuristic | Severity (0-4) | Fix | Status |
|---|---|---|---|---|

## Microinteraction Inventory
| Interaction | Trigger/Rules/Feedback/Loops | Fix | Status |
|---|---|---|---|
```

## docs/OFFER.md

Extended by the optional monetizing-innovation phase.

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

Extended by the optional contagious phase.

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

## docs/STRATEGY.md

Extended by the optional crossing-the-chasm phase.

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
