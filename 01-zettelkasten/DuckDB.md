---
id: DuckDB
aliases:
  - duckdb
  - "In-process OLAP"
tags:
  - data
  - tools
type: zettel
status: seedling
area: data
project: ""
created: 2026-12-22
---
# DuckDB

**Up:** [[Data Engineering MOC]]

## What it is
An **in-process analytical SQL database**: "SQLite for analytics". It runs inside your Python/CLI/Node process (no server), is columnar and vectorized, and queries [[Parquet]], CSV, JSON, [[Apache Arrow]] tables and [[Polars]]/pandas DataFrames directly, locally or on [[Object Storage]]. MIT licensed, IP held by the DuckDB Foundation[^why].

## Why it matters
- Zero setup: `pip install duckdb`, then SQL over files.
- Fast enough on one machine for a surprising amount of "big data".
- Speaks Arrow, so data moves to and from Polars/pyarrow without copies.

## Example
```bash
duckdb -c "SELECT country, count(*) FROM 'customers.parquet' GROUP BY 1"
```
```python
import duckdb, polars as pl
df = pl.read_parquet("orders.parquet")
duckdb.sql("SELECT customer, sum(amount) FROM df GROUP BY 1").pl()   # query a Polars frame by name
```

## Where it meets ledge-rs
- Python: read through `ledge://` with [[fsspec]]: `duckdb.register_filesystem(LedgeFileSystem(...))` makes `read_parquet('ledge://…')` work (fsspec filesystems are slower than DuckDB's native C++ ones)[^fs], or pass ledge's row diffs straight in: `Rows` implements the Arrow PyCapsule interface ([[Row-Level Diff]]).
- Roadmap: an S3-compatible gateway so DuckDB (and delta-rs, Polars) can **write** to a ledge branch natively (v0.3).
- ledge-rs's own web UI uses [[Apache DataFusion]] instead of DuckDB, to keep the stack in Rust (DuckDB is C++)[^ui].

## Gotchas
- Single-writer per database file; it's an analytics engine, not an OLTP server.
- Remote reads need the `httpfs` extension (autoloadable) and credentials via `CREATE SECRET`.

## Related
- [[Polars]]
- [[Apache DataFusion]]
- [[Parquet]]

## References
[^why]: DuckDB, [Why DuckDB](https://duckdb.org/why_duckdb).
[^ui]: ledge-rs, [design 0003: Web UI (alternatives considered)](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/design/0003-web-ui.md).
[^fs]: DuckDB docs, [Using fsspec filesystems](https://duckdb.org/docs/2.0/guides/python/filesystems).
- DuckDB docs, [Python API](https://duckdb.org/docs/2.0/clients/python/overview)
- DuckDB docs, [httpfs extension](https://duckdb.org/docs/2.0/core_extensions/httpfs/overview)
- DuckDB docs, [Secrets manager](https://duckdb.org/docs/2.0/configuration/secrets_manager.html)
