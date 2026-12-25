# Wondel.ai Systems Architecture

Design systems that keep working when traffic grows and parts fail. Estimate load, choose a database, keep business rules separate from the framework, stop one slow service from taking down the rest, speed up page loads, and decide which team owns each service. 6 skills, including Designing Data-Intensive Applications and Release It!

## Try it

- Design a notification service for 5 million users and show the load estimates.
- One slow payment provider took down our whole checkout. How do we prevent it?
- Postgres or DynamoDB for an order history with 200 writes a second?

## Install

In Claude Code:

```text
/plugin install systems-architecture --marketplace wondelai/skills
```

Other tools: [installation guide](https://github.com/wondelai/skills#installation).

## Skills

The assistant loads a skill by itself when your request matches it. You can also ask for one by name.

| Skill | What it is for |
| - | - |
| [clean-architecture](https://skills.wondel.ai/skills/clean-architecture/) | The Dependency Rule: dependencies point inward from frameworks to entities |
| [ddia-systems](https://skills.wondel.ai/skills/ddia-systems/) | Data system design: storage engines, replication, partitioning, consistency |
| [high-perf-browser](https://skills.wondel.ai/skills/high-perf-browser/) | Web performance: network protocols, resource loading, browser rendering |
| [release-it](https://skills.wondel.ai/skills/release-it/) | Production-ready systems: circuit breakers, bulkheads, timeouts, retry logic |
| [system-design](https://skills.wondel.ai/skills/system-design/) | Scalable distributed systems: load balancing, caching, database scaling |
| [team-topologies](https://skills.wondel.ai/skills/team-topologies/) | Four team types, three interaction modes, Conway's law, team cognitive load |

## What it runs and sends

Nothing. The plugin contains Markdown instructions only: no hooks, no MCP servers, no executables, no accounts and no telemetry.

## Support and license

Questions and problems: [GitHub issues](https://github.com/wondelai/skills/issues). MIT license. The skills summarize and apply ideas from published books and guides. Wondel.ai is independent of their authors and publishers, and none of them endorses these skills.
