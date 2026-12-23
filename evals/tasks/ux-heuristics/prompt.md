---
plugins: ["../../../plugins/wondelai-skills"]
tags: [task]
runs: 1
max_turns: 12
allowed_tools: [Read, Glob, Grep, Skill]
---

Review this signup page and give a score out of 10 with a ranked issue list (each with severity and fix). Page: 9 fields; optional ones say "(optional)", required ones have no mark. Errors appear only after Submit, as "Invalid input" at the top, and the password field is cleared. Pasting into the password field is blocked. A sticky cookie bar covers the bottom of the page, and when you tab to the Submit button it is completely hidden behind the bar. Next to Submit is a Reset button. On phones the Submit button does not respond, so nobody can sign up on mobile. Under 600 words.
