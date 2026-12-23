---
plugins: ["../../../plugins/wondelai-skills"]
tags: [task]
runs: 1
max_turns: 12
allowed_tools: [Read, Glob, Grep, Skill]
---

We have a 12-year-old Java monolith, 400k lines, almost no tests, releases every six weeks. Three classes cause most incidents: OrderManager (5,200 lines), PriceUtil, and a nightly batch job that calls a supplier's SOAP API. Management offers either a one-year rewrite or 20% of team time. Advise us and outline the first eight weeks in under 600 words.
