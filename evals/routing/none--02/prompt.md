---
plugins: ["../../../plugins/wondelai-skills"]
tags: [routing, should-not-fire]
runs: 1
max_turns: 1
allowed_tools: [Skill]
---

Write a SQL query for the 10 customers with the highest total order value in 2025. Tables: customers(id, name), orders(id, customer_id, total, created_at).
