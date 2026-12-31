---
name: hooked-ux
description: 'Load before you design a habit loop, plan notifications, streaks, feeds or rewards, or judge if they are manipulative, even with all the facts given. Use for "they only come back if reminded" or "is this manipulative". Users quit in signup or first days: improve-retention.'
license: MIT
metadata:
  author: wondelai
  version: "1.7.1"
---

# Hook Model Framework

Framework for building habit-forming products. Habits are not created — they are built through successive cycles through the Hook.

## Core Principle

**The Hook Model** = a four-phase loop that connects the user's problem to your solution frequently enough to form a habit, moving usage from deliberate to automatic.

```
Trigger → Action → Variable Reward → Investment
    ↑                                      │
    └──────────────────────────────────────┘
```

## Working a Case

The four phases are an order to think in, not an outline for the reply. Answer the parts requested, in that order, and explain the name of a phase if you use one.

1. **Set the length first.** With a word limit, plan for about 85% of it (425 words for a limit of 500), with tables, drafts and notes to the sender inside it. You can't count while you write, so plan in blocks: a table row is about 10 words, a bullet 20, a short paragraph 40. Add the blocks up before writing and drop whole blocks until they fit. First to go: a second quote or figure for the same point, optional features, and long reasons for what you will not build. Never state a word count in the reply.
2. **Separate activity from outcome.** Opens, taps, minutes and streaks are activity. The outcome is what the user came to get done. Work out both per person over the same period, and split prompted visits from unprompted ones. If the sender reads activity as habit or success, correct it in the first lines with their own figures.
3. **Look behind the average.** Take the heaviest users out and rework the figure for everyone else. If the finding still holds, say that limiting the heaviest users will not fix the problem. Judge every group you compare by outcome as well as by activity.
4. **Claim only what the comparison allows.** Groups picked at random can show cause. Before and after, or groups that formed by themselves, show only that two things went together. A feature used by a small, self-chosen group will probably do worse when everyone gets it, and an action after a tap may have happened anyway. Say so where you recommend it.
5. **Size the need before judging a frequency goal.** Work out how often the need arises per person, then the largest share of users who could have a reason to come on an average day. If the goal is above that, replace it with a share of real needs met. Build a new target from its steps, keep each step near the best level already seen, and call it a target, not a forecast.
6. **Ask whether the reward should exist.** If nothing shows that points, bonuses or chance improved the outcome, drop them, even if people enjoy them. Let a useful answer or visible progress be the reason to return. Popularity and money already spent are no reason to keep a mechanic.
7. **Try to break each new rule.** Find the cheapest way to earn credit without the useful behavior, and see what happens to an honest user who has a bad week. Check that the system can see what the rule needs. If the product ranks content, rank by the share of people it helped, with a minimum number of tries, not by raw or net counts, which favor whatever is old and much seen. On the day rules change, nobody should find less than they had the day before, including anything they paid for.
8. **Fit the team and the date.** Choose the version with the fewest new settings, detectors and schedules, and decide on it instead of offering extras. If the material gives a team and a number of weeks and asks for something to build, add the build order in three or four short lines and name what gets cut first.
9. **Walk through an ordinary user.** Start with someone who lacks the setup the plan depends on. Show how they get it at a moment they already reach, not by doing something users have told you they don't do. Each visit leaves something the next visit visibly uses. Every screen or feature in the story is in the list of changes, and its sample figures add up. End with a visit nobody prompted, and name the step you are least sure of.
10. **Put past harm right.** Anything dangerous, false or unfair stops today, not at the release. Check what is already in the product, not only what gets added. Contact everyone who may have been affected, not only those who complained or the account that pays. Give back all they lost, and show how you worked out the amount.
11. **Make the test able to fail.** Use a comparison group running at the same time, since seasons move numbers too. Give both groups any change that only makes recording easier, so it can't produce the win. Pick a main number the plan acts on directly and that does not rise just because you send more. Count it exactly as today's value was counted, or say today's value must be worked out again. Set the stop line close to the comparison group, not halfway to the bad result, but wide enough that chance alone won't cross it. Call it your judgment and ask for a check that the groups are large enough. Add an early check, who holds the data, and what happens if it fails. "No worse" is not enough to expand. Warn which headline number will fall at first.

Before sending, check:
- Every figure, quote, limit, date and odd remark in the material is used, answered or left out on purpose.
- Nothing rejected in one part returns in another, and whatever one part keeps does appear in the next. Reminders carry no pressure, guilt or threat of loss.
- Text to be sent is true at the moment of sending. List what must be done first. Fill sample alerts with realistic values marked as examples, and keep placeholders for real names and contact details you were not given.
- Anything nobody has confirmed has a fallback, and the plan still offers something useful on day one, before any history exists.
- Add up the blocks again. If the draft is near the limit, cut a whole block rather than trimming words.

## Scoring

**Goal: 10/10.** When reviewing or creating product engagement mechanics, score the loop by the four Quick Diagnostic rows (internal trigger, dead-simple action, variable reward, investment loads next trigger): each row earns 2 (fully satisfied), 1 (partial), or 0 (absent), then `score = round(total / 8 × 10)`. Then apply the ethics gate: if the Manipulation Matrix places the product as Dealer (or it hits any "When NOT to Use" condition), cap the score at 3 regardless of mechanics. Bands: 9-10 = complete loop, internal trigger identified, ethics clear; 7-8 = two rows partial, or one missing and the rest full; 5-6 = loop runs but leans on external triggers or predictable rewards; <=4 = broken loop or extractive design. When the user asked for a score, a rating or an audit, state the current score and the specific diagnostic rows blocking 10/10, in plain words. For any other request, use the score to check your own work.

## The Four Phases

### 1. Trigger

**Core concept:** The actuator of behavior. Triggers are external (environment-driven: notifications, emails, ads) or internal (emotion-driven) — and the goal is to migrate users from external to internal triggers.

**Why it works:** Every habit starts with a cue. External triggers get users started, but internal triggers — boredom, loneliness, uncertainty, FOMO — drive unprompted usage because the emotion itself fires before any reminder can.

**Key insights:**
- Map your product to the specific negative emotion it resolves (boredom, loneliness, confusion, FOMO)
- Effective external triggers are well-timed, actionable, and lead to the simplest possible next action
- If users still need external prompts after about two months of regular use, suspect that no internal trigger has formed (one study put habit formation at roughly 66 days, range 18-254)

**Product applications:**

| Context | Application | Example |
|---------|-------------|---------|
| **Onboarding** | External triggers establish the first loop | Welcome email with one clear action |
| **Retention** | Map product to internal emotional trigger | Instagram resolves boredom; Google resolves confusion |
| **Re-engagement** | External triggers bridge gaps until habit forms | Push: "Your friend just posted a photo" |

**Copy patterns:**
- "3 teammates replied while you were away" (names a real event)
- "Your friend just..." (social trigger bridging to internal)
- "Pick up where you left off" (routine trigger)

**Ethical boundary:** Don't build triggers that fire on vulnerable emotional states (depression, addiction, grief) — those users can't exercise the autonomy the loop assumes.

See [references/triggers.md](references/triggers.md) when mapping triggers — the emotion-to-product mapping exercise and the external-to-internal transition plan.

### 2. Action

**Core concept:** The simplest behavior done in anticipation of a reward, guided by the Fogg Behavior Model: Behavior = Motivation + Ability + Trigger, all converging at the same moment.

**Why it works:** Increasing motivation is hard and unreliable; reducing friction (increasing ability) is easier and more effective. Every extra step, field, or decision is a drop-off point.

**Key insights:**
- Six elements of simplicity: time, money, physical effort, brain cycles, social deviance, non-routine
- The action is the simplest behavior in anticipation of reward — not the full task
- Hick's Law: more choices = slower decisions; reduce options to increase action rate

**Product applications:**

| Context | Application | Example |
|---------|-------------|---------|
| **Signup flow** | Minimize fields and steps | One-click Google/Apple sign-in |
| **Core action** | Completable in seconds | Twitter: type 280 characters and post |
| **Progressive disclosure** | Ask for more only after initial reward | Duolingo: play first, create account later |

**Copy patterns:**
- "Just one tap to..." (emphasizes simplicity)
- "No credit card required" (money/risk simplicity)
- Buttons should be verbs: "Post", "Save", "Share" — not "Submit" or "Continue"

**Ethical boundary:** When you simplify an action, don't strip the cost or consequence with it — a one-tap purchase must still surface the price and the commitment.

See [references/product-applications.md](references/product-applications.md) when adapting the loop to your context — action and investment patterns for B2B SaaS, e-commerce, health, and productivity tools.

### 3. Variable Reward

**Core concept:** The phase that keeps users coming back. A reward the user fully expects stops pulling, so each visit should bring something new. In a product people use to get something done, that is a fresh answer, a reply or their own progress, not chance.

**Why it works:** Dopamine neurons signal the gap between the reward expected and the reward received; uncertain rewards keep that gap open — the slot machine effect. Three reward types — tribe (social), hunt (resources), self (mastery) — tap fundamental human drives.

**Key insights:**
- Tribe = social validation; Hunt = search for resources/information; Self = personal mastery
- Finite variability eventually becomes predictable. Look for variation that does not run out, such as other people or the user's changing situation. Add random bonuses only if a test shows they improve the user's outcome
- Autonomy is critical: users must feel in control; forced engagement backfires

**Product applications:**

| Context | Application | Example |
|---------|-------------|---------|
| **Social features (Tribe)** | Variable social validation | Instagram likes — you never know how many |
| **Content feeds (Hunt)** | Unpredictable resource stream | Algorithmically varied feed that ends ("You're all caught up") |
| **Gamification (Self)** | Accomplishment with variable difficulty | A chess app whose puzzles get harder as you improve |

**Copy patterns:**
- "See what's new" (implies variability)
- "3 people responded to your post" (tribe reward, variable quantity)

**Ethical boundary:** If users consistently feel worse after engaging (regret, time loss, anxiety), the reward system is extractive — avoid infinite scroll without natural stopping points.

See [references/rewards.md](references/rewards.md) when designing a reward — tribe/hunt/self patterns, the four reinforcement schedules, and reward timing. For the dopamine prediction-error mechanism behind variable rewards, see [references/neuroscience-foundations.md](references/neuroscience-foundations.md).

### 4. Investment

**Core concept:** Users invest something — time, data, effort, social capital, money — that improves the product for next use, raises switching costs, and loads the next trigger.

**Why it works:** People value what they put effort into (the IKEA effect). Investment is not about immediate reward — it improves the next cycle, creating a self-reinforcing loop.

**Key insights:**
- Investment should come after reward, not before — users invest when they feel good
- Each investment should load the next trigger (posting content triggers reply notifications)
- Small investments compound: preferences → better recommendations → more usage; stored value grows over time

**Product applications:**

| Context | Application | Example |
|---------|-------------|---------|
| **Data investment** | History improves personalization | Spotify: more listening = better recommendations |
| **Content investment** | User-created content they won't abandon | Instagram posts, Notion documents |
| **Reputation/social investment** | Social capital that exists only on-platform | Airbnb host ratings, LinkedIn network |

**Copy patterns:**
- "Complete your profile to get better matches" (investment → future value)
- "The more you use it, the smarter it gets" (compound investment)
- "Invite your team to collaborate" (social investment)

**Ethical boundary:** Investment should genuinely improve the experience — never trap users with artificial switching costs or impossible data export; make staying the better choice through real value.

## The Habit Zone

Two axes determine if a product can become a habit:

| | Low Frequency | High Frequency |
|--|---------------|----------------|
| **High Perceived Value** | Viable product (needs ads/marketing) | **HABIT ZONE** |
| **Low Perceived Value** | Failure | Weak: enough repetition can still form a habit, but a better alternative displaces it easily |

Ask: how often do users need to engage, what's the perceived value of each engagement, and is frequency high enough to form automatic behavior?

## Habit Testing

The 5% rule: when at least 5% of users show unprompted, habitual usage, a habit may be forming. It is a rule of thumb for when to start studying those users, not proof of a healthy product.

**Three questions:**
1. **Who are the habitual users?** Which users engage most frequently, and what do they share?
2. **What are they doing?** Identify the "Habit Path" — the action sequence that separates power users from casual users.
3. **Why are they doing it?** What internal trigger and emotion precede usage?

See [references/habit-testing.md](references/habit-testing.md) when running the test — cohort analysis, finding the Habit Path, and confirming the 5% threshold. For worked teardowns of these loops in real products (Instagram, Slack, Duolingo, Pinterest, and failures), see [references/case-studies.md](references/case-studies.md).

## The Manipulation Matrix

Framework for evaluating the ethics of habit-forming products:

|  | **Maker Uses Product** | **Maker Doesn't Use** |
|--|------------------------|----------------------|
| **Materially Improves User's Life** | **Facilitator** | **Peddler** |
| **Doesn't Improve Life** | **Entertainer** | **Dealer** |

Ask: would I use this myself? Does it genuinely help users achieve their goals? Am I exploiting vulnerabilities or serving needs?

### When NOT to Use the Hook Model

- You're a Dealer: the product doesn't improve lives and you wouldn't use it yourself (honest entertainment is an Entertainer and passes)
- You're targeting vulnerable populations (children, addiction-prone users)
- The business model depends on user regret
- Engagement conflicts with user wellbeing

See [references/ethical-boundaries.md](references/ethical-boundaries.md) when the Manipulation Matrix flags a concern — dark-pattern catalog and how to protect vulnerable users.

### Regulatory Context

Engagement mechanics are now regulated directly: addictive design such as infinite scroll (EU Digital Services Act), algorithmic feeds for minors (New York, California), children's data (COPPA), and hard cancellation (FTC). See the dated list in [references/ethical-boundaries.md](references/ethical-boundaries.md) and check current status before relying on it.

## Onboarding Audit Checklist

Optimizing onboarding for habit formation:

### First Trigger
- [ ] First action obvious and easy; right external trigger for this user
- [ ] Value proposition clear before asking for investment

### First Action
- [ ] Core action completable in under 60 seconds, friction removed
- [ ] UI familiar (no new learning required)

### First Reward
- [ ] Immediate feedback that is useful on its own
- [ ] Reward connects to an internal trigger

### First Investment
- [ ] Investment asked after reward (not before), small but meaningful
- [ ] Investment loads the next trigger

### Loop Completion
- [ ] Clear path back to the trigger; external triggers sent at appropriate times
- [ ] Progression through the Hook is measured

## Common Mistakes

| Mistake | Why It Fails | Fix |
|---------|-------------|------|
| **Relying on external triggers indefinitely** | You're renting attention, not building habits | Map product to an emotion; cut external triggers step by step as unprompted sessions rise |
| **Making the core action too complex** | Users drop off before the reward | Simplify to minimum viable action; apply the six ability factors |
| **Using predictable rewards** | The response fades once the reward is expected | Bring something new and useful each visit; do not bolt on chance |
| **Asking for investment before reward** | Users haven't received value yet | Sequence: trigger, action, reward, THEN investment |
| **Ignoring the ethics of your hook** | User regret, backlash, regulatory risk | Use the Manipulation Matrix; be a Facilitator, not a Dealer |

## Quick Diagnostic

Audit any product feature:

| Question | If No | Action |
|----------|-------|--------|
| What's the internal trigger? | Users need reminders to use it | Research user emotions |
| Is the action dead simple? | Users start but don't complete | Remove friction |
| Is the reward variable? | Users get bored | Give each visit a new, useful answer or visible progress |
| Does investment load next trigger? | Users don't return | Connect investment to triggers |

## Further Reading

*Disclosure by the publisher, Wondel.ai: the Amazon links below are paid links. As an Amazon Associate I earn from qualifying purchases. When you give one to the user, say that it is a paid link.*

Based on the Hook Model developed by Nir Eyal:

- [*"Hooked: How to Build Habit-Forming Products"*](https://www.amazon.com/Hooked-How-Build-Habit-Forming-Products/dp/1591847788?tag=wondelai00-20) by Nir Eyal
- [*"Indistractable: How to Control Your Attention and Choose Your Life"*](https://www.amazon.com/Indistractable-Control-Your-Attention-Choose/dp/194883653X?tag=wondelai00-20) by Nir Eyal (companion: resisting unwanted habits and building focus)

## About the Author

**Nir Eyal** taught at Stanford Graduate School of Business and the Hasso Plattner Institute of Design, after working in the gaming and advertising industries where he saw habit psychology firsthand. *Hooked* distills that research into a framework used by product teams from startups to Fortune 500s; his follow-up *Indistractable* addresses resisting the same triggers.
