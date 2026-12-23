---
id: "Hive Partitioning"
aliases:
  - "Hive-style partitioning"
  - "Partition discovery"
  - "key=value directories"
  - "Partition pruning"
tags:
  - data
type: zettel
status: seedling
area: data
project: ""
created: 2026-12-22
---
# Hive Partitioning

**Up:** [[Data Engineering MOC]] · [[ledge-rs MOC]]

## What it is
Laying out a table's files in **directories named `column=value`**, so the folder path itself encodes column values. Inherited from Apache Hive and understood by practically every engine (Spark, [[Polars]], [[DuckDB]], pyarrow, Trino)[^spark][^polars].

```
orders/
├── year=2026/month=11/part-0.parquet
├── year=2026/month=12/part-0.parquet
└── year=2026/month=12/part-1.parquet
```
`year` and `month` become columns of the table even though they aren't stored inside the [[Parquet]] files.

## Why it matters: partition pruning
A query `WHERE year = 2026 AND month = 12` only lists and reads `year=2026/month=12/`. On [[Object Storage]] that saves both LIST calls and bytes. It's the oldest and simplest form of data skipping.

## Example
```python
import polars as pl
pl.scan_parquet("s3://lake/orders/**/*.parquet", hive_partitioning=True) \
  .filter(pl.col("month") == 12).collect()
df.write_parquet("orders/", partition_by=["year", "month"])   # writes key=value dirs
```
```sql
SELECT * FROM read_parquet('orders/*/*/*.parquet', hive_partitioning = true) WHERE month = 12;  -- DuckDB
```

## Where it meets ledge-rs
- Partitioned tables produce **huge flat directories** (thousands of files per partition, thousands of partitions). That's one reason ledge-rs uses a [[Prolly Tree]] over full paths instead of Git-style per-directory trees, which degrade on very large directories[^ledge].
- Directory listings (`ledge ls`, `list_dir`) jump over whole sub-directories without reading them, so listing `orders/` costs about one leaf read per partition.
- A pipeline that rewrites one partition only touches the tree leaves holding those paths: commit cost follows the change, not the table size.

## Gotchas
- **Over-partitioning** (by day *and* customer) creates millions of tiny files: slow listings, slow engines. Aim for files of hundreds of MB.
- Partition values are strings in paths; types are inferred (or declared) on read.
- Table formats moved past this: [[Apache Iceberg]] uses *hidden* partitioning (transforms recorded in metadata), and [[Delta Lake]] offers liquid clustering.

## Related
- [[Parquet]]
- [[Lakehouse]]
- [[Apache Spark]]

## References
[^spark]: Apache Spark docs, [Parquet: Partition Discovery](https://spark.apache.org/docs/latest/sql-data-sources-parquet.html#partition-discovery).
[^polars]: Polars API, [`scan_parquet` (`hive_partitioning`)](https://docs.pola.rs/api/python/stable/reference/api/polars.scan_parquet.html).
[^ledge]: ledge-rs, [design 0001: Alternatives considered](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/design/0001-core-data-model.md#alternatives-considered) and [design 0006: Listing one directory](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/design/0006-filesystem-operations.md).
