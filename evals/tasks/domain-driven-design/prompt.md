---
plugins: ["../../../plugins/wondelai-skills"]
tags: [task]
runs: 1
max_turns: 12
allowed_tools: [Read, Glob, Grep, Skill]
---

Help me model a hotel booking system. Rules from the hotel manager: a room can never have two overlapping reservations; a guest can have a negative balance when we refund a deposit; loyalty points are added after a completed stay and may arrive a few minutes late; room rates depend on season, contract and guest type; we use an external channel manager API whose terms do not match ours. Propose the main objects, say which rules must hold immediately and which can wait, show how you prevent double bookings when two requests arrive at the same moment, and say where the rate calculation lives. Short pseudocode is fine.
