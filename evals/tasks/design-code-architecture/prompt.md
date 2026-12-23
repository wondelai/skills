---
plugins: ["../../../plugins/wondelai-skills"]
tags: [task]
runs: 1
max_turns: 12
allowed_tools: [Read, Glob, Grep, Skill]
---

I am building a ticket-sales app alone, over about two weekends: events, a fixed number of seats, card payment through Stripe, confirmation emails. Expected load is a few hundred orders in the first month. Stack: Next.js and Postgres. Give me the architecture decisions to make now and the ones to leave out, in under 600 words.
