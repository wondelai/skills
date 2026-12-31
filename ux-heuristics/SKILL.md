---
name: ux-heuristics
description: 'Load before you audit an interface for usability, rank its problems, fix confusing navigation or forms, or check if a flow tricks people, even when the user supplies all the facts. Use for "is this easy to use?" or "users get lost". One confusing control: design-everyday-things.'
license: MIT
metadata:
  author: wondelai
  version: "1.8.1"
---

# UX Heuristics Framework

Practical usability principles for evaluating and improving user interfaces. Users don't read, they scan; they don't make optimal choices, they satisfice; they don't figure out how things work, they muddle through.

## Core Principle

**"Don't Make Me Think"** — every page should be self-evident. If something requires thinking, it's a usability problem. Users have limited patience and cognitive bandwidth, so design for the scanning, satisficing, and muddling-through behavior described above.

## Working a Case

Work in this order. Describe a problem by what happens to the person using the screen; the name of a heuristic alone explains nothing. Severity numbers and scores belong in an audit. These steps sharpen the parts the user asked for. What a step adds goes in as one sentence inside such a part, and only if it changes what the user does.

1. **Set the length first.** Plan the reply at about 85% of any limit, with headings, tables, screen copy and drafts included. Size the copy and drafts first, because they must be complete. As a rough guide, a table row takes 15 words and a full screen 60. The analysis gets what is left: one line per reason, and a table or a list for a point, never both. Decide what to leave out before writing: repeats, background and second options, never a requested part.
2. **List what must be dealt with:** every question, person, date, fixed rule, objection and odd remark in the material. Each one changes something in the reply or gets a short answer.
3. **Count success as the right outcome, not a finished flow.** Separate people who got it right at once, got there by detour or guess, finished with the wrong result, and gave up. Those who are wrong but sure give good ratings and don't complain, so completion rates, ratings and support contacts all miss them.
4. **Count each person once.** Follow every group to where it ended up and check that the groups add up. Rows for errors or reasons can overlap, so don't sum them. Say what each total includes. Say which kinds of user the data misses, and account for any sizeable group that did something unexpected.
5. **Separate seen from inferred.** Report what a person did or said as fact. Mark what you conclude from it ("appears to") and say how to check it. An error followed by leaving is a link, not yet a cause. A test of one design doesn't show how an untested idea would do, so argue from what people did.
6. **Rank by harm and show why:** how many people meet the problem, how often it goes wrong, what it costs them. A mistake people don't notice normally ranks above one of similar size that they can see, because nobody gets the chance to correct it. Where figures exist, show the sum and keep your order in line with it. If the count you weigh by only stands in for how many people try the task, say so. If two are close, name the fact that would change the order, without working out a threshold. Describe each trap with its exact terms: the amount, the time limit, what happens when it runs out.
7. **Fit the fixes to the limits.** Add up the effort, including the user's own plan, and leave time to test before the deadline. Say what goes first if time runs short. Check the screens, emails and help pages before and after each fix, because fixing one screen can just move the surprise to another. If people are being harmed now, say what to switch off or correct today, and what happens to those already affected, including anyone since the data ends.
8. **Write copy that can be built as it stands:** every label, button, help line, error and end state. Stay within what the user can change. If you aren't sure a text can vary by situation, add one fixed version that is true for everyone.
   - Beside each choice, say what follows from it and what goes wrong if it is the wrong one.
   - An error sits by its field, says what is wrong with this entry and shows how to fix it. Run every real entry you were given through your own rules, since a rule that mends one can break another.
   - A menu has a home for every page and no catch-all group. Leave what people already find where it is, or link to it from there. For a page you remove, say what happens to its address, links and search results.
   - Use blanks only for values the system fills in, such as a name or a date. If a fact is missing, word the line so it is true without it, and list the fact and who confirms it outside the copy. If no true line is possible, keep the present text and say who supplies the new one. Never invent terms.
9. **Plan the proof.** Give each measure its value now and its target, in the same unit and on the same base, with the goal scaled to the period being watched. Round rates normally and put the number of people beside them. Include harm that shows up late, with an early sign of it. Match test users to the real mix, with extra from groups the last test missed. A few people find problems; a launch decision needs more, around 20. Set the pass mark beforehand: how many must get it right, how many may give up, and a stop if even two are wrong but sure. If a poor result could still pass, tighten it. Say what to do if it fails.

Before sending, check:
- Any refund, waiver, dropped safeguard or new promise has its total cost and the person who must approve it, stated outside the text to be sent. A message to customers is true at the moment it arrives, so say what must be done first.
- A part that will be read alone or pasted names every serious problem, its cost to users, the deadline and the decision, explains its own terms, and has no side notes to the user inside it. A part to be spoken has short sentences and few figures.
- Wrong beliefs are corrected plainly with the figure, and the strongest objection has a one-sentence answer. If the objector would do the sum another way, say whether the result still holds.
- The reply is inside the limit. Drafts run longer than they feel, so unless it is clearly short, remove the weakest row, bullet or side note from each long part.

## Scoring

Use this section only when the user asks for a score, a rating or an audit. **Goal: 10/10.** Audit the interface, rate every issue on the severity scale below, then score the interface from its Quick Diagnostic results: start at 10 and subtract per failed diagnostic row, weighted by the worst severity it triggers (catastrophic/major rows cost 2, minor/cosmetic 1), never below 0. Then apply the caps: any severity-4 issue caps the score at 5, and if users cannot finish the main task it is at most 2. Bands: **9-10** = no severity-3+ issues and ≤1 failed diagnostic row; **6-8** = some major issues or several failed rows; **3-5** = a catastrophic issue or many failed rows; **≤2** = core tasks blocked. State the current score, the highest-severity issues, and the specific fixes needed to reach 10/10, in plain words.

## Krug's Usability Principles

Laws 1-3 are Krug's Three Laws of Usability; #4, the Trunk Test, is his navigation orientation check.

### 1. Don't Make Me Think

**Core concept:** Every question mark that pops into a user's head adds cognitive load and distracts from the task.

**Key insights:**
- Clever names lose to clear names every time
- Marketing-speak creates friction; plain language removes it
- Unfamiliar categories force users to stop and interpret
- Ambiguous links and buttons cause hesitation

**Product applications:**

| Context | Application | Example |
|---------|-------------|---------|
| **Navigation labels** | Self-evident names | "Get directions" not "Calculate route to destination" |
| **CTAs** | Action verbs users understand | "Sign in" not "Access your account portal" |
| **Error states** | Tell users what to do next | "Check your email format" not "Validation error" |

**Copy patterns:**
- Action-oriented buttons: verb + noun ("Create account", "Download report")
- Avoid jargon: "Save" not "Persist", "Remove" not "Disassociate"
- If a label needs explanation, simplify the label

**Ethical boundary:** Clarity should serve users — never use plain language as a veneer to hide unfavorable terms.

See: [references/krug-principles.md](references/krug-principles.md) when you need the full Krug method — scanning/satisficing/muddling psychology, the goodwill reservoir, homepage and tagline guidance, and the $0 usability-testing protocol (how many users, the test script).

### 2. It Doesn't Matter How Many Clicks

**Core concept:** The myth says "users leave after 3 clicks." In reality users don't mind clicks if each one is painless, obvious, and confidence-building.

**Key insights:**
- Each click should be painless, obvious, and confidence-building
- Three mindless clicks beat one click that requires deliberation
- Shallow nav with clear labels beats deep nav with vague ones

**Product applications:**

| Context | Application | Example |
|---------|-------------|---------|
| **Checkout flows** | Make each step obvious | Clear step indicators with descriptive labels |
| **Settings** | Clear categories over flat lists | "Account > Security > Change password" (3 confident clicks) |
| **Onboarding** | Small, clear steps | Wizard with one clear action per step |

**Copy patterns:**
- Progress indicators: "Step 2 of 4: Shipping details"
- Confirmations at each step: "Great, your email is verified. Now let's set up your profile."
- Clear link text: "View all running shoes" not "Click here"

**Ethical boundary:** Never use extra steps to bury cancellation flows — every click should move users toward their goal, not away from it.

### 3. Get Rid of Half the Words

**Core concept:** Remove half the words on each page, then half of what's left. Brevity makes useful content prominent and respects the user's time.

**Key insights:**
- Happy-talk ("Welcome to our website!") wastes space
- Instructions nobody reads should be removed
- "Please" and "Kindly" and polite fluff add noise
- Shorter pages mean less scrolling and faster scanning

**Product applications:**

| Context | Application | Example |
|---------|-------------|---------|
| **Landing pages** | Cut welcome copy, lead with value | Remove "Welcome to..." paragraphs |
| **Error messages** | State problem and fix, nothing more | "Password too short (min 8 chars)" |
| **Empty states** | Action-oriented, minimal | "No results. Try a different search." |

**Copy patterns:**
- Before: "Please kindly note that you will need to enter your password in order to proceed to the next step." → After: "Enter your password to continue."
- Before: "We've received your message and will get back to you as soon as possible." → After: "Message sent. We'll reply by email." Add a reply time only if the team has agreed to one.

**Ethical boundary:** Brevity must not omit critical information. Keep prices, terms, data usage, what a choice leads to and what is not included, even when the screen gets longer.

### 4. The Trunk Test

**Core concept:** Drop a user on any random page (like being released from a car trunk at a random spot) — they should instantly answer six orientation questions: What site is this? What page? What are the major sections? What are my options here? Where am I in the hierarchy? Where's search?

Apply it as the navigation check: page titles must match the link the user clicked, a "you are here" indicator (highlighted nav item, bold breadcrumb) must be present, and section headings must orient ("Your Account > Billing" not just "Settings").

**Ethical boundary:** Navigation labels must honestly represent site structure — never use misleading labels to funnel users into marketing pages.

See: [references/krug-principles.md](references/krug-principles.md) when running the Trunk Test or designing navigation — it maps each of the six questions to the page element that answers it, plus breadcrumb and permanent-navigation rules.

## Nielsen's 10 Usability Heuristics

### 1. Visibility of System Status
Keep users informed through timely feedback. Every action needs acknowledgment — progress bars for uploads, confirmations for submissions, skeleton screens for loading. Silent failures destroy trust. Copy pattern: "Saving..." → "Saved".

### 2. Match Between System and Real World
Speak users' language: "Sign in" not "Authenticate", "Search" not "Query." Follow real-world metaphors (trash bin, shopping cart) and natural ordering (street → city → state → zip).

### 3. User Control and Freedom
Provide clear "emergency exits." Undo beats "Are you sure?" dialogs — users click through confirmations without reading. Every flow needs cancel/exit, and back buttons must never break.

### 4. Consistency and Standards
Same words, styles, and behaviors mean the same thing throughout. Internal consistency (your app) plus external consistency (platform conventions: logo top-left, search top-right). One term per concept — "Projects" everywhere, never mixed with "Workspaces."

### 5. Error Prevention
Prevent problems before they occur: constrained inputs (date pickers over text fields), autocomplete, sensible defaults, "unsaved changes" warnings. Slips (accidental wrong action) and mistakes (wrong intention) need different prevention.

### 6. Recognition Rather Than Recall
Minimize memory load — show options, don't require memorization. Breadcrumbs, recent searches, pre-filled fields, dropdowns with decoded values. Working memory holds ~7 items; recognition is far easier than recall.

### 7. Flexibility and Efficiency of Use
Serve both novices and experts: keyboard shortcuts, bulk actions, saved searches, command palettes (Cmd+K). Progressive disclosure keeps it simple for beginners while experts access full power.

### 8. Aesthetic and Minimalist Design
Every element must earn its place — when everything screams for attention, nothing stands out. Show what matters now, hide what doesn't. One primary CTA per page.

### 9. Help Users Recognize, Diagnose, and Recover from Errors
Error messages need three parts: what happened, why, and how to fix it. Plain language ("Connection failed" not "ECONNREFUSED"), specific ("Password must be 8+ characters" not "Invalid"), never blame the user, preserve their input.

### 10. Help and Documentation
Help should be searchable, task-focused ("How to..." not technical reference), and contextual (tooltips, inline hints, guided tours).

See: [references/nielsen-heuristics.md](references/nielsen-heuristics.md) when auditing against a specific heuristic — it expands each of the 10 into tables of good implementations and common violations with fixes.

## Severity Rating Scale

Rate each issue found in an audit:

| Severity | Rating | Description | Priority |
|----------|--------|-------------|----------|
| **0** | Not a problem | Disagreement, not usability issue | Ignore |
| **1** | Cosmetic | Minor annoyance, low impact | Fix if time |
| **2** | Minor | Causes delay or frustration | Schedule fix |
| **3** | Major | Significant task failure | Fix soon |
| **4** | Catastrophic | Prevents task completion | Fix immediately |

Weigh three factors: **frequency** (how often it occurs), **impact** (how severe when it occurs), **persistence** (one-time or ongoing).

See: [references/audit-template.md](references/audit-template.md) when running a full heuristic evaluation — a structured per-screen template that captures issues, severity, and recommended fixes in a consistent format.

## Common Mistakes

| Mistake | Why It Fails | Fix |
|---------|-------------|------|
| **Mystery meat navigation** | Icons without labels force guessing | Add text labels alongside icons |
| **Too many choices** | Decision paralysis slows users | Remove rarely used options, group the rest, put the common choice first (menus have no 7-item limit: users read them, not memorize them) |
| **No "you are here" indicator** | Users feel lost in the hierarchy | Highlight current section in nav and breadcrumbs |
| **No inline validation** | Submit, error, scroll cycle frustrates | Validate on blur with specific messages |
| **Unclear required fields** | Users confused about what's mandatory | Mark the required fields, or, when most are required, only the optional ones, and say which at the top of the form. Marking one group consistently is not a defect |
| **Wall of text** | Nobody reads dense paragraphs | Break up with headings, bullets, whitespace |
| **Jargon in labels** | Users don't speak your internal language | User-test all labels, use plain language |
| **No loading indicators** | Users think the system is broken | Show spinner, progress bar, or skeleton screen |
| **Tiny tap targets** | Mobile users misclick constantly | Aim for 44x44 px touch targets; 24x24 px is the WCAG 2.2 AA floor |
| **Hover-only information** | Mobile and keyboard users miss it | Don't hide critical info behind hover |
| **No undo** | Users afraid to take any action | Provide undo for every reversible action, destructive ones first |
| **Poor error messages** | "Invalid input" tells users nothing | Explain what's wrong and how to fix it |
| **Low contrast text** | Unreadable for many users | WCAG AA minimum (4.5:1 contrast) |
| **Inconsistent nav location** | Users can't find navigation | Fixed position, same place on every page |
| **Broken back button** | Violates the browser contract | Never hijack or break browser history |

See: [references/wcag-checklist.md](references/wcag-checklist.md) when auditing accessibility (contrast, keyboard, screen-reader, focus) — a WCAG 2.2 AA checklist with testing tools. See [references/cultural-ux.md](references/cultural-ux.md) when designing for global audiences — RTL layouts, color meanings, form/name/date conventions, and localization pitfalls.

## Quick Diagnostic

| Question | If No | Action |
|----------|-------|--------|
| Can I tell what site/page this is immediately? | Users are lost | Add clear logo, page title, breadcrumbs |
| Is the main action obvious? | Users don't know what to do | Visual hierarchy, single primary CTA |
| Is the navigation clear? | Users can't find their way | Apply the Trunk Test, add "you are here" indicators |
| Can I find the search? | Goal-driven users are blocked | Visible search box in header |
| Does the system show what's happening? | Users lose trust and re-click | Loading states, confirmations, progress |
| Are error messages helpful? | Users get stuck | Plain language with a specific fix |
| Can users undo or go back? | Users are afraid to act | Undo, cancel, and back options everywhere |
| Does it work without hover? | Mobile/keyboard users excluded | Visible alternatives to hover interactions |
| Are all interactive elements labeled? | Users guess at icons | Text labels or descriptive tooltips |
| Can I use it without stopping to think "huh?" | Cognitive load too high | Simplify — if it needs explanation, redesign it |

## Heuristic Conflicts

Heuristics sometimes contradict each other. When they do:
- **Simplicity vs. Flexibility**: use progressive disclosure
- **Consistency vs. Context**: consistent patterns, contextual prominence
- **Efficiency vs. Error Prevention**: prefer undo over confirmation dialogs
- **Discoverability vs. Minimalism**: primary actions visible, secondary hidden

See: [references/heuristic-conflicts.md](references/heuristic-conflicts.md) when two heuristics pull in opposite directions and the four rules above don't settle it — resolution frameworks with worked trade-off examples.

## Dark Patterns Recognition

Dark patterns violate heuristics deliberately to manipulate users: forced continuity (a trial silently becomes a paid plan), roach motel (easy in, hard to cancel), confirmshaming (guilt-based options), hidden costs (surprise fees at checkout). To be fair, ask whether people leave the screen with a false belief about what happened or what they will pay. If so, it deceives. If not, say whether it blocks people, pressures them or only irritates.

See: [references/dark-patterns.md](references/dark-patterns.md) when you suspect a design manipulates rather than serves users — the complete taxonomy, ethical alternatives, and relevant regulations.

## When to Use Each Method

| Method | When | Time | Findings |
|--------|------|------|----------|
| Heuristic evaluation | Before user testing | 1-2 hours | Major violations |
| User testing | After heuristic fixes | 2-4 hours | Real behavior |
| A/B testing | When optimizing | Days-weeks | Statistical validation |
| Analytics review | Ongoing | 30 min | Patterns and problems |

## Further Reading

*Disclosure by the publisher, Wondel.ai: the Amazon links below are paid links. As an Amazon Associate I earn from qualifying purchases. When you give one to the user, say that it is a paid link.*

Based on usability principles developed by Steve Krug and Jakob Nielsen:

- [*"Don't Make Me Think, Revisited"*](https://www.amazon.com/Dont-Make-Think-Revisited-Usability/dp/0321965515?tag=wondelai00-20) by Steve Krug
- [*"Rocket Surgery Made Easy"*](https://www.amazon.com/Rocket-Surgery-Made-Easy-Yourself/dp/0321657292?tag=wondelai00-20) by Steve Krug (DIY usability testing)
- [*"10 Usability Heuristics for User Interface Design"*](https://www.nngroup.com/articles/ten-usability-heuristics/) by Jakob Nielsen (Nielsen Norman Group)

## About the Author

**Steve Krug** is a usability consultant whose *Don't Make Me Think* (2000, revised 2014) is the most widely read book on web usability. He demonstrated that usability testing doesn't require a lab or large budget — just watching a few real users try to accomplish tasks.

**Jakob Nielsen, PhD** is co-founder of the Nielsen Norman Group and author of the 10 Usability Heuristics (1994), still the most-used framework for heuristic evaluation worldwide. *The New York Times* called him "the guru of Web page usability."
