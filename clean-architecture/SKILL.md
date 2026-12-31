---
name: clean-architecture
description: 'Load before you move business rules out of a view, framework or database, share one rule between several entry points, or review a rewrite that does. Use for "where should this logic go", fat controllers or switching databases. Modeling the business itself: domain-driven-design.'
license: MIT
metadata:
  author: wondelai
  version: "1.6.1"
---

# Clean Architecture Framework

A disciplined approach to structuring software so that business rules remain independent of frameworks, databases, and delivery mechanisms. Apply these principles when designing system architecture, reviewing module boundaries, or advising on dependency management.

## Core Principle

**Source code dependencies must point inward — toward higher-level policies.** Nothing in an inner circle can know anything about an outer circle. This single rule produces systems that are testable and independent of frameworks, UI, database, and any external agency. Business rules are what matter; databases, web frameworks, and delivery mechanisms are details — when details depend on policies, you can defer decisions, swap implementations, and test business logic in isolation.

## Working a Case

Work in this order. Answer the points in the user's own order, in plain words, and add no extra sections.

1. **Settle the right result first.** Work the user's own example by hand from the written rule. Then rebuild the wrong figure step by step, so each fault is visible. Where code, tests, documents and the user disagree, say which one holds and why. A passing test proves nothing if its expected value came from the code.
2. **Trace what the code really needs.** Follow each import to its end, because an indirect chain counts as much as a direct one. Look for hidden inputs too: the clock, settings, the environment, the current user. List only the cuts that free the code in question. Moving files to new folders cuts nothing, and a type-only import does not help where a real value is used.
3. **Put the rule in one plain function.** It takes values and returns values. Dates, rates and anything that differs per case come in as arguments. Write the rounding out. Test the user's example, each limit exactly, and one step past each limit, with amounts worked out by hand.
4. **Put the steps around it in one shared operation:** lock, check it is not already done, apply the rule, save, call outside systems. This part may use the project's own records and libraries directly, as an accepted exception to the inward rule; the function from step 3 never does. Add an interface, adapter or data class only when this request needs it. With a small team or a near deadline, choose the version with the fewest new files.
5. **Show every caller, old and new, and keep it thin.** Each caller checks its own permissions, passes plain values, and turns a clear outcome (done, already done, unfinished) into its own reply. Existing clients keep the fields they read today.
6. **Make outside calls safe to repeat.** Read the clock once, before waiting for a lock. Save an unfinished state, commit, make the call, then mark it done. If the schema can't change, look for an existing status field and check who reads it. Send a stable reference built from the record, and ask whether the provider accepts one. After a timeout the call may have worked, so never retry blindly or announce success. Name who follows up unfinished cases. In a batch, one bad row must not stop the rest: list the failures at the end.
7. **Release in steps that can be traced.** Ship moved code and changed results separately, unless the current results do harm every day. Compare old and new results on real past cases first, with outside calls switched off. Say which existing tests should now fail and correct them in the same step.
8. **Make the plan add up.** Show work against available time for each phase, include work nobody estimated, and leave slack. If the user's order or date fails, show the sum that breaks it. For a step that can't be undone, give the last safe day, the evidence needed by then, and the fallback if it is missing. Check that your own plan can meet each condition by its date.

Before sending, check:

- **Length:** plan the reply at about 85% of the limit, with tables, headings and drafts included. Decide before writing what to leave out. A limit on one part covers all of that part, subject line included.
- **Loose ends:** every person, date, absence, odd remark and constraint is used or answered. If two constraints can't both hold, say so and state which reading you took.
- **Build check:** it covers every part under the restriction, including outer code that could import a banned package itself, and it catches indirect imports. The clock, network calls and environment variables may need no import, so block them with compiler settings or a lint rule. Tell the user to break it once on purpose.
- **Data that ages:** where a part works from a saved copy, say how old it may get and what happens after that, or ask.
- **Past cases:** if the rule was wrong, other results are wrong too, perhaps in both directions. Say how to find them and who decides what to do.
- **Claims:** no comment, summary or message says more than the code does or promises what nobody agreed. Say what was not run, which files you have not seen, and whom a workaround treats wrongly.

## Scoring

**Goal: 10/10.** `score = round(rows passed / 7 × 10)` over the seven Quick Diagnostic rows. Bands: **9-10** (6-7 rows) = Dependency Rule holds, business logic is framework- and DB-independent; **7-8** (5 rows) = core is testable but some details leak inward; **4-6** (3-4 rows) = framework or persistence dictates structure; **<=3** (0-2 rows) = the rule is not applied (no boundaries — business rules live in controllers and ORM models). When the user asked for a score, a rating or an audit, report the score, the failed diagnostic rows, and the specific inversion needed to fix each, in plain words. For any other request, skip the score, and don't add layers just to pass a row.

### 1. Dependency Rule and Concentric Circles

**Core concept:** Organize the architecture as concentric circles — Entities (enterprise business rules) innermost, then Use Cases (application business rules), then Interface Adapters, with Frameworks and Drivers outermost. Source code dependencies always point inward.

**Why it works:** When high-level policies don't depend on low-level details, you can swap the database, web framework, or API style without touching business logic — the system becomes resilient to the most volatile parts of the stack.

**Key insights:**
- Inner circles cannot mention outer circle names — no classes, functions, variables, or data formats from outside
- Data crossing a boundary must be in the form most convenient for the inner circle, never dictated by the outer
- Dependency Inversion (interfaces defined inward, implemented outward) is the mechanism that enforces the rule
- The number of circles is not fixed — four is typical; the rule stays the same
- Frameworks are details, not architecture — they belong in the outermost circle

**Code applications:**

| Context | Pattern | Example |
|---------|---------|---------|
| **Layer direction** | Inner circles define interfaces; outer implement | `UserRepository` interface in Use Cases; `PostgresUserRepository` in Adapters |
| **Data crossing** | DTOs cross boundaries, not ORM entities | Use Case returns `UserResponse` DTO, not an ActiveRecord model |
| **Dependency direction** | Import arrows always point inward | Controller imports Use Case; Use Case never imports Controller |

See [references/dependency-rule.md](references/dependency-rule.md) when an inner-circle import points outward and you need the four-circle code walkthrough, the data-crossing rules, and the four-step dependency-inversion procedure to fix it.

### 2. Entities and Use Cases

**Core concept:** Entities encapsulate enterprise-wide business rules — rules that would exist even without software. Use Cases contain application-specific rules that orchestrate the flow of data to and from Entities.

**Why it works:** Separating what the business does (Entities) from how the application orchestrates it (Use Cases) lets you reuse Entities across applications and change application behavior without altering core business rules.

**Key insights:**
- Entities are not database rows — they are objects or pure functions encapsulating critical business rules
- Use Cases accept Request Models and return Response Models — never framework objects
- Each Use Case is a single application operation (`CreateOrder`, `ApproveExpense`)
- The Interactor pattern: a Use Case class implements an input boundary interface and calls an output boundary interface. Use the full form only when both sides really vary; often a plain function or class with a clear return value is enough
- Changes to a Use Case should never affect an Entity; Entity changes may ripple to Use Cases

**Code applications:**

| Context | Pattern | Example |
|---------|---------|---------|
| **Entity design** | Critical business rules, zero framework dependencies | `Order.calculateTotal()` applies tax rules; knows nothing about HTTP |
| **Request/Response** | Simple data structures cross the boundary | `CreateOrderRequest { items, customerId }` — no ORM models |
| **Single responsibility** | One Use Case per operation | `PlaceOrder`, `CancelOrder`, `RefundOrder` as separate classes |
| **Interactor** | Implements Input Port, calls Output Port | `PlaceOrderInteractor implements PlaceOrderInput` |

See [references/entities-use-cases.md](references/entities-use-cases.md) when designing an Interactor or deciding what belongs in an Entity versus a Use Case — full Enterprise vs. Application Business Rules treatment with request/response model examples.

### 3. Interface Adapters and Frameworks

**Core concept:** Interface Adapters convert data between the form convenient for Use Cases/Entities and the form required by external agencies. Frameworks and Drivers are the outermost layer — glue code to the outside world.

**Why it works:** When the web framework, ORM, or message queue is confined to the outer circles, replacing any of them is a localized change. The database is a detail; the web is a detail; details should be plugins to your business rules, not the skeleton of the application.

**Key insights:**
- Controllers translate HTTP into Use Case input; Presenters translate Use Case output into view models
- Gateways implement repository interfaces defined by Use Cases — the inner circle defines the contract, the outer fulfills it
- Business rules never know whether data lives in SQL, NoSQL, or flat files, or that delivery is HTTP

**Code applications:**

| Context | Pattern | Example |
|---------|---------|---------|
| **Controller** | Delivery mechanism → Use Case input | `OrderController.create(req)` builds `CreateOrderRequest`, calls Interactor |
| **Presenter** | Use Case output → view model | `OrderPresenter.present(response)` formats for JSON/HTML |
| **Gateway** | Repository interface implemented per DB | `SqlOrderRepository implements OrderRepository` |
| **Framework boundary** | Framework calls inward, never the reverse | Express route handler calls Controller; Controller never imports Express |

See [references/adapters-frameworks.md](references/adapters-frameworks.md) when wiring controllers, presenters, or gateways, or arguing that the database/web is a detail — covers plugin architecture and how to confine a framework to the edges.

### 4. Component Principles

**Core concept:** Components are the units of deployment. Three cohesion principles govern what goes inside a component; three coupling principles govern relationships between components.

**Why it works:** Poorly composed components create ripple effects where one change forces redeployment of unrelated code; the principles keep changes localized and releases independent.

**Key insights:**
- REP (Reuse/Release Equivalence): classes in a component must be versionable and releasable as a unit
- CCP (Common Closure): classes that change for the same reason at the same time belong together — SRP for components
- CRP (Common Reuse): don't force users to depend on classes they don't use
- ADP (Acyclic Dependencies): the component graph must have no cycles — break them with DIP or a new component
- SDP (Stable Dependencies): depend in the direction of stability
- SAP (Stable Abstractions): stable components should be abstract; unstable ones concrete

**Code applications:**

| Context | Pattern | Example |
|---------|---------|---------|
| **Component grouping** | Group classes that change together (CCP) | All order-related Use Cases in one component |
| **Breaking cycles** | Apply DIP to invert a dependency edge | Extract an interface into a new component to break the cycle |
| **Stability metrics** | Instability I = Ce / (Ca + Ce) | Many incoming, no outgoing deps → I near 0 (stable) |

See [references/component-principles.md](references/component-principles.md) when grouping classes into deployable components or breaking a dependency cycle — each of REP, CCP, CRP, ADP, SDP, SAP worked through with the instability metric.

### 5. SOLID Principles

**Core concept:** Five class-and-module-level principles — Single Responsibility, Open-Closed, Liskov Substitution, Interface Segregation, Dependency Inversion — the mid-level building blocks that make the Dependency Rule possible.

**Why it works:** Each principle addresses a specific way dependencies go wrong, preventing the rigidity, fragility, and immobility that turn codebases into legacy nightmares.

**Key insights:**
- SRP: a module has one reason to change — it serves one actor (not "does one thing")
- OCP: extend behavior by adding new code, not modifying existing code — strategy and plugin patterns
- LSP: subtypes must be usable through the base interface without the client knowing — violated by unexpected exceptions or ignored methods
- ISP: clients should not depend on methods they don't use — fat interfaces create needless coupling
- DIP: high-level modules and low-level modules both depend on abstractions defined by the high-level module

**Code applications:**

| Context | Pattern | Example |
|---------|---------|---------|
| **SRP violation** | Class serves multiple actors | `Employee` handles pay (CFO), reporting (COO), persistence (CTO) |
| **OCP via strategy** | New behavior through new classes | Add `ExpressShipping` implementing `ShippingStrategy`; `Order` untouched |
| **LSP violation** | Subtype changes expected behavior | `Square extends Rectangle` breaks the `setWidth()`/`setHeight()` contract |
| **ISP application** | Split fat interfaces into role interfaces | `Printer`, `Scanner`, `Fax` instead of one `MultiFunctionDevice` |
| **DIP wiring** | High-level defines interface; low-level implements | `OrderService` depends on `PaymentGateway`, not `StripeClient` |

See [references/solid-principles.md](references/solid-principles.md) when applying SRP/OCP/LSP/ISP/DIP to a specific class or diagnosing a violation — each principle worked through with code examples and the smell it prevents.

### 6. Boundaries and Boundary Anatomy

**Core concept:** A boundary is a line between things that matter and things that are details, implemented through polymorphism: dependencies cross pointing inward while control flow may cross either way.

**Why it works:** Every boundary buys the option to defer a decision or swap an implementation; strategic boundary placement determines whether a system is a joy or a pain to maintain over years.

**Key insights:**
- Full boundaries use reciprocal interfaces on both sides; partial boundaries use a simpler strategy or facade
- Humble Object pattern: split boundary code into a hard-to-test part (close to the boundary) and an easy-to-test part (the logic)
- Services are not automatically architectural boundaries — a microservice with a fat shared data model is a monolith with network calls
- Tests are the most isolated component: they depend inward, nothing depends on them
- Premature boundaries are expensive, but so are missing ones — draw them at points of likely volatility

**Code applications:**

| Context | Pattern | Example |
|---------|---------|---------|
| **Full vs. partial boundary** | Reciprocal ports, or a lone strategy | Use Case defines `PlaceOrderInput`/`PlaceOrderOutput`; simpler cases take a `ShippingStrategy` |
| **Humble Object** | Separate testable logic from infrastructure | `PresenterLogic` (testable) produces `ViewModel`; `View` (humble) renders it |
| **Main as plugin** | Composition root assembles the system | `main()` wires all concrete implementations and starts the app |

See [references/boundaries.md](references/boundaries.md) when deciding where to draw a boundary, choosing full vs. partial, or applying the Humble Object pattern — also covers services as boundaries, test boundaries, and Main as the ultimate plugin.

## Common Mistakes

| Mistake | Why It Fails | Fix |
|---------|-------------|-----|
| **ORM leaking into business logic** | Entities couple to the schema; DB changes rewrite business rules | Separate domain entities from persistence models; map at the adapter layer |
| **Business rules in controllers** | Untestable without HTTP; duplicated across endpoints | Move logic into Use Case Interactors; controllers only translate and delegate |
| **Framework-first architecture** | Framework dictates structure; swapping means a rewrite | Treat the framework as a plugin; structure code by business capability |
| **Circular component dependencies** | Changes ripple unpredictably; no independent releases | Apply DIP or extract a shared abstraction component |
| **One giant Use Case per feature** | Bloated thousand-line orchestrators | Split into focused single-operation Use Cases |
| **Too many or too few boundaries** | Too few and rules get tied to details; too many and a small change touches six files | Always separate the business rules; add other boundaries only where change is likely or a second caller exists |
| **Microservices as automatic good architecture** | A distributed monolith is worse than a clean monolith | Apply the Dependency Rule within and across services; services are deployment boundaries, not architectural ones |

## Quick Diagnostic

| Question | If No | Action |
|----------|-------|--------|
| Can you test business rules without DB, web server, or framework? | Rules coupled to infrastructure | Extract entities and use cases behind interfaces; mock outer layers |
| Do all source dependencies point inward? | Dependency Rule violated | Introduce boundary interfaces; invert the offending dependency |
| Can you swap the database without touching business logic? | Persistence leaking inward | Repository pattern; isolate persistence in adapters |
| Are Use Cases independent of delivery mechanism? | Use Cases know HTTP/CLI/queues | Use plain DTOs in Use Case signatures |
| Is the framework confined to the outermost circle? | Framework is your architecture | Wrap framework calls behind interfaces; push to the edges |
| Is the component graph cycle-free? | Circular dependencies exist | Apply ADP: DIP or new components to break every cycle |
| Does Main (composition root) wire all dependencies? | Concrete classes instantiated in inner circles | Move construction to Main; use DI or factories |

## Further Reading

*Disclosure by the publisher, Wondel.ai: the Amazon links below are paid links. As an Amazon Associate I earn from qualifying purchases. When you give one to the user, say that it is a paid link.*

Based on Robert C. Martin's definitive guide to software architecture:

- [*"Clean Architecture: A Craftsman's Guide to Software Structure and Design"*](https://www.amazon.com/Clean-Architecture-Craftsmans-Software-Structure/dp/0134494164?tag=wondelai00-20) by Robert C. Martin

## About the Author

**Robert C. Martin ("Uncle Bob")** is a software engineer programming since 1970, a founding signatory of the Agile Manifesto, and the author of *Clean Code*, *The Clean Coder*, *Clean Architecture*, and *Clean Agile*. His SOLID principles are foundational vocabulary in object-oriented design, and his work argues that architecture is about managing dependencies and keeping business rules independent of infrastructure details.
