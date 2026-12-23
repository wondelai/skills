---
plugins: ["../../../plugins/wondelai-skills"]
tags: [routing, should-fire]
runs: 1
max_turns: 1
allowed_tools: [Skill]
---

Adding one field to a customer means touching 9 files, and each layer just hands the value to the next one. Nothing is broken, it's just exhausting. How should I think about redesigning this?
