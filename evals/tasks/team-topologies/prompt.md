---
plugins: ["../../../plugins/wondelai-skills"]
tags: [task]
runs: 1
max_turns: 12
allowed_tools: [Read, Glob, Grep, Skill]
---

We have three teams of 7-8 engineers and six areas of software:
- Fraud detection: new, nobody knows yet what works, lots of experiments
- Payments: hard but well understood
- Ledger: hard but well understood
- Notifications: simple
- Help center: simple
- Admin panel: simple

Today:
- Team Red owns payments and ledger. Always late, on-call is exhausting.
- Team Blue owns fraud detection and notifications. Fraud experiments keep slipping because notification requests come in every day.
- Team Green owns the help center and the admin panel, and has free time.

Fraud needs live payment data that only the payments code can provide, and nobody has defined how. My boss wants to add three people to Team Red. Budget is the same either way.

Propose who owns what, how the teams should work together during the change, and what to answer my boss. Keep it under 600 words.
