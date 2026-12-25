# Wondel.ai Code Craftsmanship

Leave code easier to change than you found it. Review a pull request, refactor in small safe steps, add tests to legacy code, simplify modules and APIs, model business rules, write docs developers can follow, and audit AGENTS.md or CLAUDE.md for AI coding agents. 8 skills, including Clean Code and Refactoring.

## Try it

- Review this pull request for readability and hidden coupling.
- This 900-line class has no tests. Plan the first safe refactoring.
- Rewrite our README so a new developer is running the project in ten minutes.

## Install

In Claude Code:

```text
/plugin install code-craftsmanship --marketplace wondelai/skills
```

Other tools: [installation guide](https://github.com/wondelai/skills#installation).

## Skills

The assistant loads a skill by itself when your request matches it. You can also ask for one by name.

| Skill | What it is for |
| - | - |
| [clean-code](https://skills.wondel.ai/skills/clean-code/) | Readable, maintainable code through naming, small functions, and clean error handling |
| [domain-driven-design](https://skills.wondel.ai/skills/domain-driven-design/) | Model software around business domains with bounded contexts and aggregates |
| [harness-audit](https://skills.wondel.ai/skills/harness-audit/) | Audit and harden a repo's AI coding agent harness across the 6 Factory Stations and Autonomy Ladder (L0–L5) |
| [pragmatic-programmer](https://skills.wondel.ai/skills/pragmatic-programmer/) | Meta-principles: DRY, orthogonality, tracer bullets, design by contract |
| [refactoring-patterns](https://skills.wondel.ai/skills/refactoring-patterns/) | Named refactoring transformations to improve code structure safely |
| [software-design-philosophy](https://skills.wondel.ai/skills/software-design-philosophy/) | Managing complexity through deep modules and information hiding |
| [technical-documentation](https://skills.wondel.ai/skills/technical-documentation/) | Audit, write, and improve developer docs: reader fit, procedures, code samples, API reference, changelogs |
| [working-with-legacy-code](https://skills.wondel.ai/skills/working-with-legacy-code/) | Safely change untested code: seams, characterization tests, sprout/wrap, dependency breaking |

## What it runs and sends

Nothing. The plugin contains Markdown instructions only: no hooks, no MCP servers, no executables, no accounts and no telemetry. The `harness-audit` skill can suggest an optional open-source command-line scanner, [@wondelai/harness-audit](https://github.com/wondelai/harness-audit), which runs locally; the skill also works without it.

## Support and license

Questions and problems: [GitHub issues](https://github.com/wondelai/skills/issues). MIT license. The skills summarize and apply ideas from published books and guides. Wondel.ai is independent of their authors and publishers, and none of them endorses these skills.
