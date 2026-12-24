# Skill evals

Two suites and one comparison. The suites are for `claude plugin eval` (Claude Code 2.1.269 or later) and load the generated bundle in `plugins/wondelai-skills`, so run `scripts/sync-ide-skills.sh` first.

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

## Comparison: with the skill and without it

`compare/` measures how much a skill improves long, difficult answers. Each skill has four requests in `compare/tasks/<slug>.json`: 530 to 780 words of raw material, traps included, with grader notes. `compare.py` has Claude answer each one three times with the skill and three times without it, then Claude Opus 5.6, GPT-6.3 Astra and Gemini 4 Neon score all six answers blind, from 0 to 100 on five criteria.

```bash
python3 evals/compare/compare.py negotiation

# and write the result where the skill's page on skills.wondel.ai reads it
python3 evals/compare/compare.py negotiation --export ../skills-landing/src/content/examples
```

It needs the `claude`, `codex` and `agy` command-line tools, signed in. One skill takes 10 to 15 minutes.

How to read the scores:

- Two answers to the same request differ by a few points on their own, so a lead under two points on one request is a tie. A first run with a big lead usually shrinks on the second.
- The skills were revised against these requests in December 2026, so the published leads flatter them. `compare/unseen/` holds four requests for each of ten skills picked at random, written afterwards and never used for revising. On those (`--tasks evals/compare/unseen --runs 2`, 24 December 2026) the average lead was 1.7 points against 4.1 on the published requests of the same ten skills, and the skill side scored higher on 29 of 40. Keep it that way: don't revise a skill against them.
- The run names the skill in the request, so it always loads. Whether it loads by itself is what `routing/` measures.

## Notes

Always pass `--judge-model`: the default judge is Haiku. A full routing run costs about $16 at list price and a full task run with the built-in judge about $95.

Do not tune descriptions on the `routing/` prompts. They were written without sight of the descriptions, and they stop being a fair test once someone edits a description to pass them. Write new prompts for tuning and use these only to compare versions.

Keep suites here. `scripts/generate-plugins.sh` deletes and rebuilds `plugins/`, and files inside a skill folder ship to users.
