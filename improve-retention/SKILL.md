---
name: improve-retention
description: 'Load before you find out why users quit or churn, fix onboarding or a first session, or make a key step easier, even with all the facts given. Use for "people sign up but don''t stick around" or "they ignore our notifications". Streaks, rewards, engagement loops: hooked-ux.'
license: MIT
metadata:
  author: wondelai
  version: "1.6.1"
---

# Behavior Design Framework

Framework for designing products that reliably change behavior. Behavior is not about willpower or motivation — it is a design problem with a predictable equation.

## Core Principle

**The Fogg Behavior Model** = B=MAP. Behavior happens when Motivation, Ability, and a Prompt converge at the same moment.

```
     HIGH ┃ ╲
          ┃  ╲
          ┃   ╲        ★ Behavior happens
          ┃    ╲         (above the Action Line)
Motivation┃     ╲__
          ┃        ╲___
          ┃ ✗ Behavior ╲______
          ┃   fails           ╲__________ ← Action Line
     LOW  ┃
          ┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
           HARD                      EASY
                      Ability
```

**The Action Line:** When motivation and ability are sufficient, a prompt causes the behavior; below the line, no prompt works. High motivation compensates for low ability and vice versa. The reliable strategy is making behaviors easier (move right), not pumping up motivation (move up).

See: [references/behavior-model.md](references/behavior-model.md) when you need the curve mechanics behind this model — how the Action Line curves, behavior types (dot/span/path), and a step-by-step failure diagnostic for a behavior that isn't happening.

## Working a Case

Work through these steps before you write. Answer the parts the user asked for, in plain words, and add no others.

1. **Set the word plan.** If the user gives a limit, plan the whole reply at 85% of it, because replies come out longer than planned. Tables, headings, message texts and notes to the user all count. Give each requested part a share, and decide now what to leave out. Side notes go first, then extra precautions, then second-best reasons. Keep the corrections, the working, the exact words and the fallback.
2. **Rebuild the path.** For each step, divide the people who finished it by the people who reached it. Do it again for every group in the data. Compare rates, never raw counts. Judge by people who did the thing, not by opens or clicks. Many unfinished attempts point to a barrier, not to a lack of interest.
3. **Test every belief in the request.** List what the user and the people around them say about the cause, the rules, the sums and the target. Check each one against the figures and against the exact wording of any rule or note they quote. Correct each wrong one plainly, the user's own included, and say what is right in it.
4. **Find what was missing at that moment.** It may be a tool, a fact, time, permission or trust. Set the reasons people give beside what they did. Add up the reasons that the favoured fix would not touch, and state the total. If part of the audience cannot do the act at all, give them a different request and show the rate among those who can.
5. **Look for who loses by it.** Check whether the person who must act, or must ask others to act, loses money, time, standing or privacy. The clue is often an aside. Remove that loss before adding prompts or rewards.
6. **Copy what already works.** If one group, person or version does far better, find the exact act, moment and words behind it and build the plan on them. Say which conditions are the same elsewhere and which differ. Keep tested wording unchanged. If you change it, say that the new version is untested.
7. **Walk through the new route.** Name who does each task, when, and how long it takes. Run the most awkward real case through every rule, required entry, minimum and maximum in the request. Any default or filler you supply must pass them too. Look for harm the old order prevented, and for capacity that existing users already need. Anything urgent is handled at once, not at the next routine step. Name whoever must see or approve the plan before it starts.
8. **Choose within the budget.** For each option left out, give the reason with a figure. Count what a reward would cost for people who act without it. Say what gets dropped first if the work overruns. Show how soon a paid step earns back its cost. If it is cheap, safe and quickly repaid, give it to everyone who can use it and say what you will not learn. If being wrong is costly, try it on a part first.
9. **Forecast from the people you could win back.** Show today's figure, the ceiling for the main change alone and the ceiling for the whole plan. Put the planning figure between them and tie it to the data, such as the share whose stated reason the change removes or the best rate already seen. Give the reason in one sentence. Call the rest a guess, and do not pick it because it lands on the target. People won back are often less keen than those who got through alone, so do not assume the same rate for them at later steps or in retention.

Check before sending:

- **Length:** if the draft looks close to the limit, cut a whole item, not single words.
- **Figures:** period, group and unit match on both sides of every sum. Scale a monthly figure to the exact length of a test. Use one measure from the test through to the decision, and subtract what would have happened anyway. Keep each sum short enough to repeat aloud.
- **Cause and luck:** if groups were not assigned at random, name the other explanation. A fair test has random groups and an untouched group on the same days. State the smallest gap you will trust. As a rough guide, luck can move a count by twice its square root. It can move the gap between two groups of equal size by three times the square root of their average count.
- **Caveats:** the recommendation obeys your own warnings.
- **Bar and fallback:** give a number, a date and a next move for each result: on target, below it, and no change. The bar fits your own forecast, early and late targets agree with each other, and the date leaves time to change something. First check that the plan was carried out, then whether it works. A miss that luck could explain calls for more data, not a reversal.
- **Dates:** look for weekends and public holidays. Ask for a decision early enough to act on it. A result is complete only when the last person to join has had the full window.
- **Words to send:** test each line on the earliest and the latest day it can arrive. If it would be untrue, move the date or change the words. Use placeholders for names, amounts and dates, with no guessed pronouns. Give the deadline, what happens after it, and a way to change the arrangement that adds little work for staff. Write each reminder afresh, more direct as the deadline nears. Promise nothing that staff or a partner has not agreed to.
- **Parts to forward or print:** each stands alone, with the deciding figures, the rule it relies on and the cost of the idea it rejects. Do not name someone who spoke candidly, or tie a loss to a named person. Tell the user what you left out in one or two lines, outside that part but inside the word limit.

## Scoring

**Goal: 10/10.** The six Quick Diagnostic rows are the single source of score-movers. Rate each pass/fail, then start at 10 and subtract per failing row: low motivation or below the Action Line (rows 1-2) cost **-2** each; prompts, celebration, bottleneck, and scaling (rows 3-6) cost **-1.5** each. A design that passes all six scores 10; one that fails every row scores 0. Round down to a whole number, then map to bands: **9-10** = behavior reliably crosses the Action Line at low motivation, prompts are event/anchor-tied, key actions are celebrated; **7-8** = one or two rows fail; if row 1 or 2 is among them, fix it first; **5-6** = depends on a motivation spike or optimizes a non-bottleneck factor; **<=4** = core action below the Action Line, prompts are spam, no habit wiring. When the user asked for a score, a rating or an audit, state the score and name the specific failing rows, in plain words. For any other request, use the score to check your own work.

## The Three Elements

### 1. Motivation

**Core concept:** Motivation is the energy for action, driven by three core motivators, each with two sides: Sensation (pleasure/pain), Anticipation (hope/fear), Belonging (acceptance/rejection). It is powerful but unreliable.

**Why it works:** Motivation comes in waves — it spikes (New Year's resolutions, product launches) and crashes (day 3, week 2). Products that depend on high motivation fail when the wave recedes; the best designs work at the trough.

**Key insights:**
- "Motivation is unreliable. Ability is not." — BJ Fogg
- Design for low-motivation moments, not peak excitement
- Motivation-first tactics (inspiring videos, aspirational messaging) produce spikes, not sustained behavior
- Match required motivation to behavior difficulty — hard behaviors need high motivation

**Product applications:**

| Context | Application | Example |
|---------|-------------|---------|
| **Onboarding** | Don't count on the new-user spike lasting | First actions work even when excitement fades |
| **Re-engagement** | Assume returning users have low motivation | Show immediate value before asking for effort |
| **Messaging** | Tap the right motivator | Social fitness → belonging; financial tool → hope |

**Copy patterns:**
- "Takes 30 seconds" (signals ease; use only a time you have measured)
- "Join 50,000 teams who..." (belonging motivator; use only a true, current number)
- "Don't lose your 7-day streak" (anticipation/fear motivator)

**Ethical boundary:** A fear motivator (the streak pattern above) is fair only when the loss is real and user-owned (their data, their progress); never invent a loss that exists solely to drive a session.

See: [references/motivation-waves.md](references/motivation-waves.md) for the three motivators, motivation waves, and designing for troughs.

### 2. Ability

**Core concept:** Ability is the capacity to do the behavior — a function of the scarcest resource across six factors (the Ability Chain). If any single link is too weak, the behavior breaks.

**Why it works:** Unlike motivation, ability can be systematically engineered: every removed field, eliminated step, and preset default moves the behavior right on the model, crossing the Action Line even at low motivation. The Ability Chain gives you the diagnostic — find the weakest link and fix it.

**Key insights:**
- Six factors: Time, Money, Physical Effort, Mental Effort, Social Deviance, Non-Routine
- Simplicity is a function of the scarcest resource — find the bottleneck, not the most obvious factor
- Starter Steps: shrink the behavior to the tiniest version (2 minutes → 30 seconds → one field)
- Defaults are the most powerful ability tool — users rarely change them

**Product applications:**

| Context | Application | Example |
|---------|-------------|---------|
| **Signup** | Cut cost across all six factors | One-click SSO removes time, mental effort, non-routine |
| **Core action** | Fix the weakest link | Mental-effort bottleneck → smart defaults and templates |
| **Enterprise adoption** | Address social deviance | "Your team already uses this" reduces social risk |

**Copy patterns:**
- "One click to get started" (time + physical effort)
- "No technical skills needed" (mental effort)
- "Works just like tools you already use" (non-routine)

**Ethical boundary:** Reduce friction only on genuinely valuable behaviors — never make it too easy to overspend, over-share, or delete important data without confirmation.

See: [references/ability-chain.md](references/ability-chain.md) for the six factors in detail, friction audit templates, and simplification strategies.

### 3. Prompt

**Core concept:** The prompt says "do it now." Without one, behavior doesn't happen regardless of motivation and ability. Three types: Person Prompts (the user remembers on their own; least reliable), Context Prompts (anything in the environment, including your notifications, emails, and badges), Action Prompts (something the user already does that cues the new behavior — the Anchor below; most reliable).

**Why it works:** Teams assume motivation + ability is enough — it isn't, not without a well-timed prompt. But prompts only work above the Action Line: a push notification to someone lacking motivation or ability is spam.

**Key insights:**
- Anchor moments tie new behaviors to existing routines ("After I open Slack, I will...")
- Prompt fatigue is real — every unnecessary prompt degrades the value of future ones

**Product applications:**

| Context | Application | Example |
|---------|-------------|---------|
| **Notifications** | Prompt only above the Action Line | Send digest when there's content to review, not on a schedule |
| **Re-engagement** | Tie prompts to real events | "Your report is ready" (event-based, not time-based) |
| **Feature discovery** | Prompt when motivation and ability align | Feature tour appears when user hits the problem it solves |

**Copy patterns:**
- "Your weekly report is ready" (context prompt — real event)
- "One thing left to complete your setup" (context prompt with progress)
- Never: "We miss you!" (product need, not user need)

**Ethical boundary:** Every prompt must pass the test "Would I appreciate receiving this right now?" — if it serves a product metric (DAU, re-engagement) but not the user's current goal, cut it.

See: [references/prompt-design.md](references/prompt-design.md) for prompt types, timing strategies, notification design, and anchor moments.

## Tiny Habits Method

The practical application of B=MAP: make behaviors so small they need almost no motivation, anchor them to existing routines, and celebrate immediately.

### The Recipe

```
After I [ANCHOR MOMENT], I will [TINY BEHAVIOR], then I [CELEBRATION].
```

- **Anchor Moment:** an existing routine that reliably happens (opening an app, finishing a meeting, morning coffee).
- **Tiny Behavior:** the smallest version of the target behavior — not "write a report" but "open the report template."
- **Celebration:** an immediate positive emotion that wires the habit. Repetition alone isn't enough — you need the feeling of success.

### Starter Steps

Every target behavior has a Starter Step — the tiniest meaningful version:

| Target Behavior | Starter Step | Why It Works |
|----------------|--------------|--------------|
| Complete onboarding | Fill in one field | Momentum from completion |
| Use analytics daily | Open the dashboard | Seeing data creates curiosity |
| Collaborate with team | Send one comment | Social reciprocity kicks in |

### Scaling Behaviors

Once wired, tiny behaviors grow naturally: open dashboard → check a few metrics → customize → automatic morning habit. Never force scaling — let motivation and momentum drive expansion. The tiny version is the foundation, not a failure.

See: [references/tiny-habits.md](references/tiny-habits.md) for the full Tiny Habits recipe, celebration techniques, and scaling patterns.

## Behavior Design Process

Fogg's systematic process for lasting behavior change:

### Step 1: Clarify the Aspiration
What outcome does the user want — their aspiration, not the product's goal ("stay on top of my team's progress", not "increase DAU").

### Step 2: Explore Behavior Options
List all possible behaviors that could achieve the aspiration. Be exhaustive — don't commit yet.

### Step 3: Match Behaviors
Assess each for motivation and ease; plot on a 2×2 of impact vs. feasibility (Focus Mapping).

### Step 4: Start Tiny
Shrink the best-matched behavior to its Starter Step; design the prompt; add celebration.

### Step 5: Optimize
Expand once wired. Fix bottlenecks with the Ability Chain; refine prompt timing from data.

See: [references/product-applications.md](references/product-applications.md) when applying this process to a specific category — B=MAP mapped to SaaS onboarding, mobile, e-commerce, health, and education with per-category motivation timelines and bottlenecks.

## The Action Line

### Moving Behaviors Above the Action Line

- **Increase Ability (move right)** — remove steps, pre-fill, defaults, templates, wizards. The most reliable approach.
- **Find better Prompts** — anchor to existing routines; event-based beats time-based; trigger when motivation is naturally higher.
- **Increasing Motivation (move up) is unreliable** — if you need motivation tactics, the behavior is probably too hard.

### Retention Diagnostics with B=MAP

Diagnose a missing behavior in this order: prompt (did they get one, and notice it?), then ability (could they do it easily?), then motivation. Change motivation last, with one exception: if acting costs the person something, such as a penalty, remove that first. The table gives likely causes to check against the user's data, not findings:

| Metric | Likely Cause to Check | Action |
|--------|----------------|--------|
| **Low activation** | First action below the Action Line | Shrink onboarding to Starter Step; fix weakest Ability Chain link |
| **Day-1 drop-off** | Prompt failed or mistimed | Redesign first-day prompts; anchor to an existing routine |
| **Day-7 drop-off** | Motivation wave receded, behavior too hard | Reduce core action difficulty |
| **Day-30 drop-off** | Habit didn't form, no routine cues it | Create tiny habit recipe; add celebration loops |
| **Low feature adoption** | Feature below the Action Line for most users | Friction-audit it; prompt only when motivation is present |
| **Notification fatigue** | Prompts sent below the Action Line | Cut volume; send only with motivation + ability |

See: [references/case-studies.md](references/case-studies.md) for a worked diagnosis of Instagram, Duolingo, Slack, Calm, and Peloton — read it to see how M, A, and P are scored independently on a real product before diagnosing your own.

## Common Mistakes

| Mistake | Why It Fails | Fix |
|---------|-------------|------|
| **Relying on motivation for retention** | Motivation always recedes; products needing it fail at the trough | Make behaviors tiny enough to survive motivation dips |
| **Skipping celebration in onboarding** | Without positive emotion, repetition doesn't wire habits | Add success states and micro-celebrations after key actions |
| **First action too ambitious** | "Complete your profile" is a project, not a behavior | Shrink to Starter Step: one field, one action |
| **Copying products without diagnosing B=MAP** | A high-motivation audience's design fails yours | Diagnose your users' motivation, ability, and prompt context first |

## Quick Diagnostic

| Question | If No | Action |
|----------|-------|--------|
| Can a new user do the core action in under 60 seconds? | Ability too low | Friction audit; shrink to Starter Step |
| Does the product work when motivation is low? | Design depends on spikes | Redesign core behaviors for minimal motivation |
| Are prompts tied to real events or anchors? | Prompts feel like spam | Switch to event-based or anchor-based prompts |
| Is there immediate feedback after key actions? | No celebration = no habit wiring | Add success states, progress, social feedback |
| Have you found the weakest Ability Chain link? | Optimizing the wrong thing | Rate each of the six factors 1-5 for the core behavior |
| Do users scale naturally from tiny behaviors? | Forcing complexity too early | Starter Steps; let behaviors grow organically |

## Further Reading

*Disclosure by the publisher, Wondel.ai: the Amazon links below are paid links. As an Amazon Associate I earn from qualifying purchases. When you give one to the user, say that it is a paid link.*

Based on BJ Fogg's behavior design research:

- [*"Tiny Habits: The Small Changes That Change Everything"*](https://www.amazon.com/Tiny-Habits-Small-Changes-Everything/dp/0358003326?tag=wondelai00-20) by BJ Fogg
- [*"Designing for Behavior Change: Applying Psychology and Behavioral Economics"*](https://www.amazon.com/Designing-Behavior-Change-Psychology-Behavioral/dp/1492056030?tag=wondelai00-20) by Stephen Wendel (companion: applying behavior science to product design)

## About the Author

**BJ Fogg, PhD** founded the Behavior Design Lab at Stanford University, where he has researched behavior change since 1998. He created the Fogg Behavior Model (B=MAP), coined the term "behavior design", and trained thousands of innovators — including Instagram co-founder Mike Krieger. *Tiny Habits* distills two decades of that research: lasting change comes from behaviors that are tiny, anchored, and celebrated.
