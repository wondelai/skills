---
name: team-topologies
description: 'Load before you split engineering teams, decide who owns a service, set up a platform team or review a reorg, even when the user supplies all the facts. Use for "every feature waits on another team" or "a team owns too much". To split a domain model in code: domain-driven-design.'
license: MIT
metadata:
  author: wondelai
  version: "1.4.1"
---

# Team Topologies

A team-first approach to organization design from Matthew Skelton and Manuel Pais's *Team Topologies*: four fundamental team types, three interaction modes, and deliberate attention to Conway's law and team cognitive load. Use it to structure engineering organizations for fast flow of change — and to keep evolving them as the system, technology, and market shift.

## Core Principle

**The team is the unit of delivery, and organizations ship their communication structure.** Conway's law guarantees that system architecture mirrors how teams actually communicate, so team boundaries and interactions must be designed as deliberately as the software itself. Size each team's responsibilities to its cognitive load, align most teams to streams of business change, declare how teams interact, and treat the resulting topology as a living architecture decision that optimizes for fast flow.

## Working a Case

Do this before writing. The reply gives the results in plain words. Explain any term of the book you use. The steps and checks should change a name, a date or a clause. They are not extra sections.

**Length first.** If the user set a word limit, take 85% of it and divide by 13. That is how many lines the whole reply may have, with drafts and side notes included. A line is one sentence, one table row or one checklist item, and a bullet with two sentences is two lines. A limit of 600 words gives about 39. Before writing, list the lines you plan, part by part, and number them. If the last number is over the budget, delete lines until it fits. Do not merge them, because a merged sentence keeps the words. Then write only what is on the list.

- **Keep, in this order:** what the user asked for, the correction of a wrong belief, the protection against the worst loss, one fallback for the date that matters most, and who still has to say yes.
- **Delete first:** a second reason for a settled point, a fact another part already gives, a fallback for a small step, a finding that changes no decision, and table columns the reader does not need. If a step or check below calls for a new line, another line comes out.

1. **Count for the day the plan starts.** Take out leavers, work promised elsewhere and the requests that will keep arriving. Use that day for every headcount. The people described in the text must add up to the numbers in the table. Every name, absence, date and odd remark in the request changes the plan or gets one line. Check start dates for public holidays.
2. **Find where the time goes.** Separate work from waiting, team by team. Rank problems by the waiting other teams feel, not by the hours the serving team spends. Order the fixes by waiting removed per hour of work, so that a quick strong fix comes before a slow one. Where someone favours a fix, work out the most it could gain if it worked perfectly, and put that number next to the total.
3. **Draw the fewest teams that can finish their own work.** Do not add a platform or enabling team because the model has a place for one. Each team needs every skill its work calls for. Where one person holds a skill, name the cover. If a specialist team gets more people than its share of past work suggests, give the reason in one line. If one team will serve several others, say what keeps a new queue from forming there. When you reject a proposed structure, test every team in it against hours, skills and night cover, not only the first one that fails.
4. **Give everything one owner.** Include the shared systems left over from the old teams and the out-of-hours calls. Decide these now, with a date and a training period. "To be settled later" leaves the complaint standing. A shared system goes to a team that already has the skill to run it. If no team has it, say who learns it, from whom and by when. In an ownership table, show the load of each item, and each team's total beside its free hours. New safeguards are built by the team that will own the thing, not by the team giving it up.
5. **Aim new people at every scarce skill,** not only at the longest queue. Do not give an expert more learners than they can teach beside their own work. New people count as cover only once they are trained, so say who covers until then.
6. **Order the moves by what can be lost.** Knowledge held by someone who is leaving moves first, while they are present. Handovers cost both teams hours, so check the load of each period as well as the end state. If nobody has counted those hours, say so and ask whether the receiving teams can carry them from the first day. If the busiest period meets an absence, change the calendar. A warning alone is not enough. The work planned in each period must fit the hours of that period, and the hours up to each promised date must cover the work it needs. Recount each weekday and each "working days left" against a calendar.
7. **Leave no day without an owner.** From today to the end state, one named team decides and one answers calls. Where you can, make it the same team from the same day. If another team goes on doing routine work for a while, it does so for the owner and decides nothing. Alerts, access and written recovery steps reach the team on call before its first shift, not a day later. Those steps check that a change is the likely cause before undoing it. If the dates have to differ, state them once and repeat them unchanged in the table and every message.
8. **End a temporary arrangement with a test as well as a date:** proof that one side's failure no longer stops the other. Say what applies if the date is missed or if another team's promised help comes late. An urgent route keeps the same check and runs only while someone who can repair the result is at work. Do not invent exceptions to a stop or deadline the user calls fixed. Say what must be finished before it and the last day to hand work in. If it is unclear whether a fault may still be undone during the stop, ask in the note to the user.

Check before sending:

- **Reader:** decide who will read each part. A proposal opens with its recommendation. If the reply will be passed on as it stands, every line must suit that person: no advice to the user, no remark about the reader, and wrong figures corrected without saying whose they were. Put open points in neutral words, such as "to agree before the start". Otherwise keep notes to the user in one block of at most three lines, outside the texts they will send.
- **Slack:** give the slack of each tight item, not of the whole chain, and name every team with few hours to spare. The nearest absence or fixed date sets the limit. Say what the teams do when the slack is gone, and test that fallback against the same rules as the plan: absences, limits on parallel moves, and the moves that come after it. If one more departure would break a fixed commitment, name the other work that gives way. Do not offer to cut the commitment. Keep spare days before a deadline.
- **Consent:** no text says that someone agreed, or followed the rules, unless the request shows it. Name the people to speak to first, in the form the reader check allows: anyone who gets more work or has not said yes. Sign only with a name given in the request, never with one taken from an account or email address. Otherwise write "[Your name]".
- **Claims:** test each "only", "all", "most" and "quietest" against the user's own figures. Call a forecast or estimate by that name in the messages too. Give a computed total exactly, at least once. If a timeline has a gap nobody has explained, put the question in the plan with an owner and a date, not in a closing remark.
- **Promises:** a target or takeover date has a reason in the figures, given in half a line. If not, call it a proposal to test with the team that must keep it. A text for other teams gives planned dates and calls them planned. Apart from the sender's name it has no blank left to fill: tell the user what is still missing.
- **Agreements:** a working agreement between teams names a reply time, who settles a dispute, who is called and what ends it. Write these as plain terms. If nobody has confirmed one, say so in the note to the user, not in the agreement. A text that tells teams what they can expect also covers the requests that are not being improved.
- **Changes to a draft:** if you drop or reverse a point the user or a colleague wrote, give the reason in one line.
- **Readiness:** the conditions for taking over fit the particular service, a team of that size can meet them, at least two people can run it without help, and both leads sign off. Walk each rule you set through every team, including one that lacks the role the rule relies on.
- **Measures:** give exactly as many as were asked for, with one figure each. Each has a value today and a target that can be reached in the days the new way will have been open, and counts the people who still wait as well as those who use the new way. The period measured starts after the new way is open. Try new tools first with teams that showed interest, and open them weeks before any review.
- **Messages:** a post to a wide channel has at most eight sentences: who owns what from when, what to do now, what happened and what stops. The rest stays in the plan. A message to the teams affected gives each its own dates. Tell a team that takes on more the full load, out-of-hours calls included, why the work belongs there, and what it gains or can now decide. If the reader must pass on bad news, write the sentence they can use. After a failure, state the trigger and the cost honestly. Put the cause in the setup that allowed it, not in a team, and let a sender who is responsible for that setup say so.

## Scoring

**Goal: 10/10.** Run org and team designs through the 8-row [Quick Diagnostic](#quick-diagnostic): `score = round(rows passed / 8 × 10)`; a row the input leaves open counts as not passed, and a row that does not apply (no enabling team, for example) is left out (divide by the rows that do). Report the score, the failed rows, and the change that would pass each one. The bands describe the typical picture:

- **9-10:** Stream-aligned teams own end-to-end slices sized to cognitive load; platform, enabling, and complicated-subsystem teams exist only to reduce that load; interaction modes are explicit and evolve deliberately
- **7-8:** Mostly stream-aligned with a real platform, but some shared ownership, undeclared interaction modes, or one overloaded team
- **5-6:** Team types named but boundaries cut by technology layer; collaboration unbounded; platform adoption mandated
- **3-4:** Component teams everywhere; ticket-driven shared services; every change crosses several teams
- **0-2:** Org ignores Conway's law: project-based staffing churn, "everyone talks to everyone", no notion of cognitive load

When the user asked for a score, a rating or an audit, give the score and say in plain words what failed. For any other request, use the score to check your own work.

## Framework

### 1. Conway's Law and the Inverse Conway Maneuver

**Core concept:** "Any organization that designs a system will produce a design whose structure is a copy of the organization's communication structure" (Mel Conway). Org communication and system architecture are homomorphic — they mirror each other by force, not by metaphor. The inverse Conway maneuver exploits this: decide the architecture you want, then shape teams and their communication paths so that architecture becomes the natural outcome.

**Why it works:** Teams can only build interfaces they can coordinate, so the space of designs an org can discover is constrained by its communication paths. Reshaping the org reshapes the system; fighting Conway's law instead produces permanent friction and architecture erosion.

**Key insights:**
- Interfaces emerge where teams communicate; seams emerge where they don't — the system records your org's conversations
- The *actual* communication structure (chat, code review, meeting invites) drives architecture, not the org chart
- "Everyone talks to everyone" produces tangled systems: unconstrained communication means unconstrained coupling
- A well-designed org needs *less* inter-team communication, not more — broad cross-team chatter signals wrong boundaries, not healthy collaboration
- Anyone who shapes teams, reporting lines, or hiring is making architecture decisions — architects must co-design the org, and reorgs need architectural review
- When the target architecture and the team structure conflict, the team structure wins

**Applications:**

| Context | Application | Example |
|---------|-------------|---------|
| Target architecture | Shape teams first; expect the architecture to follow | Want decoupled services → small decoupled teams with independent deploys |
| Reorg proposal | Review it as an architecture change | Tech lead/architect signs off on a team merge, not only HR |
| Tangled system | Map actual communication, not the org chart | Chat and review graph reveals hidden coupling between "independent" teams |

### 2. The Four Fundamental Team Types

**Core concept:** Reduce every team to one of four types. Stream-aligned teams own a flow of business change end to end — the primary type, and most teams. Enabling teams grow capabilities in stream-aligned teams and then move on. Complicated-subsystem teams encapsulate deep specialist knowledge (an ML model, a codec, a pricing engine). Platform teams provide a compelling internal product that reduces stream-aligned teams' cognitive load.

**Why it works:** Ambiguous charters ("the API team", "the DevOps team") accumulate work that belongs nowhere and interact unpredictably. Four well-defined types make gaps and overlaps visible, give every team a clear purpose relative to the flow of change, and make the rest of the org's expectations legible.

**Key insights:**
- Stream-aligned is the default; the other three types are justified only by the load they remove from streams
- An enabling team that never disengages has become a dependency — measure it by capabilities transferred, not tickets closed
- Complicated-subsystem teams are justified by genuine specialism, never by managerial convenience — as a rule of thumb, most organizations need few or none, and stream-aligned teams should outnumber all other types by roughly 6:1 to 9:1. With only a handful of teams, a separate platform team often leaves the streams too thin
- A platform exists to remove load from streams: if adopting it is harder than self-hosting, it is a liability, not a platform
- Anti-patterns: shared-services teams become ticket-queue bottlenecks; a "DevOps team" between dev and ops adds a third silo; component teams everywhere mean every feature crosses many teams

**Applications:**

| Context | Application | Example |
|---------|-------------|---------|
| Ambiguous team charter | Settle whom it serves, what it owns and what it does not | "Core services team" → platform with internal customers and SLAs, or its work moves into the streams |
| Deep specialist capability | Complicated-subsystem behind a simple interface | Recommendation-engine team exposes a scoring API to streams |
| New practice rollout | Enabling team, time-boxed | Test-automation specialists coach each stream for 8 weeks, then exit |

See [references/team-types.md](references/team-types.md) when classifying or converting a team — responsibilities, staffing and failure modes per type, conversion steps for component, ops, QA and architecture teams, and a decision guide.

### 3. The Three Interaction Modes

**Core concept:** Teams interact in exactly three modes: collaboration (two teams work closely together for discovery), X-as-a-Service (one team consumes something another provides over a clear interface), and facilitating (one team helps another learn or improve). For every pair of interacting teams, choose one mode and declare it explicitly.

**Why it works:** Most organizational pain is an undefined interaction: a team expecting a service gets dragged into joint design; a team expecting coaching gets a ticket queue. Declared modes set mutual expectations, bound coordination cost, and turn interpersonal friction into a usable design signal.

**Key insights:**
- Collaboration is for discovery and is expensive — it blurs boundaries and raises both teams' cognitive load; time-box it, and limit each team to one collaboration at a time
- X-as-a-Service trades discovery speed for predictability — right for established interfaces, wrong while the boundary is still unknown
- Modes should evolve deliberately: collaborate to discover an interface, then shift to X-as-a-Service as it stabilizes
- Persistent friction is organizational sensing data: awkward collaboration suggests a wrong boundary; a clunky service suggests the platform needs product work
- A temporary, declared switch back to collaboration is the standard way to adopt a major new platform capability

**Applications:**

| Context | Application | Example |
|---------|-------------|---------|
| New platform capability | Collaborate first, then X-as-a-Service | Stream and platform pair on a logging API for 6 weeks, then consume it |
| Two teams in endless meetings | Declare the intended mode | Agree it is a service relationship → cut standing syncs, publish the API |
| Capability gap in a stream | Facilitating engagement | Enabling team pairs on observability practices, exits within a quarter |

See [references/interaction-modes.md](references/interaction-modes.md) when two teams need to agree how they work together — an interaction contract template, time-boxing rules, and triggers for switching modes.

### 4. Team Cognitive Load and Team-Sized Software

**Core concept:** Match responsibilities to the team's cognitive capacity. Three load types apply to teams: intrinsic (the skills and technology the work inherently demands), extraneous (delivery mechanics: tooling, environments, process), and germane (the value-adding domain thinking). Minimize extraneous load, account for intrinsic load, and protect capacity for germane load — and size software to the team, never the reverse.

**Why it works:** When load exceeds capacity, teams thrash: context-switching, shallow ownership, defensive planning, rising lead times, on-call dread. Limiting domains per team keeps ownership deep enough for mastery, and long-lived teams amortize the months it takes a group to gel.

**Key insights:**
- Measure domains, not headcount: one complicated domain per team, never two; a team can hold two or three simple domains; a complex domain gets a team to itself, with not even a simple one beside it; never split one complicated domain across teams
- Bigger teams are not the fix for overload — fewer domains are; if the software exceeds team size, split the software
- A team API makes the team consumable: code, docs, on-call, chat channels, and working agreements that let others interact without meetings
- Long-lived teams beat project staffing — disbanding a gelled team discards months of trust, then pays the gelling cost again
- Respect Dunbar-sized groupings: ~5-9 people per team, then natural limits near 15, 50, and 150 for groupings of teams
- Extraneous load is the cheapest to remove: paved roads, templates, and platform services buy back germane capacity without a reorg

**Applications:**

| Context | Application | Example |
|---------|-------------|---------|
| Team reports thrash | Count and classify its domains | 1 complicated + 3 simple domains → shed at least one simple domain, ideally two |
| Slow cross-team onboarding | Publish team APIs | Each team lists owners, docs, on-call, channels, request path |
| Project ends | Keep the team, move the work | Re-point the gelled team at the next stream; never disband by default |

See [references/cognitive-load.md](references/cognitive-load.md) when a team seems overloaded or domains need allocating — a 10-question survey, allocation rules with a worked example, and the team API template.

### 5. Fracture Planes: Splitting Software for Team Ownership

**Core concept:** Split software along natural seams — fracture planes — so each piece can be fully owned by one team. Business domain (a DDD bounded context) is the default plane; the others are regulatory compliance, change cadence, team location/timezone, risk, performance isolation, technology, and user personas.

**Why it works:** Software larger than one team's cognitive load forces shared ownership, and arbitrary or layer-based splits recreate cross-team coupling. Splitting along seams that change together keeps most changes inside one team — and when service boundaries match team boundaries, Conway's law works for you instead of against you.

**Key insights:**
- Default to business-domain splits; reach for another plane only with a concrete forcing reason (PCI scope, 10x performance hot spot, clashing change cadences)
- Technology is usually the worst plane — frontend/backend/DBA splits guarantee every feature needs three teams
- Litmus test for any proposed split: could this piece be offered as an independent service or SaaS? If not, the boundary leaks
- "Monolith" is more than code: monolithic databases, coupled release trains, and mandatory org-wide standardization all fight team independence
- Code owned by three teams is owned by no one — give every artifact one owner, extract it to a platform, or run it as inner source with a steward
- Different parts of one system can split along different planes; one plane need not rule the whole system

**Applications:**

| Context | Application | Example |
|---------|-------------|---------|
| Monolith decomposition | Map bounded contexts first | Orders, payments, catalog → three team-owned services |
| Compliance burden everywhere | Split by regulatory scope | PCI flows isolated in one audited service and team |
| Mixed change rates | Split by cadence | Weekly-changing pricing separated from yearly-changing ledger |

See [references/fracture-planes.md](references/fracture-planes.md) when deciding where to split a system — the plane catalog, a monolith-to-ownership mapping exercise, shared-code options, and how to sequence the reorg.

### 6. Platform as a Product and Sensing/Evolving

**Core concept:** Run the platform as an internal product whose customers are the stream-aligned teams, starting from the Thinnest Viable Platform — the smallest thing that accelerates streams, which can be a wiki page curating vetted services. Then treat the whole topology as dynamic: use friction, wait times, and on-call signals to sense when team boundaries and interaction modes must change.

**Why it works:** Mandated platforms with captive users decay into bureaucracy because failure has no feedback channel; optional adoption forces the platform to stay compelling, and product discipline keeps it solving real needs. Orgs that treat topology as a one-time reorg drift back into Conway misalignment as products and markets shift.

**Key insights:**
- A platform is judged by cognitive load removed, not features shipped — bigger platform is not better platform
- Thinnest Viable Platform discipline: start with curation and docs ("use these services, this way"); build software only where curation stops being enough
- Internal developers are customers: do user research, publish a roadmap and SLAs, track adoption and developer experience like product metrics
- If streams can leave, the platform must compete on value — mandates hide platform failure until it is catastrophic
- Shadow platforms, growing wait times, recurring cross-team friction, and on-call pain are sensing signals that the topology needs to evolve
- No topology is final — revisit team boundaries and interaction modes every few quarters, on signals rather than ceremony

**Applications:**

| Context | Application | Example |
|---------|-------------|---------|
| Forming a platform team | Adopt product practices | Roadmap, internal user research, office hours, versioned APIs with SLAs |
| Platform sprawl | Re-anchor on the TVP | Cut to the six services streams actually use; curate the rest |
| Org feels "off" again | Run a sensing review | Friction log and wait-time data drive one deliberate boundary change |

See [references/case-studies.md](references/case-studies.md) when you want a full redesign to follow — a dependency-bound scale-up, an ops team turned into a platform, and a monolith split.

## Common Mistakes

| Mistake | Why It Fails | Fix |
|---------|-------------|-----|
| Creating a "DevOps team" between dev and ops | Adds a third silo and another handoff queue | Platform team for self-service tooling, or enabling team to grow capability |
| Permanent enabling teams | Capability never transfers; streams stay dependent | Time-box engagements with explicit exit criteria |
| Splitting teams by technology layer | Every feature crosses several teams; handoffs dominate lead time | Split along business-domain fracture planes; stream-aligned ownership |
| Shared-services team as a ticket queue | Serializes every stream's work through one bottleneck | Convert to platform-as-product (self-service) or enabling team |
| Sizing teams by headcount, not cognitive load | Large teams still thrash when domains are too many or too complex | Count and classify domains; max one complicated domain per team |
| Leaving interaction modes implicit | Mismatched expectations; coordination meetings metastasize | Declare a mode per team pair; review and evolve it deliberately |

## Quick Diagnostic

| Question | If No | Action |
|----------|-------|--------|
| Can each stream-aligned team deliver its typical change without handoffs? | Flow is blocked by queues between teams | Realign teams to end-to-end slices of business change |
| Is every team identifiable as one of the four types? | Ambiguous charters accumulate orphaned work | Classify each team; convert or dissolve the misfits |
| Is the interaction mode declared for each pair of dependent teams? | Friction from mismatched expectations | Declare collaboration, X-as-a-Service, or facilitating per pair |
| Is each team's domain count within cognitive-load heuristics? | Thrash, shallow ownership, slow delivery | Reassign domains; max one complicated domain per team |
| Do service and repo boundaries match team boundaries? | Conway misalignment; shared ownership creeps in | Re-split along fracture planes; one owner per artifact |
| Is platform adoption optional and measured by load removed? | Mandate is masking a failing platform | Run the platform as a product; track voluntary adoption and DevEx |
| Are enabling engagements time-boxed with exit criteria? | Permanent dependency replaces learning | Set end dates and capability-transfer goals up front |
| Is there a recurring mechanism to sense and evolve the topology? | Design rots as system and market shift | Quarterly review of friction, wait times, and on-call signals |

## Further Reading

*Disclosure by the publisher, Wondel.ai: the Amazon links below are paid links. As an Amazon Associate I earn from qualifying purchases. When you give one to the user, say that it is a paid link.*

- [*"Team Topologies: Organizing Business and Technology Teams for Fast Flow"*](https://www.amazon.com/Team-Topologies-Organizing-Business-Technology/dp/1942788819?tag=wondelai00-20) by Matthew Skelton & Manuel Pais (a second edition, 2025, ISBN 9781966280002, speaks of a "platform grouping": a platform is usually several teams, not one)
- [*"Accelerate: The Science of Lean Software and DevOps"*](https://www.amazon.com/Accelerate-Software-Performing-Technology-Organizations/dp/1942788339?tag=wondelai00-20) by Nicole Forsgren, Jez Humble & Gene Kim
- [*"The Mythical Man-Month: Essays on Software Engineering"*](https://www.amazon.com/Mythical-Man-Month-Software-Engineering-Anniversary/dp/0201835959?tag=wondelai00-20) by Frederick P. Brooks Jr.

## About the Authors

**Matthew Skelton** is the founder of Conflux, a consultancy for fast flow in software organizations, and co-author of *Team Topologies*. **Manuel Pais** is an independent IT organizational consultant and trainer specializing in team interactions and delivery practices. Both focus on team-first organization design that optimizes for fast, sustainable flow of change.
