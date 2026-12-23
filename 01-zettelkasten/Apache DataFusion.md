---
id: "Apache DataFusion"
aliases:
  - DataFusion
  - datafusion
tags:
  - data
  - rust
type: zettel
status: seedling
area: data
project: ledge-rs
created: 2026-12-22
---
# Apache DataFusion

**Up:** [[Data Engineering MOC]] · [[ledge-rs MOC]]

## What it is
An **extensible SQL query engine written in Rust that uses [[Apache Arrow]] as its in-memory format**[^df]. It's a library more than a product: you embed it to give your own system SQL (parsing, planning, optimization, vectorized execution) over Parquet, CSV, JSON or your own data sources. Users listed in its docs include InfluxDB and iceberg-rust; subprojects include Comet (Spark acceleration), Ballista (distributed) and Python bindings[^df].

## DataFusion vs DuckDB vs Polars
| | DataFusion | [[DuckDB]] | [[Polars]] |
|---|---|---|---|
| Language | Rust | C++ | Rust |
| Shape | toolkit to *build* engines | complete embedded database | DataFrame library (+ SQL front end) |
| Extending it | custom table providers, functions, optimizer rules | extensions | expression plugins |

## In ledge-rs
The web UI's **SQL Studio** runs DataFusion over the tabular files at any ref (`SELECT … FROM customers` at `main~1`)[^ui].
- behind the `sql` [[Cargo Features|cargo feature]], since DataFusion is a big dependency (`ledge --no-default-features` drops it);
- **read-only**: the statement must be a single `SELECT`/`WITH`/`EXPLAIN`, and DataFusion's `SQLOptions` also forbid DDL, DML and `COPY … TO` (which could write to the server's disk);
- **bounded**: a 512 MiB memory pool, 256 MiB of input per query, 1,000 result rows.
Why not DuckDB? Keep the stack in Rust and permissively licensed. Why not Polars SQL? A narrower SQL dialect and fast-churning crates (the design note's reasoning).

Row diffs used to be a DataFusion `EXCEPT` query; they now use a dedicated Arrow implementation so Python and the CLI don't need the engine ([[Row-Level Diff]]).

## Gotchas
- Big compile times and binary size: a classic reason to put it behind a feature flag.
- One Arrow version per build: crates that exchange Arrow data must pin the same `arrow` version DataFusion uses (ledge-rs's `ledge-rs-tables` does).

## Related
- [[Apache Arrow]]
- [[DuckDB]]
- [[Polars]]
- [[ledge-rs Architecture]]

## References
[^df]: Apache DataFusion, [Introduction (incl. known users)](https://datafusion.apache.org/user-guide/introduction.html).
[^ui]: ledge-rs, [design 0003: Web UI (SQL)](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/design/0003-web-ui.md).
- Apache DataFusion, [Using the SQL API](https://datafusion.apache.org/library-user-guide/using-the-sql-api.html)
