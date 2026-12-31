---
name: ddia-systems
description: 'Load before you choose a database, split a huge table, sync data between systems, fix stale reads and double bookings or review a data design, even if the user gives all the facts. Use for "which database should I use" or "SQL or NoSQL". Sizing the whole architecture: system-design.'
license: MIT
metadata:
  author: wondelai
  version: "1.6.1"
---

# Designing Data-Intensive Applications Framework

A principled approach to building reliable, scalable, and maintainable data systems. Apply these principles when choosing databases, designing schemas, architecting distributed systems, or reasoning about consistency and fault tolerance.

## Core Principle

**Data outlives code.** Applications are rewritten and frameworks come and go, but data persists for decades -- prioritize the long-term correctness, durability, and evolvability of the data layer. Most applications are data-intensive, not compute-intensive: the hard problems are data volume, complexity, and rate of change, and explicit consistency/availability/latency trade-offs separate robust systems from fragile ones.

## Working a Case

For a real situation, think in this order. Keep the user's own structure and words, and add no section just to show a check.

1. **Set the length first.** Plan the reply at about 85% of the user's limit, with tables, headings and drafts included unless the user excludes them. A draft with its own limit includes its subject line and signature. Decide what to leave out before writing: cut explanations of mechanism, never an action, a date, an owner or a correction.
2. **Recompute the user's figures from the raw material.** Test them against a second source, such as growth so far or a row count. Say openly which belief was wrong and what shows it. When two stores disagree, compare record by record: errors in opposite directions cancel in a total, so give the size of each and the sum without cancelling.
3. **Replay every write path.** Walk each bad record through the code or timeline, including manual fixes, bulk loads, scheduled jobs and direct edits. Expect several causes. Call a cause proven only if the material proves it. Otherwise call it likely and name the check that would settle it.
4. **Find who already relied on wrong data.** Name the people who saw a stale or false state, what they may dispute, and what to tell them. Name earlier periods and figures already sent out that share the fault.
5. **Stop the harm today, with what exists today.** Give a stopgap for each fault that is still doing damage, and do not let it run until the new design ships. The stopgap must not depend on equipment, a supplier or an approval that has not arrived. Copy all evidence before anything is deleted, merged or rebuilt.
6. **Choose the design by its deciding number.** Judge load at the busiest moment on the busiest node, not on the daily average. Put each guarantee where every writer must pass it, usually a constraint in the database. Reject an option with the one fact that rules it out.
7. **Break your own design on paper.** Crash it between any two steps, repeat a request, deliver an old change after a newer one, wake a paused process. For each function, ask what it does to a record that is missing, cancelled, expired or already done, and what it leaves behind when an outside call fails. Recheck the condition in the final write itself. In a rebuild, note the log position before copying and give every copied row a version, so a late change cannot overwrite it.
8. **Order the plan by dependency.** Rehearse on a copy before touching production. Prove peak load, failover and restore before the switch, not after. Get a supplier's written answer before paying for a feature the design needs, and finish the checks before sending a figure that rests on them. If something must be ordered before approval, say that it is a commitment and who can make it.

Before sending, check:

- Does each risky step have a go or no-go date and a fallback, and does the fallback avoid bringing the old fault back?
- Does each alarm fire while there is still time to act? Compare how long the log or queue keeps changes with the longest stretch when nobody is watching. Monitoring must cover edits and deletions as well as new records, and must recheck recent changes later instead of skipping them.
- Does the cost include running old and new side by side, and does the reply say how much growth the design can take? If a stopgap breaks the user's own safety margin, say so.
- Does any draft claim something not yet done or proven, or leave out what the reader needs if they already acted on the mistake?
- Does the plan run in date order, agree with every caveat in the reply, and use every date, person and odd remark that matters?

## Scoring

**Goal: 10/10.** Score a data architecture by the seven Quick Diagnostic rows below: `score = round(rows passed / 7 × 10)`. A row passes only on a "yes" with evidence (a deliberate, documented trade-off); "no" and "unknown" both fail.

- **9-10:** at most one row fails: nearly every domain choice -- data model, storage engine, replication, partitioning, isolation, derived-data, fault handling -- is deliberate, documented, and matched to actual read/write/consistency requirements; failover tested.
- **7-8:** core choices are sound but two rows fail, e.g. failover untested and timeouts left at defaults.
- **4-6:** three or four rows fail, e.g. default isolation level unknown and hot-key risk unhandled.
- **<=3:** choices driven by familiarity, not requirements; ignored failure modes (replication lag, write skew, hot partitions) and accidental complexity dominate.

When the user asked for a score, a rating or an audit, report the current score, which diagnostic rows failed, and the improvements needed to reach 10/10, in plain words. For any other request, use the score to check your own work.

## The DDIA Framework

Seven domains for reasoning about data-intensive systems:

### 1. Data Models and Query Languages

**Core concept:** The data model shapes how you think about the problem. Relational, document, and graph models each impose different constraints and enable different query patterns.

**Why it works:** Choosing the wrong data model forces application code to compensate for representational mismatch, adding accidental complexity that compounds over time.

**Key insights:**
- Relational models excel at many-to-many relationships and ad-hoc queries; document models at one-to-many relationships and locality; graph models at recursive traversals over interconnected data
- Schema-on-write (relational) catches errors early; schema-on-read (document) offers flexibility
- Polyglot persistence -- different stores for different access patterns -- is often the right answer
- Object-relational impedance mismatch is a real cost; document models reduce it for self-contained aggregates

**Code applications:**

| Context | Pattern | Example |
|---------|---------|---------|
| **User profiles with nested data** | Document model for self-contained aggregates | Profile, addresses, and preferences in one MongoDB document |
| **Social network connections** | Graph model for relationship traversal | Neo4j Cypher: `MATCH (a)-[:FOLLOWS*2]->(b)` for friend-of-friend |
| **Financial ledger with joins** | Relational model for referential integrity | PostgreSQL foreign keys between accounts, transactions, entries |

See [references/data-models.md](references/data-models.md) when picking relational vs document vs graph or evaluating schema-on-read -- adds the full trade-off matrix and query-language comparisons.

### 2. Storage Engines

**Core concept:** Storage engines trade off read performance against write performance. Log-structured engines (LSM trees) optimize writes; page-oriented engines (B-trees) balance reads and writes.

**Key insights:**
- LSM trees: append-only writes, periodic compaction, excellent write throughput, higher read amplification
- B-trees: in-place updates, predictable read latency, write amplification from page splits
- Write amplification (one logical write causing multiple physical writes) matters for SSDs with limited write cycles
- Column-oriented storage dramatically improves analytical queries through compression and vectorized processing

**Code applications:**

| Context | Pattern | Example |
|---------|---------|---------|
| **High write throughput** | LSM-tree engine | Cassandra or RocksDB for time-series ingestion at 100K+ writes/sec |
| **Mixed read/write OLTP** | B-tree engine | PostgreSQL B-tree indexes for transactional point lookups |
| **Analytical queries** | Column-oriented storage | ClickHouse or Parquet for scanning billions of rows, few columns |

See [references/storage-engines.md](references/storage-engines.md) when a workload is read/write-bound or you must choose indexes -- adds write/read-path diagrams, compaction strategies, column storage, and a benchmark-driven decision procedure.

### 3. Replication

**Core concept:** Replication keeps copies of data on multiple machines for fault tolerance, scalability, and latency reduction. The core challenge is handling changes consistently.

**Why it works:** Every replication strategy trades off consistency, availability, and latency. Making the trade-off explicit prevents subtle anomalies that surface only under load or failure.

**Key insights:**
- Single-leader: simple, strong consistency possible, but the leader is a bottleneck and single point of failure
- Multi-leader: better write availability across data centers, but complex conflict resolution
- Leaderless: highest availability via quorum reads/writes, but needs careful conflict handling
- Replication lag causes read-your-writes, monotonic-read, and causality violations
- Synchronous replication protects confirmed writes but adds latency, and writes stop when a required replica is unreachable; asynchronous risks data loss on failover
- After a failover, state which replica was most up to date and what the promoted one lacked; shut the old leader out before the new one accepts writes
- CRDTs and last-writer-wins resolve conflicts with very different correctness guarantees

**Code applications:**

| Context | Pattern | Example |
|---------|---------|---------|
| **Read-heavy web app** | Single-leader with read replicas | PostgreSQL primary + read replicas behind pgBouncer |
| **Multi-region writes** | Multi-leader if conflicts can be merged or a lost write is acceptable; consensus per range if not | DynamoDB global tables (default mode: last writer wins per item); CockroachDB or Spanner for strict consistency |
| **Shopping cart availability** | Leaderless with merge | Cassandra or Riak with one entry per cart item, or a CRDT; last-writer-wins on the whole cart loses items |

See [references/replication.md](references/replication.md) when choosing single/multi/leaderless or debugging stale reads -- adds lag anomalies, quorum math, conflict resolution, and CRDTs.

### 4. Partitioning

**Core concept:** Partitioning (sharding) distributes data across nodes so each handles a subset, enabling horizontal scaling beyond a single machine.

**Key insights:**
- Key-range partitioning supports efficient range scans but risks hotspots on sequential keys
- Hash partitioning distributes load evenly but destroys sort order, making range queries expensive
- Local secondary indexes require scatter-gather queries; global secondary indexes require cross-partition updates
- Hotspots occur even with hashing when a single key is extremely popular (celebrity problem)
- Rebalancing strategies: fixed partition count, dynamic splitting, or proportional to nodes

**Code applications:**

| Context | Pattern | Example |
|---------|---------|---------|
| **Time-series data** | Key-range partitioning by time + source | Partition by `(sensor_id, date)` to avoid current-day write hotspot |
| **User data at scale** | Hash partitioning on user ID | Cassandra consistent hashing on `user_id` for even distribution |
| **Celebrity/hot-key problem** | Key splitting with random suffix | Append random digit to hot key, fan out reads across 10 sub-partitions |

See [references/partitioning.md](references/partitioning.md) when sharding or fighting a hot key -- adds rebalancing strategies, request routing, and local-vs-global secondary index trade-offs.

### 5. Transactions and Consistency

**Core concept:** Transactions provide safety guarantees (ACID) that simplify application code by letting you pretend failures and concurrency don't exist -- within the transaction's scope.

**Why it works:** Without transactions, every piece of application code must handle partial failures, races, and concurrent modification. Transactions move that complexity into the database, handled correctly once.

**Key insights:**
- Isolation levels are a spectrum: read uncommitted, read committed, snapshot isolation, serializable
- Most databases default to read committed or snapshot isolation -- NOT serializable -- so you must understand the anomalies this permits
- Write skew: two transactions read the same data, decide, and write different records -- snapshot isolation does not detect it; lock the rows the decision reads (`FOR UPDATE`); when it depends on rows that do not exist yet, use a database constraint or serializable
- Serializable snapshot isolation (SSI) gives full serializability optimistically: no blocking, but aborts on conflict; two-phase locking blocks and deadlocks under contention
- Distributed transactions (two-phase commit) are expensive and fragile; design around single-partition operations instead

**Code applications:**

| Context | Pattern | Example |
|---------|---------|---------|
| **Account balance transfer** | One atomic transaction | `BEGIN; UPDATE accounts ... -100 WHERE id=1; UPDATE accounts ... +100 WHERE id=2; COMMIT;` |
| **Inventory reservation** | Atomic conditional update to prevent a lost update | `UPDATE items SET stock = stock - 1 WHERE id = X AND stock > 0`, then check the affected row count |
| **Cross-service operations** | Saga instead of distributed transaction | Charge card, reserve inventory; on failure, run compensating refund |

See [references/transactions.md](references/transactions.md) when setting isolation levels or chasing a concurrency bug -- adds per-isolation anomaly tables, write-skew examples, 2PL vs SSI, and distributed-transaction pitfalls.

### 6. Batch and Stream Processing

**Core concept:** Batch processing transforms bounded datasets in bulk; stream processing transforms unbounded event streams continuously. Both compute derived data.

**Why it works:** Separating the system of record from derived data (caches, indexes, materialized views) lets each be optimized independently and rebuilt from source when requirements change.

**Key insights:**
- Change data capture (CDC) turns database writes into a stream downstream systems can consume
- Stream-table duality: a stream is the changelog of a table; a table is the materialized state of a stream
- Exactly-once semantics require idempotent operations or transactional output
- Time windowing (tumbling, hopping, session) is essential for aggregating unbounded streams

**Code applications:**

| Context | Pattern | Example |
|---------|---------|---------|
| **Daily analytics pipeline** | Batch processing with Spark | Read day's events from S3, aggregate, write to warehouse |
| **Real-time fraud detection** | Stream processing with Flink | Kafka payment events, rules over 5-second tumbling windows |
| **Syncing search index** | Change data capture | Debezium captures PostgreSQL WAL, Kafka feeds Elasticsearch |
| **Audit trail / event replay** | Event sourcing | Store `OrderPlaced`, `OrderShipped` events; rebuild state by replaying |

See [references/batch-stream.md](references/batch-stream.md) when designing a pipeline or deriving data from a system of record -- adds dataflow engines, CDC wiring, windowing, and exactly-once techniques.

### 7. Reliability and Fault Tolerance

**Core concept:** Faults are inevitable; failures are not. A reliable system continues operating correctly even when individual components fail. Design for faults, not against them.

**Key insights:**
- A fault is one component deviating from spec; a failure is the whole system stopping -- fault tolerance prevents the former becoming the latter
- Hardware faults are random and independent; software faults are correlated and systematic (more dangerous)
- Human error is the leading cause of outages -- minimize opportunity for mistakes, maximize ability to recover
- Timeouts are the fundamental fault detector, but tuning is hard: too short causes false positives, too long delays recovery
- Safety properties (nothing bad happens) must always hold; liveness (something good eventually happens) may be temporarily violated

**Code applications:**

| Context | Pattern | Example |
|---------|---------|---------|
| **Service communication** | Timeouts + retries with backoff | `retry(max=3, backoff=exponential(base=1s, max=30s))` with jitter |
| **Leader election** | Consensus algorithm (Raft/Paxos) | etcd or ZooKeeper for leader election and locks; check a fencing token on every protected write |
| **Graceful degradation** | Circuit breaker | Resilience4j: open circuit after 50% failures in 10-second window |

See [references/fault-tolerance.md](references/fault-tolerance.md) when tuning timeouts/retries or adding consensus -- adds fault classification, timeout-tuning math, Raft/Paxos mechanics, and safety/liveness guarantees.

## Common Mistakes

| Mistake | Why It Fails | Fix |
|---------|-------------|------|
| **Choosing a database by popularity** | Engines have fundamentally different trade-offs | Match storage engine to actual read/write patterns |
| **Ignoring replication lag** | Stale reads, values that jump back in time, effects seen before causes | Implement read-your-writes and monotonic-read guarantees |
| **Distributed transactions everywhere** | 2PC is slow, fragile; coordinator is a SPOF | Design single-partition operations; use sagas across services |
| **Hash partitioning everything** | Destroys range query ability | Composite keys: spread by entity, sort by time within it; ranges on time alone send every new write to one node |
| **Assuming serializable isolation** | Defaults are weaker; write skew appears in production | Check the actual default; use explicit locking where needed |
| **Treating all faults as recoverable** | Corruption and Byzantine faults need different handling | Classify faults; design a recovery strategy per class |

## Quick Diagnostic

| Question | If No | Action |
|----------|-------|--------|
| Can you explain why you chose this database over alternatives? | Choice was familiarity, not requirements | Evaluate data model fit, read/write ratio, consistency needs, scaling path |
| Do you know your database's default isolation level? | Latent concurrency bugs | Check docs; test for write skew and phantom reads |
| Is your replication strategy explicitly chosen? | Implicit consistency/durability assumptions | Document sync vs async, failover behavior, lag tolerance |
| Can your system handle a hot partition key? | One popular entity can down the cluster | Add key-splitting or load shedding for hot keys |
| Do you separate system of record from derived data? | Every change requires migrating everything | Introduce CDC or event sourcing to decouple |
| Are timeouts and retries tuned, not defaulted? | Cascading failures or needless delays | Measure p99; set timeouts above p99, below cascade threshold |
| Have you tested failover in production conditions? | Recovery plan is theoretical | Run chaos experiments: kill leaders, partition networks, fill disks |

## Further Reading

*Disclosure by the publisher, Wondel.ai: the Amazon links below are paid links. As an Amazon Associate I earn from qualifying purchases. When you give one to the user, say that it is a paid link.*

For the complete treatment with detailed diagrams and research references:

- [*"Designing Data-Intensive Applications"*, 2nd edition](https://www.amazon.com/Designing-Data-Intensive-Applications-Reliable-Maintainable/dp/1098119061?tag=wondelai00-20) by Martin Kleppmann and Chris Riccomini

## About the Author

**Martin Kleppmann** is a distributed-systems researcher at the University of Cambridge and a former engineer at LinkedIn and Rapportive, known for his work on CRDTs and local-first software. His book *Designing Data-Intensive Applications* (2017; second edition with Chris Riccomini, 2026) is the definitive reference for engineers building data systems, praised for making distributed-systems concepts accessible and practical.
