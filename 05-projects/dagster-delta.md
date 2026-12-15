---
id: dagster-delta
aliases:
  - dagster-unity-catalog-polars
tags:
  - project
  - data
type: project
status: active
area: data
project: dagster-delta
created: 2026-12-15
local_path: ~/dagster-delta
repo: https://github.com/gfvioli/dagster-delta
---
# dagster-delta

**Up:** [[Data Engineering MOC]]

## What it is
My uv workspace (`~/dagster-delta`) with two libraries:
- **`dagster-delta`**: [[Dagster]] IO managers that write/read [[Delta Lake]] tables from PyArrow & [[Polars]] (originally forked from `dagster-deltalake`).
- **`dagster-unity-catalog-polars`**: an IO manager to read [[Unity Catalog]] tables (via a [[Databricks]] SQL warehouse) into Polars.

## Features (dagster-delta)
- Write modes: `error`, `append`, `overwrite`, `ignore`, `merge`, `create_or_replace`, `replace_table_with_data`
- MERGE types: `deduplicate_insert`, `update_only`, `upsert`, `replace_and_delete_unmatched`, `custom`
- Per-asset metadata overrides (`mode`, `schema_mode`, `writer_properties`, `commit_properties`, `table_configuration`, …). Resolution order: runtime metadata → definition metadata → IO manager config
- Partition mapping; `key_prefix` → schema folder, asset name → table name

## Stack
Python ≥ 3.11 · [[uv]] workspace · `deltalake` (delta-rs) · Polars · pyarrow · ruff · pyright · pytest

## Log
- Unity Catalog IO managers for external Delta tables
- Optional read limit + default predicate on `TableConnection`

## Next / ideas
- [ ] Try it against a [[LakeFS]] branch for isolated test runs
- [ ] CI with [[GitHub Actions]] (matrix over Polars/deltalake versions)

## References
- [gfvioli/dagster-delta](https://github.com/gfvioli/dagster-delta)
- [delta-rs](https://delta-io.github.io/delta-rs/)
- [Dagster: I/O managers](https://dagster.io/docs/guides/build/io-managers)
