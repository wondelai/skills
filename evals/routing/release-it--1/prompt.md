---
plugins: ["../../../plugins/wondelai-skills"]
tags: [routing, should-fire]
runs: 1
max_turns: 1
allowed_tools: [Skill]
---

What should I put around calls to our payment provider so that when they're slow our checkout doesn't go down with them? Node backend, about 50 requests a second.
