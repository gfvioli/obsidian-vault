---
id: "Delta Lake"
aliases:
  - Delta
  - delta-rs
  - deltalake
  - "Delta table"
tags:
  - data
type: zettel
status: seedling
area: data
project: ""
created: 2026-12-15
---
# Delta Lake

**Up:** [[Data Engineering MOC]]

## What it is
An open **table format**: [[Parquet]] data files + a **transaction log** (`_delta_log/`) that adds ACID transactions to object storage. It's the default table format on [[Databricks]].

```
my_table/
├── _delta_log/
│   ├── 00000000000000000000.json   # commit 0: add/remove file actions, schema, metadata
│   ├── 00000000000000000001.json
│   └── 00000000000000000010.checkpoint.parquet
├── part-0000-....parquet
└── part-0001-....parquet
```

## Features
- **ACID** with optimistic concurrency
- **Time travel**: read a past version (`versionAsOf` / `timestampAsOf`)
- **MERGE** (upserts), UPDATE, DELETE
- **Schema enforcement** & **schema evolution** (`schema_mode="merge"`)
- **Maintenance**: `OPTIMIZE` (compact small files), Z-order / **liquid clustering**, `VACUUM` (delete unreferenced files, which limits time travel)
- **Change Data Feed** (`delta.enableChangeDataFeed`), deletion vectors

## Implementations
- Spark (original, JVM)
- **delta-rs** (Rust) → Python `deltalake` package. No Spark needed; used by [[Polars]] and [[dagster-delta]]

```python
from deltalake import DeltaTable, write_deltalake
write_deltalake("s3://bucket/orders", df, mode="append")
dt = DeltaTable("s3://bucket/orders")
dt.history(); dt.load_as_version(3); dt.optimize.compact(); dt.vacuum(retention_hours=168)
```

## Delta vs Iceberg vs Hudi
All three are open table formats with similar goals. Iceberg has broad engine support (Snowflake, Trino, AWS); Delta is Databricks-native. **UniForm** lets Delta tables be read as Iceberg.

## Gotchas
- Many small appends → many small files → slow reads. Schedule compaction.
- Concurrent writers to the same partitions can conflict, so they need retries.
- On S3, multi-writer safety historically needed a locking provider (DynamoDB); newer delta-rs versions support S3 conditional writes.

## Related
- [[Delta Lake vs Apache Iceberg]]: where the industry is heading
- [[Delta Lake Transaction Log]]: the `_delta_log` in depth
- [[Apache Iceberg]]: the main alternative table format
- [[Apache Hudi]]: the upsert-oriented third option
- [[Object Storage]]: where the files live (S3 / ADLS / GCS URIs)
- [[Lakehouse]]
- [[Unity Catalog]]
- [[LakeFS]]

## References
- [Delta Lake docs](https://docs.delta.io/index.html)
- [Delta transaction log protocol](https://github.com/delta-io/delta/blob/master/PROTOCOL.md)
- [delta-rs (deltalake Python)](https://delta-io.github.io/delta-rs/)
