---
id: "Apache Arrow"
aliases:
  - Arrow
  - pyarrow
tags:
  - data
type: zettel
status: seedling
area: data
project: ""
created: 2026-12-15
---
# Apache Arrow

**Up:** [[Data Engineering MOC]]

## What it is
A language-independent **columnar in-memory format** (plus libraries, IPC, and the Arrow Flight RPC protocol). If two tools both speak Arrow, they can hand data to each other **zero-copy**, without serialization.

## Why it matters
- The shared memory layout behind [[Polars]], DuckDB, pandas 2 (pyarrow backend), DataFusion, delta-rs
- [[Parquet]] is the on-disk counterpart: Arrow (memory) ↔ Parquet (storage)
- ADBC / Arrow Flight SQL: fast database connectivity without row-by-row drivers

```python
import polars as pl, duckdb
df = pl.DataFrame({"a": [1, 2, 3]})
duckdb.sql("SELECT sum(a) FROM df").pl()   # DuckDB scans the Polars frame via Arrow
```

## Related
- [[Arrow C Data Interface]]: zero-copy exchange between libraries (PyCapsule)
- [[Parquet]]
- [[Polars]]
- [[ledge-rs Architecture]]: row-level diffs of tables are computed on Arrow data
- [[Row-Level Diff]] · [[Apache DataFusion]] · [[DuckDB]]

## References
- [Apache Arrow](https://arrow.apache.org/)
- [Arrow columnar format spec](https://arrow.apache.org/docs/format/Columnar.html)
- [ADBC](https://arrow.apache.org/adbc/)
