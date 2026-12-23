---
plugins: ["../../../plugins/wondelai-skills"]
tags: [task]
runs: 1
max_turns: 12
allowed_tools: [Read, Glob, Grep, Skill]
---

Our orders API handles 60 requests per second at peak. Mean latency is 4.2 s, of which 3.4 s is spent waiting in the queue and 0.8 s doing work; queries take 0.05 s of that work. The server has 32 worker threads, the Postgres pool has 20 connections on an 8-core database. A colleague wants to raise the pool to 250 connections. What do you advise, and in what order do we fix this? Under 600 words.
