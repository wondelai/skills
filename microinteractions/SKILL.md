---
name: microinteractions
description: 'Load before you design a button, toggle or loading state, show errors as people type, add undo, vibration or pull-to-refresh, or review how a control responds, even just one. Use for "the interface feels dead", "what to show while it loads". Static visual polish: refactoring-ui.'
license: MIT
metadata:
  author: wondelai
  version: "1.6.1"
---

# Microinteractions Framework

Design the tiny, contained product moments users touch every day -- toggles, password fields, loading indicators, pull-to-refresh, like buttons. Based on Dan Saffer's four-part structure (Trigger, Rules, Feedback, Loops & Modes), this framework turns invisible details into the polish that separates forgettable products from beloved ones.

## Core Principle

**The difference between a product you tolerate and a product you love is almost always in the microinteractions.** A microinteraction is a contained moment built around a single use case -- changing a setting, syncing data, picking a password -- so small that users rarely think about it consciously, but they feel it. Every microinteraction follows the same four-part structure: a Trigger initiates it, Rules determine what happens, Feedback shows what is happening, and Loops & Modes define its long-term behavior.

## Working a Case

When the user brings a real product, work in this order. Think with the framework, but answer in the user's words and in the shape they asked for.

1. **Replay what happens now.** Put the press, the first visible change, the request, the answer and the result on one timeline, for a normal and a worst case. Split the wait into what the control adds and what the system needs. Look for states that never end, values read too early, and feedback that reports the press as if it were the result. Replay any version already built or proposed in the same way, and say which of its promises it can't keep.
2. **Test every belief and proposal against the record.** Compare rates on the same base, not raw counts, and account for every group in a sample. Check what a metric really counts before blaming users. Where the record contradicts someone, say so plainly with the figures, and say what a small sample can't show. Say that an incident fits a cause, not that it proves it, unless the record rules out the others. When you reject a proposal, say what would still go wrong with it in place, and name the real need behind it.
3. **Match undo to what can be reversed.** List what the action sets off and which parts can be reversed. Delay a step only where the delay gives people a real chance to change their mind. Undo must never promise to reverse something that has already gone: say what stands and what the person does next. When space is short, spend the words on those two, not on "undone". A mistake found late needs the same care for everyone the action reached, not only the person who complains. Try each delay and cut-off with a press just before and just after it, and check that every promise still holds.
4. **Keep "refused" apart from "no answer".** A timeout, a lost connection or a 5xx leaves the outcome unknown, so never word it as "not saved". Retry the same action with the same id and value, stored before the first send so they survive a restart. If storing fails, stop and say so, because a retry is no longer safe.
5. **Pick signals for where the attention is.** Show every press on the control at once. Then give the result its own signal in a channel the person will notice in that place. Success needs one every time, fast or slow: silence is not a signal, and good news never uses the problem signal. If the result normally follows the press almost at once, keep that channel free for the result. When a wait turns slow, give a new signal at that moment, not just new words. Tell signals apart by count, shape or words, not by small differences in length, strength or shade. Two signals that run into each other are taken for a third one, so keep a clear pause between them, also when the first starts late or is cut short. No signal may copy one already in use.
6. **Compare the ways to assign signals before choosing.** Ask what happens if a person misses part of each one. The mistake must fall on the safe side: believing the oven is on when it is off, never the reverse. If the next step waits for a signal to end, count its length as part of the wait. A signal given before the answer means "trying", so no label or guide may call it done. The exception is a low-stakes action that almost never fails and is easy to take back, such as a like: show it done at once, and only a failure needs a second signal.
7. **Ask about odd input, block only impossible input.** Show no errors while people are still typing. After that, show the value, offer the likely right one if you can work it out ("Did you mean gmail.com?"), and never change it silently. Keep help on screen while they correct it. Ask with a button that says what it will do, not a second press on the same label. "No" goes back to editing and never sends anything. Put the harmless choice where the last button was, so a double press can't confirm.
8. **Settle every state, then keep the table small.** Cover rest, press, waiting, repeat press, slow, done, refused, no answer, restart or return, an opposite press midway, and a reversal after part has gone. For each, fix the look, any other signal, the exact words, what a press does and how the state ends. Merge states that look and act the same, and put a rule that holds for many rows in one line under the table. An interruption with its own look, signal or timing still gets a short row. For a situation the user named, give one worked moment: when the press was, what time it is now, and the exact words on screen. After a problem, the words say what to do next. Say which event wins when two cross, with one simple rule rather than a special case for each pair. A press that stops or reverses something must not be ignored because an animation or signal is still running.
9. **Look for the risk your fix creates.** If a colour or signal changes meaning, plan how current users are told. If the design sends work to staff, count every source of that work, say which load is likely and which is the worst, set both against their capacity, and say what happens to the overflow. Show the sum behind each load, or leave the figure out, and name what to count after launch.
10. **Test the failure that was recorded.** Recreate it, and keep the fault in place long enough that the new design can't recover before the test reaches the critical moment. Set each pass mark near what the new design should achieve. Today's best result is the level to beat, so it is too loose as a mark. Say which marks are your judgement, try non-visual signals without looking, and say what happens if a mark is missed.

Check before sending:

- **Length:** plan the whole reply, tables and drafts included, at about 85% of the user's limit, and give each part its share before writing. Figures and symbols in table cells count as words, so size a table as rows times words per row. Decide first what to leave out: extra columns, reasons given twice, footnotes, rare cases that need no action of their own. If one part has its own limit, its workings go in another part. Never drop a requested part.
- **Agreement:** follow each row through the timings, the code and the wording. Copy times exactly, including the worst case after an interruption, and check every range you quote against the raw rows. Labels fit their space. Each status line is true on every path that leads to it and names the right event: "posted" is not "delivered".
- **Code:** run it by hand through first load, a missing callback, a late answer, a failed save, a stray second press, and leaving the screen and coming back. No flag from an earlier visit may lock the control or swallow a real first press.
- **Text to forward:** it makes sense alone, with no row letters or section numbers, is fair to the reader, and claims only what the figures show. Tables in it stay light enough for someone outside the team.
- **Loose ends:** every fixed rule, date, limit and objection in the material is met or answered. Mark any choice nobody has agreed to as the user's decision.

## Scoring

**Goal: 10/10.** Score by how many of the 8 Quick Diagnostic rows the microinteraction passes — `score = round(passed / 8 × 10)`, then read the band:
- **10** = all 8 rows pass, **9** = 7 pass: deliberate discoverable trigger with visible states, simple predictable rules, sub-100ms feedback scaled to event significance, evolves over time, mode-free or mode-visible, learnable without help.
- **8** = 6 rows pass: solid, with two named gaps to close.
- **5-6** = 4-5 rows pass: it works but has a generic feel -- e.g. feedback exists but is uniform, or the trigger lacks distinct states.
- **<=4** = 3 or fewer rows pass: missing feedback, invisible triggers, or hidden modes that break trust.

When the user asked for a score, a rating or an audit, state the current score, which diagnostic rows failed, and the specific fix for each, in plain words. For any other request, use the score to check your own work.

## The Microinteraction Structure

Six areas of focus for designing world-class microinteractions. See [references/case-studies.md](references/case-studies.md) when you want a full four-part breakdown of a real pattern -- form submission, toggle/switch, pull-to-refresh, loading states, and notifications, each from first use through edge cases.

### 1. Triggers

**Core concept:** The trigger initiates a microinteraction -- manual (tap, click, swipe, voice command) or system-initiated (time, location, incoming data, error state). It is the front door of every microinteraction.

**Why it works:** A trigger's prominence and labeling set the user's expectation before they act -- a button that reads "Delete" in red signals an irreversible, high-stakes outcome, so feedback that follows feels predictable rather than surprising.

**Key insights:**
- A trigger must communicate three things: that it exists, what it does, and what state it is in
- Match trigger prominence to action importance -- high-stakes actions need prominent triggers
- Pair invisible triggers (gestures, shake, proximity) with a visible alternative for discoverability
- Make trigger states -- default, hover, active, disabled, loading -- visually distinct

**Product applications:**

| Context | Application | Example |
|---------|-------------|---------|
| **Toggle controls** | Manual trigger with binary state | iOS Wi-Fi switch: tap to toggle, position shows state |
| **Pull-to-refresh** | Hidden gesture with visible affordance | Pull past threshold triggers refresh animation |
| **System alerts** | System trigger on condition met | Low battery notification at 20% threshold |

**Ethical boundary:** Never hide critical triggers behind gestures or invisible interactions without a visible fallback.

See: [references/trigger-design.md](references/trigger-design.md) for trigger affordances, states, placement, and reducing trigger complexity.

### 2. Rules

**Core concept:** Rules define what happens once a microinteraction is triggered -- the sequence of events, constraints, processing, and ending. Users never see rules directly, but they feel when rules are wrong.

**Why it works:** Rules create the mental model users build about how the interaction works. Consistent rules that match expectations feel natural; violations -- a toggle that does not toggle, a slider that jumps in value -- destroy trust.

**Key insights:**
- Define the goal of the microinteraction first, then derive rules from it
- Match existing mental models and platform conventions
- Constrain inputs with the right keyboard, picker or range, but never drop typed characters silently or refuse a value that could be true
- Handle edge cases explicitly: zero, maximum, repeated triggers, interruption, unknown outcome

**Product applications:**

| Context | Application | Example |
|---------|-------------|---------|
| **Password strength** | Rules evaluate input in real-time | Meter updates as user types; color shifts red to green |
| **Character counter** | Rule constrains and shows remaining | Twitter/X: counter decreases, turns red at limit |
| **Undo action** | Rule sets time window for reversal | Gmail "Undo send": 5-30 seconds, chosen by the user |

**Ethical boundary:** Keep rules transparent and predictable -- never hide rules that manipulate behavior, such as making unsubscribe harder than subscribe.

See: [references/rules-and-state.md](references/rules-and-state.md) for state management, constraints, error states, and edge cases.

### 3. Feedback

**Core concept:** Feedback communicates the rules to the user, answering "What is happening right now?" -- visually (color, animation, movement), aurally (clicks, chimes), or haptically (vibration). Show only what matters: minimal, meaningful, contextual.

**Why it works:** Without feedback, users cannot tell if their action registered or the system is working, so they retap, abandon, or distrust the result. Feedback is what converts an invisible system state into a perceived response.

**Key insights:**
- Feedback must be immediate -- under 100ms for direct manipulation
- Use the least feedback that is still noticed in the real place of use, and prefer animating existing elements (the button itself, not a separate toast)
- Scale feedback to event significance: small action = small feedback, big result = big feedback, but never so long that it delays the next step
- Lead with the channel the person can notice at that moment, for success as well as for problems, and back it with a second one; sound or vibration is never the only channel
- Progress indicators reduce perceived wait time even when actual time is unchanged

**Product applications:**

| Context | Application | Example |
|---------|-------------|---------|
| **Button press** | Visual state change on click | Button depresses, color shifts, text becomes "Saving..." |
| **Form validation** | Inline message after the user leaves the field or submits | "Add the part after the @" below the email field |
| **Error state** | Contextual error near the source | Red border on field + "Password must be 8+ characters" |

**Ethical boundary:** Keep feedback honest -- no fake progress bars, manipulative countdowns, or deceptive completion percentages.

See: [references/feedback-patterns.md](references/feedback-patterns.md) for feedback channels, timing, and preventing overload.

### 4. Loops and Modes

**Core concept:** Loops are the meta-rules over time -- does the interaction change after the 100th use, expire, adapt? Modes are forks in the rules where the same control temporarily behaves differently (edit mode vs. view mode).

**Why it works:** Thoughtful loops let microinteractions mature gracefully -- reducing friction for power users while staying discoverable for new ones. Modes, used sparingly, let one control serve multiple purposes without cluttering the interface.

**Key insights:**
- Open loops run without reacting to feedback (an alarm that rings at 7am whether or not you are up); closed loops sense a result and adjust (screen brightness that follows room light)
- Long loops change the interaction over time: first use shows a tooltip; the 50th does not
- Progressive reduction: strip away scaffolding as users demonstrate mastery
- Modes are dangerous -- they violate "same action, same result"; minimize them and make the current mode highly visible (Caps Lock indicator, edit banner)

**Product applications:**

| Context | Application | Example |
|---------|-------------|---------|
| **Onboarding tooltips** | Long loop removes hints after N uses | First 3 sessions show "Swipe to archive"; then stop |
| **Alarm clock** | Open loop: runs on schedule, ignores context | Fires every weekday at 7am until toggled off |
| **Text editing** | Mode: view vs. edit | Banner reads "Editing" with a "Done" button to exit |

**Ethical boundary:** Loops should benefit the user, not the business -- never adapt loops to ramp up notifications or make opt-outs progressively harder.

See: [references/loops-modes.md](references/loops-modes.md) for long loops, mode errors, and progressive complexity.

### 5. Signature Moments

**Core concept:** A signature moment is a microinteraction so distinctive it becomes part of the product's identity -- the Facebook Like, slide-to-unlock, Slack's loading messages. Every product should have one or two; not every interaction should be one.

**Why it works:** Signature moments create emotional memory and make products feel crafted rather than assembled. They are what users demonstrate first when describing your product to others.

**Key insights:**
- Put signature moments on frequent, visible actions -- not buried settings
- Functional first, delightful second -- never sacrifice usability for novelty
- Align with brand personality: playful brands get playful moments
- Apply the removal test: if users would not miss it, it is decoration, not signature

**Product applications:**

| Context | Application | Example |
|---------|-------------|---------|
| **Social reaction** | Animated response to engagement | Facebook Like: thumbs-up animates with particles |
| **Loading state** | Branded waiting experience | Slack: rotating quotes during load |
| **Completion** | Celebratory confirmation | Payment success: checkmark draws itself, brief confetti |

**Ethical boundary:** Never block input or the next step behind a non-skippable celebration animation -- let the user tap through the confetti to proceed.

See: [references/signature-moments.md](references/signature-moments.md) for when to invest and making mundane interactions delightful.

### 6. Reducing and Simplifying

**Core concept:** The best microinteraction is barely noticed because it is so simple and fast. Reduce (fewer options, steps, decisions), then simplify what remains until it feels effortless.

**Why it works:** Every option, field, and decision adds cognitive load -- users do not want to configure a toggle, they want it to work. The most elegant microinteractions have zero configuration, one action, and immediate results.

**Key insights:**
- If a microinteraction needs instructions, it is too complex
- Remove options with smart defaults -- pick the best choice and commit to it
- Collapse multi-step interactions into a single action where possible
- Use progressive disclosure: show simple first, reveal complexity only on request
- Keep rule count proportional to frequency of use: common actions need few rules

**Product applications:**

| Context | Application | Example |
|---------|-------------|---------|
| **Smart defaults** | Eliminate configuration | Camera app opens in photo mode, not settings |
| **Single action** | One tap replaces multi-step flow | Double-tap to like instead of menu + select reaction |
| **Anticipatory design** | Predict and pre-fill | Shipping form fills city and state from ZIP code |

**Ethical boundary:** A "smart default" must serve the user, not the business -- never pre-check marketing opt-ins, paid add-ons, or data-sharing as the default choice.

## Common Mistakes

| Mistake | Why It Fails | Fix |
|---------|-------------|------|
| **No feedback on action** | Users cannot tell if their tap registered | Add immediate visual state change to every interactive element |
| **Overdesigning simple moments** | Complex animations slow frequent actions | Reserve rich animation for infrequent, high-impact moments |
| **Ignoring edge cases** | Interaction breaks at zero, max, or double-tap | Map every state: empty, loading, partial, full, error, disabled |
| **Invisible triggers** | Users cannot discover functionality | Pair gesture triggers with a visible alternative |
| **Mode errors** | Same action gives different results based on hidden state | Make current mode visible; minimize modes |
| **Ignoring long loops** | Interaction feels identical on day 1 and day 100 | Use progressive reduction for returning users |
| **Feedback overload** | Every action triggers a toast, sound, or animation | Use the smallest feedback that communicates |
| **Fake progress indicators** | Users feel deceived when they discover the bar is fake | Use honest, deterministic progress; indeterminate spinner when unknown |

## Quick Diagnostic

Audit any microinteraction:

| Question | If No | Action |
|----------|-------|--------|
| Is there a clear, discoverable trigger? | Users cannot initiate the interaction | Add a visible control or affordance |
| Does the trigger show its current state? | Users cannot tell if it is on, off, or loading | Add distinct visual states for every trigger state |
| Are the rules simple and predictable? | Users are confused by what happened | Simplify rules; match platform conventions |
| Is there immediate feedback? | Users question whether their action worked | Add a response the user will notice within 100ms |
| Does feedback match the event's significance? | Small actions feel dramatic, or big results feel trivial | Scale feedback to event importance |
| Does scaffolding fade with use? (Pass if there is none to remove.) | Power users still see beginner hints | Add progressive reduction through long loops |
| Is the interaction free of unnecessary modes? | Users perform the wrong action in the wrong mode | Remove modes or make the current mode highly visible |
| Could a first-time user figure it out without help? | Interaction needs explanation | Simplify or add a one-time hint via long loop |

## Further Reading

*Disclosure by the publisher, Wondel.ai: the Amazon links below are paid links. As an Amazon Associate I earn from qualifying purchases. When you give one to the user, say that it is a paid link.*

This skill is based on Dan Saffer's definitive guide to designing with details:

- [*"Microinteractions: Designing with Details"*](https://www.amazon.com/Microinteractions-Full-Color-Designing-Details/dp/1491945923?tag=wondelai00-20) by Dan Saffer

## About the Author

**Dan Saffer** is a designer and design leader who has led teams at Twitter, Jawbone, and Smart Design. His book *Microinteractions* codified the framework design teams worldwide use to audit, design, and improve the small details that make products feel polished and alive. He also wrote *Designing for Interaction* and *Designing Gestural Interfaces*.
