---
plugins: ["../../../plugins/wondelai-skills"]
tags: [routing, should-fire]
runs: 1
max_turns: 1
allowed_tools: [Skill]
---

Last Friday a shipping-rate API started answering in 30 seconds instead of 200 ms, and within five minutes our whole shop was dead, even pages that don't use it. How do I make sure that can't happen again?
