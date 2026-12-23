---
plugins: ["../../../plugins/wondelai-skills"]
tags: [routing, should-fire]
runs: 1
max_turns: 1
allowed_tools: [Skill]
---

Two customers occasionally manage to buy the last ticket at the same moment. We check stock and then insert the order, all inside one MySQL transaction, so I don't understand how it happens.
