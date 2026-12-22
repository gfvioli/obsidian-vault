---
id: fsspec
aliases:
  - "Filesystem Spec"
  - "ledge:// paths"
  - storage_options
tags:
  - python
  - data
  - storage
type: zettel
status: seedling
area: data
project: ledge-rs
created: 2026-12-22
---
# fsspec

**Up:** [[ledge-rs MOC]] · [[Data Engineering MOC]]

## What it is
**Filesystem Spec**: the Python library that gives one file-like API over many storage backends (local, `s3://`, `gs://`, `az://`, HTTP, zip…)[^fsspec]. pandas, Dask, PyArrow datasets and others use it under the hood, which is why `pd.read_csv("s3://…", storage_options=…)` works. New protocols plug in through a Python **entry point**, so a package can add `myproto://` without anyone importing it explicitly.

## ledge-rs's `ledge://` protocol
`ledge://<repo>/<ref>/<path>`[^ledge].
- **Reads** take any ref expression (`main`, a tag, a commit id, `main~3`). A branch includes its uncommitted changes, so a pipeline step reads its own writes.
- **Writes** go to a **branch** and are **staged**; `fs.commit("ledge://<repo>/<branch>", msg)` turns them into one commit (or `auto_commit=True` for one commit per file).
- **Ranged reads pinned to a commit**: opening a committed file resolves the ref to a commit id once; every block read comes from that exact version, even if the branch moves meanwhile. Parquet readers fetch only the footer and the row groups they need.
- `cp`/`mv` within a repo are metadata-only (no bytes copied); `mkdir` is a no-op (no empty directories, like S3).

## Example
```python
import pandas as pd
opts = {"location": "./demo-lake"}   # or an http(s):// ledge-server URL + credentials
df = pd.read_csv("ledge://silver/main~1/customers.csv", storage_options=opts)
df.to_parquet("ledge://silver/run-42/customers.parquet", storage_options=opts)
```
```bash
pip install "ledge-rs-py[fsspec]"     # the protocol is registered via the fsspec.specs entry point
```

## Gotchas
- Polars' native readers don't dispatch custom fsspec protocols; pass a file object instead (`with fs.open(...) as f: pl.read_parquet(f)`).
- Modes are `rb`/`wb` only: objects are immutable versions, so no append.
- The broader alternative is an S3-compatible gateway (planned for ledge-rs v0.3) so non-Python tools (delta-rs, DuckDB, Spark) can write to a branch.

## Related
- [[Object Storage]]
- [[Polars]]
- [[PyO3]]
- [[Parquet]]: why ranged reads matter

## References
[^fsspec]: fsspec, [documentation](https://filesystem-spec.readthedocs.io/en/latest/).
[^ledge]: ledge-rs, [design 0010: `ledge://` for Python data tools](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/design/0010-fsspec.md).
- pandas docs, [Reading/writing remote files](https://pandas.pydata.org/docs/user_guide/io.html#reading-writing-remote-files)
