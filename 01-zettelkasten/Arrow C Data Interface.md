---
id: "Arrow C Data Interface"
aliases:
  - "Arrow PyCapsule Interface"
  - __arrow_c_stream__
  - "Arrow row format"
  - "Zero-copy data exchange"
tags:
  - data
  - python
  - rust
type: zettel
status: seedling
area: data
project: ledge-rs
created: 2026-12-22
---
# Arrow C Data Interface

**Up:** [[Data Engineering MOC]] · [[ledge-rs MOC]]

## What it is
A tiny, stable C ABI (a couple of structs: `ArrowSchema`, `ArrowArray`, plus `ArrowArrayStream`) for handing [[Apache Arrow]] data **between libraries in the same process without copying** and without depending on each other's code. Goal stated in the spec: zero-copy sharing of Arrow data between independent runtimes and components in one process, without yet another marshalling layer[^cdata].

```
Rust (ledgers) ──pointer to ArrowArrayStream──► Polars / pyarrow / DuckDB
          same memory buffers; only the struct with pointers changes hands
```

## The Python layer: PyCapsule interface
In Python, objects expose that C struct through **dunder methods** returning a PyCapsule[^capsule].
| Method | Exports |
|---|---|
| `__arrow_c_schema__` | a schema |
| `__arrow_c_array__` | one array / record batch |
| `__arrow_c_stream__` | a stream of batches |
Any consumer that understands the protocol can ingest any producer: `pl.DataFrame(x)`, `pa.table(x)`, `duckdb.sql("… FROM x")`. No dependency on pyarrow required by the producer.

## In ledge-rs
`repo.diff_rows(...)` returns `Rows` objects implementing **`__arrow_c_stream__`**[^rows], so any Arrow consumer takes them directly:
```python
d = repo.diff_rows("main", "run-42", "customers.csv")
pl.DataFrame(d.added)      # Polars, zero-copy
pa.table(d.removed)        # pyarrow
```
The design note's reasoning: a pyarrow dependency or IPC bytes would be heavier; the PyCapsule interface "needs neither and works with Polars, pyarrow and DuckDB".

## Related trick: Arrow's row format
Arrow is **columnar**, great for scans, awkward for "is this whole row equal to that one?". `arrow::row` converts rows into a **byte encoding that compares equal exactly when all columns are equal** (and sorts correctly). ledge-rs hashes those encodings to compute [[Row-Level Diff|multiset row diffs]] in linear time, with no SQL engine.

## Gotchas
- Zero-copy only within one process; across processes use Arrow IPC / Flight.
- Ownership: the consumer must call the struct's `release` callback; libraries handle this, hand-written FFI must too.
- Buffers must stay alive while borrowed; that's what the release callback manages.

## Related
- [[Apache Arrow]]
- [[PyO3]]: how the Rust side becomes a Python object
- [[Polars]] · [[DuckDB]]
- [[Row-Level Diff]]

## References
[^cdata]: Apache Arrow, [The Arrow C Data Interface](https://arrow.apache.org/docs/format/CDataInterface.html).
[^capsule]: Apache Arrow, [The Arrow PyCapsule Interface](https://arrow.apache.org/docs/format/CDataInterface/PyCapsuleInterface.html).
[^rows]: ledge-rs, [design 0009: Row-level diffs (Python surface)](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/design/0009-row-diffs.md).
- Apache Arrow, [C Stream Interface](https://arrow.apache.org/docs/format/CStreamInterface.html)
- arrow-row, [docs.rs](https://docs.rs/arrow-row/latest/arrow_row/)
