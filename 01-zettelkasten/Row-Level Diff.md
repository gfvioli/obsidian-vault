---
id: "Row-Level Diff"
aliases:
  - "Row diff"
  - "Table diff"
  - "Data diff"
  - "Multiset difference"
  - diff_rows
tags:
  - data
  - version-control
type: zettel
status: seedling
area: data
project: ledge-rs
created: 2026-12-22
---
# Row-Level Diff

**Up:** [[ledge-rs MOC]] · [[Data Engineering MOC]]

## What it is
Answering "**which rows** changed between two versions of a table?" instead of just "this file changed". It's the code review of data: before merging a pipeline run, you look at the rows it added and removed. Git's line diff doesn't help for [[Parquet]] (binary) and is misleading for CSV (reordering = everything changed).

## Ways to define it
| Approach | Needs | Answers |
|---|---|---|
| **Multiset difference** | nothing | rows removed / added; a changed row shows as one removed + one added |
| **Key-based diff** | a primary key | "row 42: `name` changed from A to B" |
| **SQL `EXCEPT`** | a SQL engine | like multiset, but `EXCEPT` deduplicates unless you number duplicates |

**Multiset** means duplicates count: a row present twice before and once after is **one removed row** (Git's line diff counts duplicate lines the same way).

## How ledge-rs does it (`ledge-rs-tables`)[^design]
1. Read both versions (CSV, TSV, Parquet, JSON lines) into [[Apache Arrow]].
2. Convert every row to Arrow's **row format**: a byte encoding that compares equal exactly when all columns are equal (nulls equal nulls).
3. Count the new version's rows by encoding; walk the old version: a row with a remaining count uses one up, otherwise it's **removed**. Same the other way for **added**.
4. `take` those rows from the original batches, so types are preserved.

Linear in rows, no SQL engine. Each side capped at 256 MiB. Row order is ignored (reordering isn't a change), but output keeps file order.

Edge cases it handles:
- **Different columns** → `SchemaChanged`, fall back to a text diff.
- **Type drift** in inferred schemas (`20` → `20.5` turns a column from Int64 to Float64) → re-read that column as text so values compare as written.

## Example
Real output (main had Ada, Grace; run-42 has Ada, Edsger, Barbara):
```bash
ledge diff main run-42 customers.csv --rows
# M	customers.csv	-1 +2 rows
# 	±	id	name
# 	-	2	Grace
# 	+	3	Edsger
# 	+	4	Barbara
```
```python
d = repo.diff_rows("main", "run-42", "customers.csv")
import polars as pl
pl.DataFrame(d.added)   # zero-copy via the Arrow PyCapsule interface
```

## Gotchas
- Only **committed** versions are compared.
- A multiset diff can't tell an *update* from a delete + insert; that needs a key (a possible follow-up with a user-supplied key).
- For huge tables, a sampled or key-partitioned diff (as in tools like `data-diff`) beats loading both sides.

## Related
- [[Apache Arrow]]
- [[Three-Way Merge]]: merges work per file, diffs can look inside
- [[Write-Audit-Publish]]: row diffs are the "audit" step
- [[ledge-rs Architecture]]

## References
[^design]: ledge-rs, [design 0009: Row-level diffs of tables](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/design/0009-row-diffs.md) (Dec 2026).
- Apache Arrow (Rust), [`arrow-row` crate (re-exported as `arrow::row`)](https://docs.rs/arrow-row/latest/arrow_row/)
- Wikipedia, [Multiset](https://en.wikipedia.org/wiki/Multiset)
