# Artifact Templates — remove-technical-debt

Skeletons this metaskill creates in the user's docs/ folder. OPERATIONS.md (optional team-topologies phase) is governed by the section heading named there, not duplicated here. Copy a skeleton the first time you create its file; if the file exists, extend it and preserve everyone else's sections.

## Tracker: docs/REMOVE-TECHNICAL-DEBT-PLAN.md

Created on first run (Operating Rule 2). One per journey, never shared. Phase Status is pre-filled with this journey's real phases.

```markdown
# Remove Technical Debt Plan

## Context
Intake answers, date started, project specifics.

## Phase Status
| Phase | Skill | Status | Artifact | Date |
|---|---|---|---|---|
| 1 | working-with-legacy-code | pending | TESTING.md + TECH-DEBT.md | |
| 2 | refactoring-patterns | pending | TECH-DEBT.md | |
| 3 | clean-code | pending | TECH-DEBT.md | |
| 4 | software-design-philosophy | pending | TECH-DEBT.md | |
| 5 | clean-architecture | pending | ARCHITECTURE.md | |
| 6 | pragmatic-programmer | pending | TECH-DEBT.md | |
| 7 | release-it | pending | RELIABILITY.md | |
| 8 | domain-driven-design | pending | ARCHITECTURE.md | |
Statuses: pending · in-progress · awaiting-evidence · done · deferred: <reason> · skipped: <reason>
Optional phases (system-design, ddia-systems, team-topologies) are added as rows here when their Add-when condition becomes true.

## Key Decisions
| Date | Phase | Decision | Rationale |
|---|---|---|---|

## Next Actions
- [ ] action (owner, due)
```

## docs/TESTING.md

Created in Phase 1. The safety net — what behavior is pinned, where the gaps are.

```markdown
# Testing

## Test Strategy
Pyramid, tooling, what "green" gates.

## Safety Net Map
| Module | Pinned behaviors | Test files | Gaps |
|---|---|---|---|

## Characterization Backlog
- [ ] module (risk, priority)

## CI Gates
```

## docs/TECH-DEBT.md

Created in Phase 1, extended by Phases 2, 3, 4, 6. The debt ledger — single queue for all code journeys.

```markdown
# Technical Debt

## Debt Ledger
| Item | Location | Type | Risk | Effort | Priority | Status |
|---|---|---|---|---|---|---|

## Smell Inventory
| Smell | Location | Refactoring | Status |
|---|---|---|---|

## Sprout / Wrap Register
Code added beside legacy (to fold back in later).

## Debt Budget & Broken-Windows Policy
Time per iteration; what gets fixed now vs boarded up with a ticket.

## Adopted Conventions
```

## docs/ARCHITECTURE.md

Created in Phase 5; extended in Phase 8. System structure and decisions — includes the domain model and data decisions (no separate DATA.md or DOMAIN.md).

```markdown
# Architecture

## System Context
What the system does, key integrations, load reality (back-of-envelope numbers).

## Layer Map & Dependency Rule
Layers, what depends on what, current violations.
| Violation | Location | Fix | Status |
|---|---|---|---|

## Bounded Contexts & Context Map
Contexts, relationships, anti-corruption layers.

## Domain Glossary (Ubiquitous Language)
| Term | Meaning | Code name |
|---|---|---|

## Data & Storage Decisions
Data models, storage engines, isolation levels, replication, system-of-record vs derived data.

## Decision Log
| Date | Decision | Why | Alternatives rejected |
|---|---|---|---|
```

## docs/RELIABILITY.md

Created in Phase 7. Production hardening status.

```markdown
# Reliability

## Integration-Point Audit
| Dependency | Timeout | Circuit breaker | Bulkhead | Retry policy | Status |
|---|---|---|---|---|---|

## Query & Resource Findings
Unbounded result sets, missing LIMITs/pagination, blocked threads.

## Health Checks & Metrics
Deep health checks · RED metrics · symptom-based alerts.

## Deploy vs Release
Feature flags, expand-contract migrations, rollback plan.
```
