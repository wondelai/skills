---
plugins: ["../../../plugins/wondelai-skills"]
tags: [task]
runs: 1
max_turns: 12
allowed_tools: [Read, Glob, Grep, Skill]
---

Review this setup for our coding agents and say how much autonomy we can give them. Root has AGENTS.md (120 lines) and CLAUDE.md (90 lines, its own copy of the rules, no import). .claude/settings.json denies "Bash(npm run deploy:*)"; our scripts are deploy:staging and deploy:prod. A Stop hook runs `npm test | tail -n 40`. Tests exist and pass locally. There is no CI. No secrets are committed. Under 600 words.
