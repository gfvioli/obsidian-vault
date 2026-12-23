---
id: "Delta Lake Transaction Log"
aliases:
  - _delta_log
  - "Delta log"
  - "Delta protocol"
  - "Delta checkpoint"
tags:
  - data
type: zettel
status: seedling
area: data
project: ""
created: 2026-12-22
---
# Delta Lake Transaction Log

**Up:** [[Data Engineering MOC]] · [[ledge-rs MOC]]

## What it is
The `_delta_log/` directory that turns a folder of [[Parquet]] files into a [[Delta Lake]] table. A table is **a single serial history of atomic versions named by contiguous integers**; each version is one JSON file listing *actions*[^protocol]:
```
_delta_log/
  00000000000000000000.json         version 0
  00000000000000000001.json         version 1
  00000000000000000010.checkpoint.parquet
  _last_checkpoint
```
Each JSON line is an action: `add` (a data file is now part of the table), `remove` (it no longer is), `metaData` (schema, partitioning), `protocol` (required reader/writer features), `commitInfo`, `txn` (idempotent app transactions).

## How a write works (MVCC)
1. **Optimistically write** new Parquet files (invisible: nothing references them yet).
2. **Commit**: write `<next version>.json` listing the `add`/`remove` actions. Delta files are "the unit of atomicity for a table"[^protocol].
3. If someone else already wrote that version number, **re-check for conflicts** against what they did and retry with the next number.
Step 2 requires that **only one writer can create a given file** (put-if-absent / mutual exclusion), which is why Delta's docs still describe S3 multi-cluster writes as needing an extra DynamoDB-based log store; S3 has since added [[Conditional Writes]], which newer writers can use instead.

Reading = replay actions from the last **checkpoint** (a Parquet snapshot of the full state) plus later JSON files → the set of live data files. Removed files are physically deleted later by `VACUUM` after a retention period (7 days by default).

## Side by side with ledge-rs
| | Delta log | ledge-rs |
|---|---|---|
| versions | integers, one per commit, per table | commit ids (BLAKE3), DAG with branches, across many tables |
| commit point | create `N.json` (put-if-absent) | CAS on the branch ref |
| state | replay add/remove actions from a checkpoint | a [[Prolly Tree]] of path → entry per commit |
| branches | no (time travel only) | yes |
| deleting old data | `VACUUM` with retention | [[Mark-and-Sweep Garbage Collection|GC]] with grace period |
Both are "immutable files + one tiny atomic commit step". A Delta table inside a ledge repo gets both: Delta versions within the table, ledge commits across tables. Merging two ledge branches that both committed to the same Delta table would conflict on `_delta_log/N.json`: why "Delta awareness" is on ledge-rs's roadmap (my reading).

## Gotchas
- Never delete `_delta_log` files or data files by hand; the log is the source of truth.
- Time travel only reaches as far back as `VACUUM` and log retention allow.

## Related
- [[Delta Lake]]
- [[Apache Iceberg]]: commits by swapping a metadata pointer instead
- [[Change Data Capture]]: Delta's change data feed lives next to the log
- [[Data Version Control]]

## References
[^protocol]: delta-io, [Delta Transaction Log Protocol (PROTOCOL.md)](https://github.com/delta-io/delta/blob/master/PROTOCOL.md).
- Delta Lake docs, [Storage configuration](https://docs.delta.io/delta-storage/)
- Armbrust et al., [Delta Lake: High-Performance ACID Table Storage over Cloud Object Stores (VLDB 2020)](https://www.vldb.org/pvldb/vol13/p3411-armbrust.pdf)
