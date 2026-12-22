---
id: "Data Version Control"
aliases:
  - "Data versioning"
  - "Git for data"
  - "Zero-copy branching"
tags:
  - data
  - version-control
type: zettel
status: seedling
area: data
project: ledge-rs
created: 2026-12-22
---
# Data Version Control

**Up:** [[ledge-rs MOC]] · [[Data Engineering MOC]]

## What it is
Applying [[Git Data Model|Git's ideas]] (commits, branches, diff, merge, revert) to **data** instead of source code. The goal is the same as with code: make changes in isolation, review them, publish them atomically, and be able to go back.

## Why data is harder than code
| Code (Git) | Data lake |
|---|---|
| MBs, thousands of files | TBs, millions of files |
| lives on your laptop (a full clone) | lives in [[Object Storage]]; you can't clone it |
| text, line diffs make sense | Parquet/CSV/binary; "which rows changed" is a separate question |
| one writer at a time (you) | many pipelines writing concurrently |

So data tools must avoid copying bytes: **zero-copy branching**. A branch is metadata pointing at the same physical objects; only new writes create new objects. Branching a 10 TB lake costs one small write.

## Where things fit
| Tool | Versions what | How |
|---|---|---|
| [[Delta Lake]] / Iceberg time travel | **one table** | a transaction log per table; read an older version |
| Iceberg branches & tags | one table | named refs on table snapshots[^iceberg] |
| Nessie | a **catalog** of Iceberg tables | Git-like commits across tables[^nessie] |
| Dolt | a **SQL database** | Git semantics on tables, built on a [[Prolly Tree]][^dolt] |
| DVC | ML files referenced from a Git repo | pointer files in Git, data in a remote |
| [[LakeFS]] / **ledge-rs** | **a whole bucket prefix**: any files, many tables at once | Git-style refs and commits over object storage |

## Key points
- Versioning *files under paths* means it works for any format, and many tables can change in **one atomic commit**.
- It is **not** a table format or a query engine: ledge-rs sits *below* Delta/Iceberg/Parquet.
- The killer use case is [[Write-Audit-Publish]]: each pipeline run writes to its own branch, gets checked, and is merged only if good.
- Other uses: reproducible ML training sets (pin a commit id), rollback with `revert`, dev/test on a branch of production data.

## Gotchas
- Zero-copy needs **immutable data objects**: if anyone can overwrite bytes in place, old commits silently change. ledge-rs writes every upload to a fresh key and never modifies it.
- Deleting data needs care: a file deleted on `main` may still be referenced by old commits or other branches. That's what [[Mark-and-Sweep Garbage Collection]] is for.

## Related
- [[LakeFS]]: the project ledge-rs reimplements (clean-room)
- [[ledge-rs]]
- [[Lakehouse]]
- [[GitOps]]: the same "Git as source of truth" idea for infrastructure

## References
[^iceberg]: Apache Iceberg docs, [Branching and Tagging](https://iceberg.apache.org/docs/latest/branching/).
[^nessie]: Project Nessie, [home page](https://projectnessie.org/) ("Transactional Catalog for Data Lakes with Git-like semantics").
[^dolt]: DoltHub docs, [What is Dolt?](https://www.dolthub.com/docs/introduction/what-is-dolt/).
- lakeFS docs, [Use cases](https://docs.lakefs.io/understand/use_cases/)
- ledge-rs, [README](https://github.com/guarapiche-labs/ledge-rs#readme)
- DVC, [User guide](https://doc.dvc.org/user-guide)
