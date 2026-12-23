---
plugins: ["../../../plugins/wondelai-skills"]
tags: [task]
runs: 1
max_turns: 12
allowed_tools: [Read, Glob, Grep, Skill]
---

Review this production setup for a shop API (20 pods, about 3,000 requests per minute to the payment provider, normally 0.5% errors). Say what will go wrong and give corrected settings.

- Kubernetes readiness AND liveness probes both call /health, which checks PostgreSQL, Redis and the payment API and returns 503 if any is down.
- Circuit breaker on the payment API: opens after 5 failures in 60 seconds.
- The mobile app retries 3 times, the API gateway retries 3 times and the shop API retries 3 times. No backoff.
- Tracing: 5% of requests sampled at the start of the request; the team wants every failed request traced.
- Alert: page when CPU is above 80%.
