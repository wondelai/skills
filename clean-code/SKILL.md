---
name: clean-code
description: 'Load before you review a pull request, tidy a function, pick better names, or clean up comments, error handling or tests, even when the user supplies the code. Use for "clean up this code" or "make these tests readable". To restructure tested code, see refactoring-patterns.'
license: MIT
metadata:
  author: wondelai
  version: "1.7.1"
---

# Clean Code Framework

A disciplined approach to writing code that communicates intent, minimizes surprises, and welcomes change. Apply these principles when writing new code, reviewing pull requests, refactoring legacy systems, or advising on code quality.

## Core Principle

**Code is read far more often than it is written — optimize for the reader.** The read-to-write ratio is well over 10:1, so every naming choice, function boundary, and formatting decision either adds clarity or adds cost. Clean code reads like well-written prose: names reveal intent, functions tell a story one step at a time, and the Boy Scout Rule applies — always leave the code cleaner than you found it.

## Working a Case

Readable code that does the wrong thing is still wrong, so settle what the code does before how it reads. Work in this order, and give the reason for a change in plain words: the name of a principle is not a reason.

1. **Trace it by hand.** Run the real values from the material through the code, old and new version. Where code, comments, names, tests and people disagree, trust observed records over memory, and the binding rule over the code. Give a clear verdict on each conflict, including what the user believes. If a wrong belief has looked right until now, explain why. Passing tests and full coverage show that the code ran, not that it is right.
2. **Hunt for what a tidy-up hides.** Look for a function that sounds like a question but changes state (`isAvailable()` that also reserves the item), an error that vanishes or turns into a normal-looking value, a shifted boundary, a doubtful unit, state shared between calls. Follow each one to its effect and state it in the reply: what was stored, sent or decided because of it, and what did it leave behind for the next run?
3. **Find who depends on the names.** Stored keys, serialized fields, keyword arguments, and scripts or config that call by name all break on a rename. Keep the outside name and map it to the better inside name. If the mapping needs a library you haven't seen, say so and show the lines that change without it.
4. **Keep behavior, or mark the change.** Order of arithmetic, rounding, defaults, exception scope and constructor arguments are all behavior. When results must stay the same, leave each fault in, note it as a fault in a comment at its own line and report it. A mention in the docstring is not enough. When changes are allowed, fix it and mark the change at the line and in the reply. Add no new dependency.
5. **Choose the shape for the newcomer.** A calculation that runs straight down and fits on one screen reads best as one function with good names and a short comment per step. Extract only what hides real detail or is reused. In a review, keep the author's good structure.
6. **Write down what someone would otherwise undo.** Keep the reason for a limit or a guard, even one that seems never to apply. Note a name fixed from outside and a call that must stay free of side effects. A docstring names every side effect and what happens on failure.
7. **Know what each test is for.** A test that proves the code is correct takes its expected values from the rule, not from current output. A characterization test, written before refactoring to pin existing behavior, does take them from current output; say so, since it doesn't show that the behavior is right. For each category, test exactly on every limit and just inside it, the failure path, a failure that repeats, that one failing item doesn't stop the others, that a failure writes nothing, and the exact values passed on. Each test builds its own data, controls the clock, and shows the inputs that decide its result instead of hiding them in a helper. When you judge an existing test, also ask what could change its result while the code stays the same: the real clock, the time zone, the run order.
8. **Date every fix.** Say now, after which event, or later, and why not sooner. Judge each fault alone: does its fix alter a result that must stay the same for now? If not, and the harm is still growing, make it now as its own small change. If so, name the protection until then. Postpone an optional change that would go live just before a deadline or while nobody is there to monitor it. Say how to find and repair what already went wrong, and whether the records needed for that are complete. Check who reads stored data before changing its form. If the data shows a live problem, say it needs checking today, apart from the code.
9. **Make a message to a non-coder stand alone.** Use everyday words: what happens, who is affected, count × amount per group, the total and the assumption behind it, whether earlier periods or completed actions need review, when it gets fixed. If the material says how long the fault has run, add a rough total for that whole time, marked as an estimate. Give each decision a recommendation and say what happens if the answer is no. That fallback must be safe: never one that knowingly lets the fault reach people, or that the user has ruled out. Reassure only as far as the facts go.

Before sending, check:
- **Length:** plan at about 85% of any limit, tables and drafts included, and choose first what to leave out. Cut optional suggestions before proof or decisions. A limit set for one part covers every sentence under that heading, an urgent warning included. Fit the warning into the allowed sentences and put its details next to the evidence.
- **Density:** one finding per bullet or table cell, in a short sentence. Add no section the user didn't ask for; put timing and extra findings into the parts they did ask for.
- **Proof:** every disputed case or group has its own sum, elapsed time or value against its limit, not just the first one. No total is more exact than its parts. A rounded amount is written the same way everywhere, marked "about", and fits the total shown.
- **Agreement:** tables, code, plan and message say the same. What a table says about a comment or name is what the code shows, every fault you marked has a dated fix, and no part relies on a safeguard that another part removes.
- **Order:** required changes come first, with required tests among them, then suggestions, ready to paste. Checking for callers that use an old name is required, not a suggestion.
- **Reach:** say where else the same mistake may sit, such as other records or callers, and ask for every value still missing before the next step can be done.
- **Honesty:** say in one sentence what you ran and what you didn't. Say how to compare old and new on a copy of the data, side effects included.

## Scoring

**Goal: 10/10.** Score = [Quick Diagnostic](#quick-diagnostic) rows passed (10 rows, 1 point each). Leave out rows the material can't show, such as test run time, and scale: `score = round(passed / rows judged × 10)`. A pasted function or two is too small for the count: give 0-2 points each for names, function design, comments, error and empty results, and flow and formatting, and check the total against the bands. Bands:

- **9-10:** Names reveal intent, functions are small and focused, error handling is consistent, tests are clean and comprehensive
- **7-8:** Mostly clean with minor naming ambiguities or a few long functions; tests may lack edge cases
- **5-6:** Mixed — good patterns alongside unclear names, duplicated logic, or inconsistent error handling
- **3-4:** Long multi-purpose functions, misleading names, poor or missing tests
- **0-2:** Nearly unreadable — magic numbers, cryptic abbreviations, no structure, no tests

When the user asked for a score, a rating or an audit, give the score (for one or two functions, the five numbers and their total) and say in plain words what failed. For any other request, use the score to check your own work.

## The Clean Code Framework

Six disciplines for writing code that communicates clearly and adapts to change:

### 1. Meaningful Names

**Core concept:** Names should reveal intent, avoid disinformation, and make the code read like prose. If a name requires a comment to explain it, the name is wrong.

**Why it works:** Names are the most pervasive form of documentation — a well-chosen name eliminates the need to read the implementation; a poor one forces every reader to reverse-engineer intent.

**Key insights:**
- A name should answer why it exists, what it does, and how it is used
- No encodings, prefixes, or type information (no Hungarian notation); single letters only for tiny-scope loop counters
- Classes are nouns; methods are verbs
- One word per concept: don't mix `fetch`, `retrieve`, and `get`
- Longer scope demands a longer, more descriptive name
- Rename freely inside the code, but first check for names that files, other systems or callers rely on; an IDE won't find those

**Code applications:**

| Context | Pattern | Example |
|---------|---------|---------|
| **Variables** | Intention-revealing | `elapsedTimeInDays` not `d` |
| **Booleans** | Predicate phrasing | `isActive`, `hasPermission`, `canEdit` |
| **Functions** | Verb + noun | `calculateMonthlyRevenue()` not `calc()` |
| **Classes** | Noun naming the responsibility | `InvoiceGenerator` not `InvoiceManager` |

See [references/naming-conventions.md](references/naming-conventions.md) when renaming or reviewing names — per-language conventions, pronounceable/searchable tables, and before/after examples.

### 2. Functions

**Core concept:** Functions should be small, do one thing, and do it well: often 4-10 lines, zero to two arguments (three at most), one level of abstraction. The stop rule below comes before any line count.

**Why it works:** Small single-purpose functions are easy to name, understand, test, and reuse; long functions hide bugs, resist testing, and accumulate responsibilities.

**Key insights:**
- Step-Down Rule: code reads top-down, each function calling the next level of abstraction
- Argument count: zero best, one fine, two acceptable, three+ requires justification
- Flag arguments are a smell — the function does two things; split it
- Command-Query Separation: change state or return a value, never both. Before you split a function that does both, find who relies on the side effect (a saved field another process reads, an email, a log), and carry over annotations such as `@Transactional`
- Stop rule: extract when the new function has a simpler interface than its body. If it only moves lines behind a name as complex as the code, leave it inline. A short, flat loop or a straight run of steps that fits on one screen stays one function; put the rules its name can't carry (thresholds, rates, defaults, the empty result) in the docstring
- No hidden side effects — the name must tell the whole truth

**Code applications:**

| Context | Pattern | Example |
|---------|---------|---------|
| **Long function** | Extract named steps | `validateInput(); transformData(); saveRecord();` |
| **Flag argument** | Split into two functions | `renderForPrint()` / `renderForScreen()` not `render(isPrint)` |
| **Error cases** | Guard clauses at top | Early return for errors, single happy path |
| **Many arguments** | Introduce parameter object | `new DateRange(start, end)` not `report(start, end, format, locale)` |
| **Side effects** | Make effects explicit | `checkPassword()` that starts a session → rename or separate |

See [references/functions-and-methods.md](references/functions-and-methods.md) when splitting a long function — argument-count rules, command-query separation, and step-down worked examples.

### 3. Comments and Formatting

**Core concept:** Let names say what the code does, and let comments say what names can't: the reason, the unit, the known fault, the outside dependency. Never delete a reason along with the noise. Formatting creates the visual structure that makes code scannable.

**Why it works:** Comments rot — code changes but comments often don't, creating documentation worse than none. Clean formatting lets developers scan code like a newspaper: headlines first, details on demand.

**Key insights:**
- Try a better name first; write the comment when it states something the signature cannot: units, invariants, side conditions, the reason for a choice
- This rule and the stop rule in section 2 also settle conflicts with software-design-philosophy, which favors deep modules and interface comments
- Acceptable: legal headers, TODOs, public API docs, genuine "why" explanations, warnings, a short label per step in a function that stays whole
- Commented-out code and journal comments: delete — version control remembers
- Vertical openness between concepts; vertical density within them; declare variables near usage
- Newspaper metaphor: high-level functions at the top of the file, details below

**Code applications:**

| Context | Pattern | Example |
|---------|---------|---------|
| **Explaining "what"** | Replace with better name | `// check if eligible` → `isEligible()` |
| **Explaining "why"** | Keep as comment | `// RFC 9110 requires proxies to send Via` |
| **Commented-out code** | Delete it | Trust version control |
| **Team formatting** | Decide once, automate | Prettier, Black, gofmt |

See [references/comments-formatting.md](references/comments-formatting.md) when deciding whether a comment earns its place — good-vs-bad comment catalog and vertical-formatting rules.

### 4. Error Handling

**Core concept:** Error handling is a separate concern from business logic. Use exceptions rather than return codes, provide context with every exception, and never return or pass null.

**Why it works:** Return codes clutter the happy path with checks; exceptions separate the two cleanly. Returning null forces null checks on every caller, and one missing check crashes far from the source.

**Key insights:**
- Write the try-catch first — it defines a transaction boundary
- Prefer unchecked exceptions — checked ones violate the Open/Closed Principle
- Define exception classes by the caller's needs, not the failure type
- Don't return null (use empty collections, Optional, or throw); don't pass null either
- Special Case / Null Object pattern: return an object with default behavior instead of null
- Where the language's idiom is a returned error (Go `error`, Rust `Result`), follow it: return the error, wrap it with context, never discard it

**Code applications:**

| Context | Pattern | Example |
|---------|---------|---------|
| **Null returns** | Empty collection or Optional | `return Collections.emptyList()` not `return null` |
| **Error codes** | Replace with exceptions | `throw new InsufficientFundsException(balance, amount)` |
| **Third-party APIs** | Wrap with adapter | `PortfolioService` wraps the vendor API, translates its exceptions |
| **Special cases** | Null Object pattern | `GuestUser` with default behavior instead of null checks |
| **Context in errors** | Include operation + state | `"Failed to save invoice #1234 for customer 'Acme'"` |

See [references/error-handling.md](references/error-handling.md) when designing exception or null strategy — Special Case pattern and third-party-API wrapping examples.

### 5. Unit Testing

**Core concept:** Tests are first-class code, kept clean with the same discipline as production code. Dirty tests are worse than no tests — they become a liability that slows every change.

**Why it works:** Clean tests are executable documentation and a safety net for refactoring; dirty tests make every modification a fight through incomprehensible test code.

**Key insights:**
- Three Laws of TDD: write a failing test first; only enough test to fail; only enough code to pass
- One concept per test — one logical assertion, not necessarily one assert
- F.I.R.S.T.: Fast, Independent, Repeatable, Self-validating, Timely
- Build a domain-specific testing language: helpers that read like a DSL
- Refactor test code as readily as production code

**Code applications:**

| Context | Pattern | Example |
|---------|---------|---------|
| **Test structure** | Arrange-Act-Assert | Setup, execute, verify — clearly separated |
| **Test naming** | Scenario + expected behavior | `shouldRejectExpiredToken` not `test1` |
| **Shared setup** | Builder/factory helpers | `aUser().withRole(ADMIN).build()` |
| **Flaky tests** | Remove external dependencies | Mock time, network, file system |

See [references/testing-principles.md](references/testing-principles.md) when writing or cleaning tests — TDD laws, F.I.R.S.T. expanded, and clean-test patterns.

### 6. Code Smells and Heuristics

**Core concept:** Smells are surface indicators of deeper design problems — learn to recognize them quickly and apply targeted refactorings instead of vague "cleanup".

**Why it works:** Smells are heuristics that point toward likely problems without deep analysis, turning code review instinct into specific, repeatable moves.

**Key insights:**
- Function smells: too many arguments, output arguments, flag arguments, dead functions
- General smells: duplication, wrong level of abstraction, feature envy, magic numbers
- Test smells: insufficient coverage, skipped tests, untested boundary conditions and failure paths
- Refactor in small, tested steps — never refactor and add features simultaneously
- Boy Scout Rule: leave the code cleaner than you found it

**Code applications:**

| Context | Pattern | Example |
|---------|---------|---------|
| **Duplication** | Extract shared logic | Common validation → `validateEmail()` helper |
| **Feature envy** | Move method to the data's class | `order.calculateTotal()` not `calculator.total(order)` |
| **Dead code** | Delete it | Remove unused functions, unreachable branches |
| **Magic numbers** | Named constants | `MAX_LOGIN_ATTEMPTS = 5` not bare `5` |
| **Shotgun surgery** | Consolidate related changes | Group scattered logic into a single module |

See [references/code-smells.md](references/code-smells.md) when a smell is hard to name — the full catalog by category, each paired with its targeted refactoring.

## Common Mistakes

| Mistake | Why It Fails | Fix |
|---------|-------------|------|
| **Abbreviating names** | Saves seconds writing, costs hours reading | Full descriptive names; IDEs autocomplete |
| **"Clever" one-liners** | Impressive to write, impossible to debug | Expand into readable named steps |
| **Comments instead of refactoring** | Comments rot; code is the truth | Extract a well-named function instead |
| **Catching generic exceptions** | Swallows bugs along with expected errors | Catch specific exceptions; let the rest propagate |
| **No tests for error paths** | Happy path works, edge cases crash | Test every branch, boundary, and failure mode |
| **God classes** | One 2000-line class does everything | Apply SRP — split by responsibility |
| **Refactoring without tests** | No safety net for regressions | Write characterization tests first |
| **Inconsistent conventions** | Every file feels like a different codebase | Agree on style; enforce with linters and formatters |
| **Returning null everywhere** | Null checks spread like a virus | Optional, empty collections, or Null Object |

## Quick Diagnostic

| Question | If No | Action |
|----------|-------|--------|
| Can you understand each function without reading its body? | Names don't reveal intent | Rename to describe what it does |
| Can every function be read in one go, doing one thing, with no boolean flag argument? | Functions do too many things | Extract sub-operations that hide real detail; split a flag into two functions unless callers are fixed |
| Does every comment say something the code can't, or label a step in a function that stays whole, with no commented-out code? | Noise hides the comments that matter | Delete it, or rename so the comment isn't needed |
| Is error handling separate from business logic, with no null returned to mean "nothing" or "failed"? | Try-catch and null checks clutter the main flow | Extract handlers; exceptions over return codes; empty collections over null |
| Does every class have a single responsibility? | Classes accumulate unrelated duties | Split into focused, well-named classes |
| Is there a test for every public method? | No safety net for changes | Add tests before changing further |
| Are test names descriptive of behavior? | Failures are hard to interpret | Rename to `shouldDoXWhenY` |
| Is duplication below 3 occurrences? | Copy-paste spreading bugs | Extract shared logic (§6) |
| Are magic numbers named constants? | Intent hidden behind raw values | Name the constant (§6) |
| Do all tests run in under 10 seconds? | Slow tests don't get run | Mock external deps; split integration tests |

## Further Reading

*Disclosure by the publisher, Wondel.ai: the Amazon links below are paid links. As an Amazon Associate I earn from qualifying purchases. When you give one to the user, say that it is a paid link.*

Based on Robert C. Martin's seminal guide to software craftsmanship:

- [*"Clean Code: A Handbook of Agile Software Craftsmanship"*](https://www.amazon.com/Clean-Code-Handbook-Software-Craftsmanship/dp/0132350882?tag=wondelai00-20) by Robert C. Martin (1st edition, 2008, the edition this skill follows)
- [*"The Clean Coder: A Code of Conduct for Professional Programmers"*](https://www.amazon.com/Clean-Coder-Conduct-Professional-Programmers/dp/0137081073?tag=wondelai00-20) by Robert C. Martin
- [*"Clean Architecture: A Craftsman's Guide to Software Structure and Design"*](https://www.amazon.com/Clean-Architecture-Craftsmans-Software-Structure/dp/0134494164?tag=wondelai00-20) by Robert C. Martin
- [*"Refactoring: Improving the Design of Existing Code"*](https://www.amazon.com/Refactoring-Improving-Existing-Addison-Wesley-Signature/dp/0134757599?tag=wondelai00-20) by Martin Fowler

## About the Author

**Robert C. Martin ("Uncle Bob")** has been programming since 1970, co-authored the Agile Manifesto, and founded Uncle Bob Consulting and Clean Coders. His books — *Clean Code*, *The Clean Coder*, *Clean Architecture*, and *Clean Agile* — shaped how a generation of developers think about code quality, and his core stance is that the only way to go fast is to go well.
