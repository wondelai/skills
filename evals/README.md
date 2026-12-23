# Skill evals

Two suites for `claude plugin eval` (Claude Code 2.1.269 or later). They load the generated bundle in `plugins/wondelai-skills`, so run `scripts/sync-ide-skills.sh` first.

| Suite | Cases | What it checks |
|---|---|---|
| `routing/` | 154 | Whether the right skill loads: 134 prompts that should load one, 20 that should load none. No judge, one turn each, so every run reports "Reached maximum number of turns"; that is expected |
| `tasks/` | 67 | Whether the reply meets six or seven stated requirements, with the skills and without them |

```bash
# routing, after any change to a description
claude plugin eval . --tag routing --ablation none -j 8 --trust-plugin --no-publish --model claude-opus-5-6 --judge-model claude-opus-5-6

# one skill's task, with and without the skills
claude plugin eval . --tag task --case '*negotiation*' --ablation with-without --trust-plugin --no-publish --model claude-opus-5-6 --judge-model claude-opus-5-6
```

Always pass `--judge-model`: the default judge is Haiku. A full routing run costs about $16 at list price and a full task run with the built-in judge about $95.

Do not tune descriptions on the `routing/` prompts. They were written without sight of the descriptions, and they stop being a fair test once someone edits a description to pass them. Write new prompts for tuning and use these only to compare versions.

Keep suites here. `scripts/generate-plugins.sh` deletes and rebuilds `plugins/`, and files inside a skill folder ship to users.
