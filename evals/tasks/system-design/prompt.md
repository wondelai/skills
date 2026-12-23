---
plugins: ["../../../plugins/wondelai-skills"]
tags: [task]
runs: 1
max_turns: 12
allowed_tools: [Read, Glob, Grep, Skill]
---

I run a booking tool for hair salons: 400 salons, about 6,000 bookings a day, around 30 page views per booking, one app server and one PostgreSQL database (12 GB, 8% CPU). A consultant proposes Redis, Kafka, four database shards using hash(salon_id) % 4, and a Snowflake ID service so that IDs sort by time. The target is 99.9% availability. Tell me what to build now, what to leave out, and when to revisit. Show your numbers.
