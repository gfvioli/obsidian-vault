---
id: Polars
aliases:
  - polars
  - pl
tags:
  - data
  - tools
  - rust
  - python
type: zettel
status: seedling
area: data
project: ""
created: 2026-12-15
---
# Polars

**Up:** [[Data Engineering MOC]]

## What it is
A fast DataFrame library written in **Rust** with Python (and Rust/R/Node) APIs. Built on [[Apache Arrow]]'s columnar memory format, multi-threaded by default, with a **lazy query engine** and optimizer.

## Why it's fast
- Columnar, vectorized, parallel on all cores
- **Lazy API** → query plan → optimizations: predicate pushdown, projection pushdown, common-subexpression elimination
- **Streaming engine** for larger-than-memory data
- No row index (unlike pandas), so there's less hidden overhead

## Expressions are the core idea
```python
import polars as pl

lf = (
    pl.scan_parquet("s3://bucket/events/*.parquet")      # lazy, nothing read yet
    .filter(pl.col("country") == "CL")                   # pushed down into the scan
    .group_by("user_id")
    .agg(
        pl.len().alias("events"),
        pl.col("amount").sum().alias("revenue"),
    )
    .sort("revenue", descending=True)
)
print(lf.explain())    # inspect the optimized plan
df = lf.collect()      # execute (engine="streaming" for big data)
```

## Ecosystem
- Delta Lake: `pl.scan_delta()` / `df.write_delta()` (via `deltalake`, delta-rs), see [[Delta Lake]]
- Zero-copy to/from pyarrow, DuckDB, pandas (via Arrow)
- Used in [[Dagster]] pipelines through [[dagster-delta]]'s `DeltaLakePolarsIOManager`

## Polars vs pandas vs Spark
| | pandas | [[Polars]] | [[Apache Spark]] |
|---|---|---|---|
| Scale | single core, in memory | multi-core, streaming, single node | distributed cluster |
| API | eager, index-based | eager + lazy, expressions | lazy, DataFrame + SQL |
| Sweet spot | legacy/notebooks | most "medium data" jobs (up to ~hundreds of GB on one box) | TB+ |

## My contributions
- Fork: `~/polars` (github.com/gfvioli/polars)
- PR #23742: *feat(python): Making `Expr.rolling_*_by` methods available to `pl.Series`*[^pr]

## Gotchas
- `.apply` / `map_elements` with Python lambdas kills performance. Stay in expressions.
- `collect()` too early loses optimizations. Keep it lazy until the end.

## Related
- [[DuckDB]] and [[Apache DataFusion]]: other Arrow-native engines
- [[Apache Arrow]]
- [[Delta Lake]]
- [[Dagster]]

## References
[^pr]: GitHub, [pola-rs/polars#23742](https://github.com/pola-rs/polars/pull/23742).
- [Polars user guide](https://docs.pola.rs/)
- [Polars: Lazy API](https://docs.pola.rs/user-guide/lazy/)
- [Polars on GitHub](https://github.com/pola-rs/polars)
