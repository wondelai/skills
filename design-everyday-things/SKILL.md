---
name: design-everyday-things
description: 'Load before you explain why a button confuses people, redesign a form or device, make a feature easy to find or review a control, even when the user supplies all the facts. Use for "this is unintuitive" or "they press the wrong button". Scoring a whole interface: ux-heuristics.'
license: MIT
metadata:
  author: wondelai
  version: "1.6.1"
---

# Design of Everyday Things Framework

Foundational design principles for creating products that are intuitive, discoverable, and understandable. The "bible of UX" — applicable to physical products, software, and any human-designed system.

## Core Principle

**Good design is actually a lot harder to notice than poor design, in part because good designs fit our needs so well that the design is invisible.** When something fails, users blame themselves — but the fault is almost always in the design. Great design bridges the gap between what people want to do and what the product allows: it is discoverable (you can figure out what to do) and understandable (you can figure out what happened).

## Working a Case

Work through this order before you write. The steps are an order to think in, not an outline for the reply. A step gets words only if it changes what the user decides, does or sends. Answer what was asked, in the user's own terms, and explain the name of a principle, gulf or error type if you use one.

1. **Set the length first.** The user's limit is a requirement, and drafts come out longer than planned. Plan the whole reply at 80% of the limit: for 600 words, 480. Headings, table cells, labels and drafts all count. Price the parts before you draft, at about 15 words for a sentence, 12 for a table row and 25 for a short message, and add them up. If the sum is over the plan, drop whole items now.
2. **Decide what to leave out.** Drop background the user gave you and did not ask to have retold, third reasons, and ideas nobody asked for. Beyond the request, add at most three points of one line each, and choose the ones that prevent harm or a costly mistake. Never drop a requested item or a safety line to make room for an extra.
3. **Sweep the material.** List every question, limit, date, quoted remark and side effect. Each one changes the answer or gets a line in it. An aside in someone's notes is often the most serious item.
4. **Look for harm.** If someone could get hurt, or is losing money right now, say so in the opening lines. Give a stopgap that starts today with what is already there and can be undone later. Check that people can carry it out at the moment they need it, and that nothing else in the reply, tests included, breaks it.
5. **Split the incidents by cause.** For each one ask what the person meant to do, what they did, and what the design had just told them. Different causes need separate counts and separate fixes.
6. **Test the user's explanation.** Compare rates, not counts: incidents over uses, for every group, including groups with none. State the difference in words, so that nobody has to work it out. Do not add a single incident to a total from another period. If the figures contradict the user, say so plainly. If the number of uses is missing, name the count that would settle it.
7. **Reconcile accounts that conflict.** Check whether both use the same words, reference point and period before you call either one wrong. Name the quick check that would confirm your reading.
8. **Describe actions exactly.** Say what the person did, then what the design invited. Do not call a wrong entry right to be kind, or a right one wrong. Records show actions, not intentions. Where the intention is unknown, say so, and advise a review of those people's cases, not one remedy for all of them.
9. **Remove false signals before adding true ones.** Replace, cover or reword anything that claims more than the system knows. A correction placed beside a false message leaves both in view. If new wording mentions another signal that is changing too, bring both in at the same moment.
10. **Fix the cause before the person.** Remove the cause if you can. Otherwise make the choices differ in wording and in shape or position, never in color alone. Reminders and training come last. For each option you reject, show how it fails on this particular error.
11. **Try the fix on real conditions.** Check a first-time user, an expert in a hurry, someone who cannot tell the colors apart, someone used to the old version on the day it changes, and anyone the fix does not reach. Check that added parts fit and block nothing.
12. **Run the rules by hand.** Put every example the user gave through them in order, then an empty entry, a valid but unusual one and a missing record. No two rules may answer the same entry differently. If the likely right entry can be worked out, show it and ask for a yes instead of making the person start again. Never change the value of an entry silently; dropping spaces or dashes is fine. Give each automatic message its trigger and the condition that stops it. Treat "no answer from the system" as unknown, not as failed.
13. **Write final wording.** Give each variant its own full text, and write a message that all variants share only once. Say what the state is now and what to do next, starting from where the reader is at that moment. The words must match the rule behind them: do not say "approved" when a person will still review it.
14. **Make handouts stand alone.** Someone with only that sheet must be able to do the work, so put the full table in it and shorten your explanation elsewhere. Include a check before starting, a point at which to stop and ask, and a check at the end. Records left behind describe the state after the work. A notice goes up the day its instruction starts. Tell the user which later change makes it wrong and must replace it.
15. **Keep public words to the record.** Admit what the records show, including that others were affected if they were. Tell a wronged person first what they get back, then plainly any charge that still stands. Write "we have" only for what is done. Promise a date or a remedy only once the person who decides has agreed, and tell the user which sentence to cut if they have not.
16. **Test before anything that cannot be undone.** Use a mock-up, mixed starting states and tasks that do not repeat the label's words. Set the pass mark first. For each likely failure name the exact change, and leave time for a second round. If that fails too, do not commit: say what to use meanwhile. If the user did not ask for a test, give it one line.

Before sending, add up the length again. If it is over the plan, take out a whole addition or reason instead of trimming words. Then check steps 4, 9 and 13, which are the easiest to miss.

## Scoring

**Goal: 10/10.** Score 2 points per satisfied row of the Quick Diagnostic (5 rows = discoverability, evaluation, error recovery, mapping, constraints). Bands: **9-10** = users act without instructions, understand every outcome, and recover from any error; **7-8** = one row fails but users still finish without help; **5-6** = two rows fail, so a gulf or error path is broken; **<=4** = users must consult a manual or routinely blame themselves. When the user asked for a score, a rating or an audit, report the current score and the diagnostic rows failing it, in plain words. For any other request, use the score to check your own work.

## The Two Gulfs

Every interaction with a product requires bridging two gulfs:

```
USER                                    PRODUCT
  │                                        │
  ├──── Gulf of Execution ────────────────→│
  │     "How do I do what I want?"         │
  │                                        │
  │←──── Gulf of Evaluation ──────────────┤
  │     "What happened? Did it work?"      │
```

### Gulf of Execution

**The gap between what users want to do and what the product lets them do.** Users ask: What can I do here? Which control do I use?

**Bridge with:** clear signifiers, natural mappings, constraints, familiar conceptual models.

### Gulf of Evaluation

**The gap between what the product did and what users understand happened.** Users ask: What happened? Did it work? What state is the system in?

**Bridge with:** immediate visible feedback, clear system-state indicators, meaningful error messages, progress indicators.

**Design goal:** Make both gulfs as narrow as possible — action and understanding should be immediate.

See: [references/two-gulfs.md](references/two-gulfs.md) for gulf analysis exercises.

## Seven Fundamental Design Principles

### 1. Discoverability

**Definition:** Can users figure out what actions are possible and how to perform them? Its five components — affordances, signifiers, constraints, mappings, feedback — are detailed below.

**Test:** Put a new user in front of your product. If they can't figure out what to do within 10 seconds, discoverability is broken.

**Anti-pattern:** "The user manual explains it." If users need a manual, the design failed.

### 2. Affordances

**Definition:** The relationship between an object's properties and a user's capabilities that determines how the object could be used.

**Key insight:** Affordances exist whether or not they are perceived — what matters for design is *perceived* affordance.

| Type | Definition | Example |
|------|------------|---------|
| **Real** | Physical capability exists | A button affords pressing |
| **Perceived** | User believes capability exists | A raised area looks clickable |
| **Hidden** | Exists but isn't obvious | Right-click context menu |
| **False** | Appears to afford action but doesn't | Decorative element that looks clickable |
| **Anti-affordance** | Prevents action | A barrier that blocks movement |

**Digital applications:**

| Element | Affordance | How to Signal |
|---------|------------|---------------|
| **Button** | Clicking/tapping | Raised, colored, shadow, hover state |
| **Text field** | Text input | Border, placeholder text, label |
| **Scroll area** | Scrolling | Scroll bar, fade at edge, partial content |

**Common failures:** flat design erasing perceived affordances (button or label?), too-small touch targets, interactive and decorative elements that look identical.

See: [references/affordances.md](references/affordances.md) for affordance design patterns.

### 3. Signifiers

**Definition:** Signals that communicate where the action should take place. **Affordances determine what you CAN do; signifiers show you WHERE and HOW.**

| Type | Definition | Example |
|------|------------|---------|
| **Deliberate** | Designed to communicate | "Push" label on door, placeholder text |
| **Accidental** | Unintentional but informative | Worn path in grass (people walk here) |
| **Social** | Other people's behavior | Line of people indicates entrance |

**Digital signifiers:**

| Signifier | What It Communicates | Example |
|-----------|---------------------|---------|
| **Cursor change + hover state** | This is interactive | Pointer → hand on links; button color change |
| **Icons + labels** | Function of the element | Magnifying glass = search; "Submit", "Cancel" |
| **Color + position** | Status, category, hierarchy | Red = error, green = success; close button top-right |

**Design rule:** Correct or remove misleading signifiers first, then add one where users still have to guess. Never let color carry the meaning alone.

See: [references/signifiers.md](references/signifiers.md) when deciding which signifier to add to an unclear control.

### 4. Mappings

**Definition:** The relationship between controls and their effects. **Natural mapping** means the spatial layout of controls matches the layout of what they control.

| Mapping Quality | Example | Why It Works/Fails |
|-----------------|---------|-------------------|
| **Natural** | Volume slider (up = louder) | Matches mental model |
| **Poor** | Light switch panel | No spatial correspondence to lights |
| **Poor** | Stovetop knobs in a row | Layout doesn't match burner positions |

**Digital principles:** controls near what they affect, layout mirroring content, direction matching expectation (scroll down = content moves up), related controls grouped.

| Technique | How It Works | Example |
|-----------|-------------|---------|
| **Proximity** | Control near target | Edit button next to content |
| **Spatial** | Layout mirrors real world | Map controls match compass directions |
| **Cultural** | Follows conventions | Red = stop/danger, green = go/safe |
| **Sequential** | Follows natural order | Steps 1, 2, 3 left to right (or top to bottom) |

See: [references/mappings.md](references/mappings.md) for mapping analysis exercises.

### 5. Constraints

**Definition:** Limiting the possible actions to prevent errors.

| Type | Mechanism | Example |
|------|-----------|---------|
| **Physical** | Shape/size prevents wrong action | USB plug only fits one way |
| **Cultural** | Social norms guide behavior | Red means stop, green means go |
| **Semantic** | Meaning restricts options | A rearview mirror only makes sense facing backward |
| **Logical** | Logic limits choices | Only one hole left for the last screw |

**Digital constraints:**

| Constraint | Implementation | Example |
|------------|---------------|---------|
| **Input validation** | Restrict what can be entered | Date picker vs. free text |
| **Disabled states** | Gray out unavailable options | Past dates grayed out in a date picker (keep a form's Submit enabled; on press, name what is missing) |
| **Forced sequence + undo** | Steps in order; allow reversal | Wizard with locked steps; Gmail "Undo send" |

**Design rule:** Make wrong actions impossible rather than punishing them, but first check that the constraint does not also block valid actions. Where it might, ask the user and give a way to go ahead.

See: [references/constraints.md](references/constraints.md) for constraint design patterns.

### 6. Feedback

**Definition:** Communicating the results of an action back to the user. Feedback must be immediate (within 0.1s for direct manipulation), informative, appropriately dosed, and non-intrusive.

| Type | When to Use | Example |
|------|-------------|---------|
| **Visual** | Most actions | Button press animation, color change, checkmark |
| **Auditory** | Important events, confirmations | Success chime, error sound |
| **Haptic** | Touch devices, confirmation | Vibration on key press |
| **Progress** | Long operations | Progress bar, spinner, skeleton screen |

**Digital feedback patterns:**

| Situation | Feedback Needed | Example |
|-----------|----------------|---------|
| **Form submission** | Acknowledge at once; report success only when it is confirmed | "Saving…", then "Saved" or an inline error |
| **Loading** | Progress indicator | Spinner, skeleton screen, percentage |
| **Error** | What went wrong + how to fix | "This email address has no @. Type it like name@example.com." |

**Response times:** 0.1s feels instantaneous; 1s is a noticeable delay (change cursor); 10s loses attention (show progress bar); over 10s users leave (show percentage, allow backgrounding).

**Common failures:** no feedback (did my click register?), delayed feedback (feels broken), unclear feedback, alert overload.

See: [references/feedback.md](references/feedback.md) when an action gives no clear result and you need the right feedback type and timing.

### 7. Conceptual Models

**Definition:** The user's mental model of how a product works.

| Model | Held By | Description |
|-------|---------|-------------|
| **Design model** | Designer | How the designer thinks it works |
| **User's model** | User | How the user thinks it works |
| **System image** | Product | What the product actually communicates |

**Goal:** The user's model should match the design model; the system image is the only bridge. Matching models let users predict outcomes and recover from errors; mismatches breed confusion, self-blame, and support calls.

**Example (thermostat):** design model — set a temperature, the system maintains it; common user model — higher setting heats faster (wrong), so users crank it to 90°F.

**Build correct models with:** familiar metaphors (desktop, trash), visible system state, clear feedback, consistent behavior, progressive disclosure.

See: [references/conceptual-models.md](references/conceptual-models.md) when the user's model diverges from how the product works. For fully worked teardowns (door handles, thermostats, digital products), see [references/case-studies.md](references/case-studies.md).

## Human Error

**Norman's key insight: there is no such thing as "human error" — only bad design.** When someone errs, look for the design flaw, not the person's flaw. Still say plainly what the person did: the design being at fault does not make the action correct.

### Types of Errors

**Slips** — correct intention, wrong action:

| Slip Type | Cause | Example | Design Fix |
|-----------|-------|---------|------------|
| **Action slip** | Wrong action on right target | Click "Delete" instead of "Edit" | Separate destructive actions |
| **Memory lapse** | Forget step in sequence | Forget attachment after writing "attached" | Gmail's attachment reminder |
| **Mode error** | Right action, wrong mode | Type in caps lock | Show mode state clearly |
| **Capture error** | Habit overrides intention | Drive to old office on autopilot | Make the two situations clearly different before the action |

**Mistakes** — wrong intention, executed correctly:

| Mistake Type | Cause | Example | Design Fix |
|-------------|-------|---------|------------|
| **Rule-based** | Apply wrong rule | Use formula for wrong situation | Show which situation applies |
| **Knowledge-based** | Incomplete/wrong mental model | Misunderstand how system works | Better conceptual model |
| **Memory lapse** | Forget goal or plan | Forget why you opened the fridge | Reminders, history |

### Design for Error

**Prevent:** constraints that make errors impossible, undo/redo everywhere, sensible defaults, forgiving input. Keep confirmations for rare, destructive actions that cannot be undone, and name the consequence in them. On routine actions people dismiss them by habit.
**Recover:** clear error messages, never erase the user's work, partial saves, easy reset to a known good state.

**Error message checklist:**
- [ ] Says what went wrong (in human language)
- [ ] Says how to fix it
- [ ] Doesn't blame the user
- [ ] Preserves user's work
- [ ] Provides alternative path

See: [references/human-error.md](references/human-error.md) for error prevention patterns.

## The Seven Stages of Action

**Norman's model for how humans interact with products:**

```
1. GOAL      → "I want to adjust the temperature"
2. PLAN      → "I'll use the thermostat"
3. SPECIFY   → "I'll press the up arrow"
4. PERFORM   → (presses button)
   ─── Gulf of Execution ───
5. PERCEIVE  → (sees display change)
6. INTERPRET → "The number went up"
7. COMPARE   → "Is this what I wanted?"
   ─── Gulf of Evaluation ───
```

**Design implications:** support stages 1-3 with signifiers, mappings, and constraints; stage 4 with good affordances; stages 5-7 with feedback and visible state. Walk any interaction through each stage to find where users get stuck.

See: [references/seven-stages.md](references/seven-stages.md) for stage-by-stage analysis.

## Human-Centered Design (HCD) Process

```
Observation → Idea Generation → Prototyping → Testing → (iterate)
```

Two specifics that change how you run this loop: in **Observation**, don't ask users what they want (they don't know) — watch for workarounds and frustrations in real contexts. In **Testing**, use real users not designers — 5 reveal ~85% of problems, so observe behavior over opinions and iterate.

## Common Mistakes

| Mistake | Why It Fails | Fix |
|---------|-------------|------|
| **No signifiers** | Users can't find features | Add visual cues for every interactive element |
| **No feedback** | Users don't know if action worked | Respond to every action within 0.1s |
| **Blaming users** | Ignores design flaws | Look for design cause of every "user error" |
| **Feature creep** | Complexity overwhelms | Apply constraints, progressive disclosure |
| **Inconsistency** | Breaks conceptual model | Same action = same result everywhere |
| **Ignoring context** | Designed for ideal conditions | Observe real usage environments |

## Quick Diagnostic

Audit any design:

| Question | If No | Action |
|----------|-------|--------|
| Can users figure out what to do? | Poor discoverability | Add signifiers, improve affordances |
| Do users understand what happened? | Gulf of evaluation too wide | Add feedback, show system state |
| Can users recover from errors? | No error tolerance | Add undo, clear messages, a way back |
| Does the control layout match the output? | Poor mapping | Reorganize controls to match spatial layout |
| Are impossible/irrelevant options hidden? | Missing constraints | Disable, hide, or remove invalid options |

## Further Reading

*Disclosure by the publisher, Wondel.ai: the Amazon links below are paid links. As an Amazon Associate I earn from qualifying purchases. When you give one to the user, say that it is a paid link.*

For the complete framework:

- [*"The Design of Everyday Things"*](https://www.amazon.com/Design-Everyday-Things-Revised-Expanded/dp/0465050654?tag=wondelai00-20) by Don Norman (Revised & Expanded Edition, 2013)
- [*"Emotional Design"*](https://www.amazon.com/Emotional-Design-Love-Everyday-Things/dp/0465051367?tag=wondelai00-20) by Don Norman (design and emotion)

## About the Author

**Don Norman, PhD** is co-founder of the Nielsen Norman Group, founding director (retired) of The Design Lab at UC San Diego, and a former VP of Advanced Technology at Apple, where he coined the term "user experience." *The Design of Everyday Things* (1988, revised 2013) is widely considered the most influential design book ever written and is required reading in design programs worldwide.
