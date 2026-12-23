---
id: "Apache Hudi"
aliases:
  - Hudi
  - Copy-on-Write
  - Merge-on-Read
tags:
  - data
type: zettel
status: seedling
area: data
project: ""
created: 2026-12-22
---
# Apache Hudi

**Up:** [[Data Engineering MOC]]

## What it is
The third big open **table format** (with [[Delta Lake]] and [[Apache Iceberg]]), pronounced "hoodie". It pioneered "transactional data lakes" (what's now called the [[Lakehouse]]) and is built for **high-volume upserts and incremental pipelines**: tables, transactions, efficient upserts/deletes, indexes and ingestion services on a data lake[^overview]. Originated at Uber.

## Two table types (Hudi's lasting contribution to the vocabulary)[^types]
| | **Copy-on-Write (CoW)** | **Merge-on-Read (MoR)** |
|---|---|---|
| An update… | rewrites the affected base files | appends to a log file next to the base file |
| Reads | fast: just base files | merge base + log at query time (until compaction) |
| Writes | expensive (write amplification) | cheap |
| Fits | read-heavy tables | streaming / frequent upserts |
These terms are now used industry-wide: Iceberg and Delta deletion vectors are MoR-style designs.

## Key ideas
- **Timeline**: an ordered log of actions (commits, compactions, cleans) on the table, its transaction log.
- **Record keys + indexes**: Hudi knows which file holds which key, so an upsert doesn't scan the table.
- **Incremental queries**: "give me only records changed since instant T": the basis for incremental ETL.
- Table services: compaction (MoR), clustering, cleaning.

## Where it fits
| Pick | When |
|---|---|
| [[Delta Lake]] | Databricks-centric stack |
| [[Apache Iceberg]] | multi-engine, catalog-centric, broad vendor support |
| **Hudi** | upsert-heavy CDC / streaming ingestion with incremental consumers |
For [[ledge-rs]], all three are just files under paths; ledge versions *across* tables, the formats version *within* one.

## Related
- [[Change Data Capture]]
- [[Delta Lake]]
- [[Apache Iceberg]]
- [[Lakehouse]]
- [[Apache Spark]]

## References
[^overview]: Apache Hudi docs, [Overview](https://hudi.apache.org/docs/overview/).
[^types]: Apache Hudi docs, [Table types](https://hudi.apache.org/docs/table_types/).
- Apache Hudi, [Timeline](https://hudi.apache.org/docs/timeline/)
