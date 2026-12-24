---
id: "Apache Iceberg"
aliases:
  - Iceberg
  - "Iceberg table format"
  - "Iceberg catalog"
tags:
  - data
type: zettel
status: seedling
area: data
project: ""
created: 2026-12-22
---
# Apache Iceberg

**Up:** [[Data Engineering MOC]] · [[ledge-rs MOC]]

## What it is
An open **table format** for huge analytic tables on [[Object Storage]]: it turns a pile of [[Parquet]] files into a table with ACID commits, schema evolution, hidden partitioning and time travel. The main alternative to [[Delta Lake]]; engines like Spark, Trino, Flink, DuckDB, Snowflake and BigQuery read it[^spec].

## How it's structured
```
catalog ──► metadata.json (current)  ──► snapshot ──► manifest list ──► manifests ──► data files (Parquet)
            schema, partition spec,       one per        (v1–v3)        file paths +
            snapshots, refs               commit                         column stats
```
- **Every change writes a new metadata file**, then the catalog **atomically swaps** the table's pointer from the old metadata file to the new one[^spec]: that swap *is* the commit ([[Compare-and-Swap]] again).
- **Snapshots** = full table states → time travel and rollback.
- **Branches and tags** are named refs on snapshots, per table ([[Data Version Control]])[^branching].
- Spec versions: v1 analytic tables, v2 row-level deletes, v3 extended types, **v4 reworks the metadata structure** (manifest lists replaced by a root manifest per snapshot)[^spec].

## Iceberg vs Delta Lake (short)
| | Iceberg | [[Delta Lake]] |
|---|---|---|
| Commit point | catalog pointer swap to a new `metadata.json` | next numbered file in `_delta_log/` (put-if-absent) |
| Needs a catalog | yes (REST, Glue, Hive, Nessie, Polaris…) | no (log is in the table dir), Unity Catalog optional |
| Partitioning | hidden (transforms), evolvable | explicit columns, or liquid clustering |

## Where it meets ledge-rs
ledge-rs versions *files under paths*, so an Iceberg table inside a ledge repo is just files. Two layers of versioning then coexist: Iceberg snapshots inside each table, ledge commits across all tables. The roadmap lists "Delta and Iceberg awareness" (v0.4+). My reading of why (inference, not from the docs): a ledge merge of two branches that both committed to the same table conflicts on `metadata.json` paths, and the catalog's pointer lives outside ledge.

## Gotchas
- The catalog is part of the table: "just files on S3" isn't enough to know the current version.
- Small-file and snapshot buildup need maintenance (expire snapshots, rewrite data files).

## Related
- [[Delta Lake vs Apache Iceberg]]
- [[Delta Lake]]
- [[Lakehouse]]
- [[Data Version Control]]: Nessie adds Git-like commits across Iceberg tables
- [[Parquet]]
- [[Apache Hudi]] · [[Hive Partitioning]]

## References
[^spec]: Apache Iceberg, [Table spec](https://iceberg.apache.org/spec/).
[^branching]: Apache Iceberg docs, [Branching and Tagging](https://iceberg.apache.org/docs/latest/branching/).
- Apache Iceberg, [home](https://iceberg.apache.org/)
- ledge-rs, [README: Roadmap](https://github.com/guarapiche-labs/ledge-rs#roadmap)
