---
plugins: ["../../../plugins/wondelai-skills"]
tags: [routing, should-fire]
runs: 1
max_turns: 1
allowed_tools: [Skill]
---

The same switch on account type is copied in 7 places in our C# project and we're adding a sixth type next week. Test coverage is good. What's the safest order of small changes to get rid of it?
