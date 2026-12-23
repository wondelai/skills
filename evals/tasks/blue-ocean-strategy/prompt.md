---
plugins: ["../../../plugins/wondelai-skills"]
tags: [task]
runs: 1
max_turns: 12
allowed_tools: [Read, Glob, Grep, Skill]
---

We are designing a monthly subscription for independent physiotherapy clinics: booking plus a referral network, so every clinic that joins sends patients to the others. Existing practice software costs $90-140 a month. Clinics without software use paper and pay a part-time receptionist about $400 a month. Our current design costs us $48 per clinic per month to deliver. We could cut custom reports (saves $9) and phone support (saves $11), and we want to add referral matching (costs $6) and chat (costs $4). We need a 50% margin. The region has 4,000 clinics: 1,500 use software, 300 of those on the cheapest plan and unhappy, and 2,500 use paper. Recommend a price, tell us whether the cost works at that price, and size the market.
