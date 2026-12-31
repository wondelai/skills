---
name: domain-driven-design
description: 'Load before you model a business in code, split a big system into parts, name classes or review rules that must always hold, even if the user gives all the facts. Use for "the same word means different things" or "one huge Customer class". Layers and frameworks: clean-architecture.'
license: MIT
metadata:
  author: wondelai
  version: "1.6.1"
---

# Domain-Driven Design Framework

Framework for tackling software complexity by modeling code around the business domain. The greatest risk in software is not technical failure -- it is building a model that does not reflect how the business actually works.

## Core Principle

**The model is the code; the code is the model.** Software should embody a deep, shared understanding of the business domain. When domain experts and developers speak the same language and that language is directly expressed in the codebase, complexity becomes manageable and the system evolves gracefully as the business changes.

## Working a Case

Think in this order. The reply follows the user's own questions, not these steps.

1. **Collect the facts.** List every person, date, amount, clause and side remark. Use each one or drop it on purpose. When people quote competing figures, say for each what it really measures. Before you say a total or list leaves something out, add it up item by item. Never invent a surname, role or figure.
2. **Rank the sources.** Signed or published terms beat habit, and habit beats what the code happens to do. Read each qualifying word in the terms: who is covered, from when to when, per what. Where two people disagree, say who the terms support. A flat claim by one person that a result depends on is unproven: say which record would confirm it and what changes if it is wrong.
3. **Split the overloaded word.** For each team, write down what one item is, when it starts and ends, and who may change it. A "patient" is a bed to the ward, a payer to billing and a case to research. Give each a plain name and its count. If the material can't give a count, say just that, not that nobody records it. Test each link in both directions for none, one and many, using the exceptions people mention. If the user wants one definition or one central record, say what it would break for each team.
4. **Sort the rules by timing.** For each rule, say whether it holds at every moment or may lag, until when, and who notices a breach. Show the two kinds in separate lists. A rule that always holds is checked and saved in one step, and the check counts everything that uses up the same limit, including amounts kept in another system. Every way in passes the same check: new records, later changes and entries made by hand. The only extra in that step is a short note of work still owed. The work itself, and any wait for an outside service, comes afterwards and must be safe to repeat. A later clean-up does not enforce such a rule. Before blaming a check for being slow, add up what each kind of change costs.
5. **Follow one item through its whole life:** created, changed, stopped, corrected, closed. Parts that end at different times need their own dates and status. Keep the earlier version whenever something changes. Every block needs a named person and an action that lifts it. Look for steps that can run twice.
6. **Draw borders where changes stop travelling together,** not around nouns. Back each grouping with how often its parts changed together and how often alone, if the material shows it. For each border, name every field the receiver needs, where the giver gets it, the event that triggers the handover, and who may change it afterwards. Check that this event really happens in every channel, including a new one. A settled fact is a fixed copy, corrected only by a new dated entry. For a cancellation, ask the business when it takes effect, how late each part may learn of it, and what may still happen in between.
7. **Plan the switch from today's system.** First stop the harm and start recording the missing data for new cases, so the backlog stops growing. Correct live records the fault has already left wrong, checked against reality and not the screen. Then fill in old cases from source documents, hold back what can't be verified, and switch after a trial against known results. Delete nothing that may be needed as proof. Name any temporary manual rule needed until then. Work around every freeze or contract the user names, and say how.

Before sending, check:

- **Earlier cases.** If the fault is old, past records probably have it too. Raise this unasked, without claiming how large it is.
- **Numbers.** Recompute each one, with one period, group and unit per ratio. When you split a gap into causes, label each item by kind (wrong amount, wrong period, misplaced, missing) and check that the items add up to the whole gap. Matching totals don't prove that every record matches.
- **Plan.** Extra work you propose (links, data loads, new triggers) needs an estimate and comes out of the spare capacity. A fixed date needs a fallback, and a checkpoint early enough to still use it. If your plan bends a rule the user stated, say which one and let them decide.
- **Fallback.** It must obey every rule you called strict. A manual version names who counts what, and when they refuse. It must fit the time and people left at the checkpoint in the worst case, its own testing included. If it doesn't, choose another one.
- **Other people's ideas.** Restate a proposal exactly as it was made before you reject it. Test it, the user's own fix included, against every limit in the material and name the one it hits. State the refusal and the deciding reason plainly. Credit what is right in it, but only the part you will keep, so that praise can't be read as a yes.
- **Text to forward.** It must work alone: the main decision itself and not only its details, the exact limits or figures, the reason, what waiting costs those who wait, and the next step. Give the reason for anything you ask the reader to send. Promise only what is agreed or marked as a proposal.
- **Code.** Cover the whole path the old code handled, from creating the record to the job that uses the result. Put each guard in one function that every way in calls. Where the user's words leave a case open, code the stricter reading and ask. Let the job skip unverified records and list them with the reason. Trace the old code before you say what it loses. Call the check, and let it test one blocked case and a repeat run. Say whether you ran it.
- **Line limit.** Imports, blank lines and the check count towards it, even in a block of its own. If the code runs over, cut convenience methods and comments, never a guard. Don't claim a line count.
- **Length.** You can't count while writing. Plan for 85% of a word limit, tables and drafts included. Decide first what to leave out. Add at most three points nobody asked for, the ones that change a decision, in a sentence or two each.
- **Words.** Say it the way the user's teams would: "saved together", "own records", "what gets handed over". If a term such as aggregate, bounded context or domain event helps, explain it in the same sentence.

## Scoring

**Goal: 10/10.** Score a domain model by awarding **1 point per satisfied row of the Quick Diagnostic** (7 rows) plus up to 3 points for depth: +1 if the Core Domain has a genuinely rich model (not just CRUD), +1 if invariants live inside aggregates rather than in services, +1 if the ubiquitous language is consistent across conversation, code, and tests. Bands: **9-10** = expert-readable names, explicit context boundaries with ACLs, small aggregates, behavior-rich entities, events for cross-aggregate flow, an identified Core Domain; **7-8** = the boundaries and Core Domain are sound, with two or three points missing, e.g. one oversized aggregate or one integration that leaks a foreign model; **4-6** = some domain language but leaky boundaries or anemic objects; **<=3** = technical naming, one model for everything, logic scattered in services. When the user asked for a score, a rating or an audit, report the score and the specific diagnostic rows failing, in plain words. For any other request, skip the score and use the checks in "Working a Case".

## Framework

### 1. Ubiquitous Language

**Core concept:** A shared, rigorous language between developers and domain experts, used consistently in conversation, documentation, and code. When the language changes, the code changes -- and awkward naming in code feeds back into refining the language.

**Why it works:** Ambiguity is the root cause of most modeling failures. When a developer says "order" and an expert means "purchase request," bugs are inevitable; a ubiquitous language forces every name in code to map to a concept the business recognizes and validates.

**Key insights:**
- The language emerges from deep collaboration, not a glossary bolted on after the fact
- If a concept is hard to name, the model is likely wrong -- naming difficulty is a design signal
- Technical jargon (`DataProcessor` vs. `ClaimAdjudicator`) hides domain logic from the experts who could correct it
- Different bounded contexts may use the same word with different meanings -- and that is fine

**Code applications:**

| Context | Pattern | Example |
|---------|---------|---------|
| Class/method naming | Name after domain concepts and verbs | `LoanApplication`, `policy.underwrite()` -- not `RequestHandler`, `process()` |
| Module structure | Organize by domain concept | `shipping/`, `billing/` -- not `controllers/`, `services/` |
| Code review | Reject technical-only names | Flag `Manager`, `Helper`, `Processor`, `Utils` as naming smells |

See: [references/ubiquitous-language.md](references/ubiquitous-language.md) when running modeling sessions or maintaining a glossary -- covers how the language evolves and feeds back into code.

### 2. Bounded Contexts and Context Mapping

**Core concept:** A bounded context is an explicit boundary within which a particular domain model applies. The same word ("Customer") can mean different things in different contexts; context maps define the relationships and translation strategies between them.

**Why it works:** Large systems that try to maintain a single unified model inevitably collapse into inconsistency. Bounded contexts accept that different parts of the business need different models; context maps manage the integration between them.

**Key insights:**
- A bounded context is not a microservice -- it is a linguistic and model boundary that may contain multiple services
- Context boundaries often align with team boundaries (Conway's Law)
- Anti-Corruption Layer is the most important defensive pattern -- never let a foreign model leak into your core domain
- Shared Kernel couples two teams; keep it small and explicitly governed
- Start by mapping what exists (Big Ball of Mud), then define target boundaries

**Code applications:**

| Context | Pattern | Example |
|---------|---------|---------|
| Service integration | Anti-Corruption Layer | Translate external API responses into your domain objects at the boundary |
| Legacy migration | Anti-Corruption Layer | Wrap the legacy system behind an adapter that speaks your domain language |
| API design | Open Host Service + Published Language | Expose a well-documented REST API with a canonical schema |

See: [references/bounded-contexts.md](references/bounded-contexts.md) for the nine mapping patterns and integration strategies.

### 3. Entities, Value Objects, and Aggregates

**Core concept:** Entities have identity that persists across state changes. Value Objects are defined entirely by their attributes and are immutable. Aggregates are clusters of entities and value objects with a single root that enforces consistency boundaries.

**Why it works:** Without these distinctions, everything becomes a mutable, identity-bearing object -- tangled state, inconsistent updates, fragile concurrency. Aggregates draw the line: everything inside is guaranteed consistent; everything outside is eventually consistent.

**Key insights:**
- Entity test: "Am I the same thing even if all my attributes change?" (a person changes name and address -- still the same person)
- Value Object test: "Am I defined only by my attributes?" (any $10 bill is interchangeable with another)
- Most things should be Value Objects, not Entities -- prefer immutability
- Keep aggregates small, but never smaller than the rule they protect: everything that counts towards one hard limit is checked together; reference other aggregates by ID
- Immediate consistency only within an aggregate; let the rest lag only as long as the business accepts, with someone who notices

**Code applications:**

| Context | Pattern | Example |
|---------|---------|---------|
| Identity tracking | Entity with ID | `Order` identified by `orderId`, survives state changes |
| Immutable attributes | Value Object | `Address(street, city, zip)` -- replace, never mutate |
| Consistency boundary | Aggregate Root | `Order` is root; `OrderLine` items exist only through it |
| Concurrency control | Optimistic locking on root | Version field on `Order`; conflict if two edits race |

See: [references/building-blocks.md](references/building-blocks.md) for aggregate design rules and consistency boundaries.

### 4. Domain Events

**Core concept:** A domain event captures something that happened in the domain that experts care about, named in past tense (`OrderPlaced`, `PaymentReceived`) -- a fact that has already occurred.

**Why it works:** Domain events decouple cause from effect. When `OrderPlaced` is published, shipping, billing, and notifications each react independently without the ordering context knowing about them -- less coupling, eventual consistency, a natural audit trail.

**Key insights:**
- Events are immutable facts -- once published, they cannot be changed or retracted
- Domain events are internal to a bounded context; integration events cross boundaries
- Events enable temporal decoupling: the producer does not wait for the consumer
- Event sourcing stores the full event history as the source of truth, deriving current state by replay
- Not every state change deserves an event -- only publish what the domain cares about

**Code applications:**

| Context | Pattern | Example |
|---------|---------|---------|
| State transitions | Raise event on domain action | `order.place()` raises `OrderPlaced` |
| Cross-context integration | Publish integration event | Internal `OrderPlaced` is published as `PurchaseCompleted`; shipping reacts with its own `ShipmentRequested` |
| Eventual consistency | Async event handlers | Inventory handler updates stock asynchronously after `OrderPlaced` |

See: [references/domain-events.md](references/domain-events.md) for event naming, event sourcing, and integration events.

### 5. Repositories and Factories

**Core concept:** Repositories provide the illusion of an in-memory collection of domain objects, hiding persistence. Factories encapsulate complex creation logic so aggregates are always born in a valid state.

**Why it works:** When persistence and assembly details leak into domain code, every storage change ripples through business rules and aggregates can be constructed in half-valid states. Repositories confine SQL/ORM concerns to infrastructure so the domain stays testable in memory; factories make the only path to an aggregate one that enforces its invariants, so an invalid instance is unrepresentable.

**Key insights:**
- The Repository interface belongs in the domain layer; its implementation belongs in infrastructure
- Repository methods speak the ubiquitous language: `findPendingOrders()`, not `getByStatusCode(3)`
- Factories are warranted for complex rules or multi-part assembly; a two-field Value Object just needs a constructor
- The Specification pattern encapsulates query criteria as domain objects: `OverdueInvoiceSpecification`

**Code applications:**

| Context | Pattern | Example |
|---------|---------|---------|
| Data access abstraction | Repository interface | `OrderRepository.findByCustomer(customerId)` in domain; `PostgresOrderRepository` in infrastructure |
| Complex creation | Factory method | `Order.createFromQuote(quote)` validates and assembles from a `Quote` aggregate |
| Query encapsulation | Specification | `spec = OverdueBy(days=30); repo.findMatching(spec)` |

See: [references/repositories-factories.md](references/repositories-factories.md) for Repository, Factory, and Specification patterns.

### 6. Strategic Design and Distillation

**Core concept:** Not all parts of a system are equally important. Strategic design identifies the Core Domain -- where competitive advantage lives -- and distinguishes it from Supporting Subdomains (necessary, not differentiating) and Generic Subdomains (commodity).

**Why it works:** Applying the same rigor everywhere spreads your best talent thin and over-engineers commodity functionality. Identifying the Core Domain concentrates the best developers and deepest modeling where they matter most.

**Key insights:**
- Core Domain: invest your best people and deepest modeling; Supporting: build, but don't over-engineer; Generic (auth, email, payments): buy or use open-source
- Distillation extracts and highlights the Core Domain from surrounding complexity
- A Domain Vision Statement is a one-page description of the Core Domain's value proposition
- Revisit what is "core" as the business evolves -- today's differentiator may become tomorrow's commodity

**Code applications:**

| Context | Pattern | Example |
|---------|---------|---------|
| Build vs. buy | Classify subdomain type | Build custom pricing engine (core); use Stripe for payments (generic) |
| Team allocation | Best developers on Core Domain | Seniors model underwriting rules; juniors integrate the email service |
| Code organization | Separate core from generic | `domain/pricing/` (deep model) vs. `infrastructure/email/` (thin adapter) |

See: [references/strategic-design.md](references/strategic-design.md) when deciding where to invest engineering effort -- subdomain classification and distillation techniques.

## Common Mistakes

| Mistake | Why It Fails | Fix |
|---------|-------------|-----|
| Technical names instead of domain language | Logic hidden behind `DataManager`; experts can't validate the model | Rename to domain terms (`ClaimAdjudicator`); if no domain term exists, the concept may be wrong |
| One model to rule them all | A single `Customer` class for billing, shipping, and marketing becomes bloated and contradictory | Bounded contexts: each gets its own `Customer` with only the attributes it needs |
| Giant aggregates | Concurrency conflicts, slow loads, transactional bottlenecks | Keep aggregates small; reference by ID; eventual consistency between them |
| Anemic domain model | Objects are data bags; rules scatter across services and duplicate | Move behavior into entities and value objects; application services orchestrate only; a rule that spans several objects goes in a domain service |
| No Anti-Corruption Layer | Foreign models leak in; code couples to external schemas | Put a translation layer wherever the foreign model does not fit yours, always in front of the Core Domain |
| Bounded context = microservice | Premature extraction; distributed complexity without benefit | A context is a model boundary, not a deployment unit; start with modules in a monolith |
| Skipping domain experts | Developers invent a model that doesn't match reality; expensive rework | Regular modeling sessions until experts say "yes, that is how it works" |

## Quick Diagnostic

| Question | If No | Action |
|----------|-------|--------|
| Can a domain expert read your class names and understand them? | Technical jargon hides the model | Rename classes, methods, events to ubiquitous language |
| Are bounded context boundaries explicitly defined? | Models bleed; same term means different things | Draw a context map; define boundaries and translations |
| Are aggregates small (one root + minimal cluster)? | Slow loads, concurrency issues | Split aggregates; reference by ID; accept eventual consistency |
| Do domain objects contain behavior, not just data? | Anemic model; logic scattered in services | Move business rules into entities and value objects |
| Are domain events used for cross-aggregate communication? | Tight coupling, synchronous chains | Introduce events; let aggregates react asynchronously |
| Does every external integration have a chosen pattern, with an ACL wherever the foreign model does not fit yours? | Foreign models pollute your domain | Add a translation layer; conform or go separate ways only as a recorded decision |
| Have you identified which subdomain is core? | Best talent spread thin | Classify subdomains; focus deep modeling on the Core Domain |

## Further Reading

*Disclosure by the publisher, Wondel.ai: the Amazon links below are paid links. As an Amazon Associate I earn from qualifying purchases. When you give one to the user, say that it is a paid link.*

For the complete methodology, patterns, and deeper insights:

- [*"Domain-Driven Design: Tackling Complexity in the Heart of Software"*](https://www.amazon.com/Domain-Driven-Design-Tackling-Complexity-Software/dp/0321125215?tag=wondelai00-20) by Eric Evans

## About the Author

**Eric Evans** is a software design consultant and the originator of Domain-Driven Design, developed through work on large-scale systems in finance, insurance, and logistics. His 2003 book *Domain-Driven Design: Tackling Complexity in the Heart of Software* is one of the most influential software architecture books ever written, and he continues to evolve DDD through his consultancy, Domain Language.
