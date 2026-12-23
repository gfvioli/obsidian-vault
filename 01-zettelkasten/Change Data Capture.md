---
id: "Change Data Capture"
aliases:
  - CDC
  - Debezium
  - "Incremental processing"
  - "Change feed"
tags:
  - data
type: zettel
status: seedling
area: data
project: ""
created: 2026-12-22
---
# Change Data Capture

**Up:** [[Data Engineering MOC]]

## What it is
Capturing **every row-level change** (insert, update, delete) in a database as a stream of events, so downstream systems can react or stay in sync without re-reading whole tables. Usually read from the database's own log (Postgres WAL, MySQL binlog), so it's low-impact and ordered. **Debezium** is the best-known open-source implementation: it records all row-level changes of each table in a change event stream that applications read[^debezium].

```json
{ "op": "u", "before": {"id": 3, "name": "Edsger"}, "after": {"id": 3, "name": "E. Dijkstra"},
  "source": {"table": "customers", "lsn": 123456}, "ts_ms": 1797966452230 }
```

## Why it matters
- **Incremental pipelines**: process only what changed since last run, instead of full reloads.
- Keep a lake/warehouse, search index or cache in sync with an operational DB.
- Event-driven systems (the outbox pattern).

## Where change streams appear in the lake
| Layer | Feature |
|---|---|
| source DB | log-based CDC (Debezium, cloud DMS) |
| table format | [[Delta Lake]] Change Data Feed; [[Apache Hudi]] incremental queries; [[Apache Iceberg]] incremental reads between snapshots |
| version control | a **diff between two commits** ([[Data Version Control]]): file-level in ledge-rs, row-level with [[Row-Level Diff]] |

CDC-style thinking also explains [[Apache Hudi]]'s Merge-on-Read: upserts from a change stream are cheap appends, merged later.

## Gotchas
- **Schema changes** in the source must flow through the pipeline (schema registry, evolution rules).
- **Deletes** need representation downstream (tombstones / soft deletes), or they silently vanish.
- Ordering and exactly-once are per key/partition at best; design consumers to be idempotent.
- Snapshot + stream: a new consumer needs an initial full copy, then the changes from that point.

## Related
- [[Apache Hudi]]
- [[Delta Lake]]
- [[Dagster]]: orchestrating incremental runs
- [[Row-Level Diff]]

## References
[^debezium]: Debezium, [Documentation](https://debezium.io/documentation/reference/stable/index.html).
- Delta Lake docs, [Change data feed](https://docs.delta.io/delta-change-data-feed/)
- Martin Kleppmann, *Designing Data-Intensive Applications*, ch. 11 (stream processing and CDC)
