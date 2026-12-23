---
id: Parquet
aliases:
  - "Apache Parquet"
tags:
  - data
type: zettel
status: seedling
area: data
project: ""
created: 2026-12-15
---
# Parquet

**Up:** [[Data Engineering MOC]]

## What it is
A columnar, compressed **file format** for analytics, and the storage layer under [[Delta Lake]] and Iceberg.

## Structure
file → **row groups** → **column chunks** → pages. A footer holds the schema and **min/max statistics** per column chunk, enabling **predicate pushdown** (skipping row groups that can't match).

## Why it's good for analytics
- Read only the columns you need (projection pushdown)
- Similar values stored together → great compression (Snappy, ZSTD) + encodings (dictionary, RLE)

## Gotchas
- Lots of tiny files → slow (metadata overhead). Aim for roughly 128 MB to 1 GB files.
- Parquet files are immutable; updates need a table format ([[Delta Lake]]).

## Related
- [[Hive Partitioning]]: how Parquet files are laid out in directories
- [[Apache Arrow]]
- [[Delta Lake]]
- [[Polars]]

## References
- [Apache Parquet docs](https://parquet.apache.org/docs/)
- [Parquet file format](https://parquet.apache.org/docs/file-format/)
