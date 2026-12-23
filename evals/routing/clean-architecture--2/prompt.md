---
plugins: ["../../../plugins/wondelai-skills"]
tags: [routing, should-fire]
runs: 1
max_turns: 1
allowed_tools: [Skill]
---

To check one discount rule in our Rails app I have to boot everything plus a database, 40 seconds per run. The rule sits in an ActiveRecord callback. Where should it live instead?
