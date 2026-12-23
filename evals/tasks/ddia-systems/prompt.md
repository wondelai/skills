---
plugins: ["../../../plugins/wondelai-skills"]
tags: [task]
runs: 1
max_turns: 12
allowed_tools: [Read, Glob, Grep, Skill]
---

Review these four decisions for an online shop (PostgreSQL 16 with default settings, 3 app servers) and say which are safe, which are not, and what to change. Show SQL where useful.

1) Stock: the app runs SELECT stock FROM items WHERE id=7, checks that it is above 0, then runs UPDATE items SET stock = <value read minus 1> WHERE id=7, all inside BEGIN...COMMIT.
2) A nightly job takes a Redis lock with a 30-second expiry so that only one server writes the settlement file to object storage. The job sometimes pauses for a minute.
3) Order changes go from PostgreSQL to a search index through Debezium. The consumer runs a script that increments a sales counter for each event.
4) For a second region, the team wants CockroachDB because it is 'multi-leader, so both regions can write without coordination'.
