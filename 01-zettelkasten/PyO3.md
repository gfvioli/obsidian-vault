---
id: PyO3
aliases:
  - maturin
  - "Python bindings for Rust"
  - "Python extension module"
  - abi3
tags:
  - rust
  - python
type: zettel
status: seedling
area: tooling
project: ledge-rs
created: 2026-12-22
---
# PyO3

**Up:** [[ledge-rs MOC]] · [[Data Engineering MOC]]

## What it is
**PyO3** is the Rust library for writing Python **extension modules** in Rust (and calling Python from Rust)[^pyo3]. **maturin** is the build tool that compiles such a crate and packages it as a normal Python wheel[^maturin]. Together: "write the hot code in Rust, `pip install` it like any package". [[Polars]], pydantic-core and delta-rs's Python package (`deltalake`) are built this way.

## How it fits together
```
Rust crate (#[pymodule], #[pyclass], #[pyfunction])
        │  maturin build
        ▼
wheel: ledgers/_ledgers.abi3.so  +  ledgers/*.py (pure-Python layer)
        │  pip / uv install
        ▼
import ledgers
```

## Key points
- **One core, two languages**: ledge-rs's Python package (`ledgers`, published as `ledge-rs-py`) calls the very same Rust core as the CLI and server, so behavior can't drift between languages.
- **abi3 / stable ABI**: building against Python's limited API produces one wheel that works on CPython 3.10, 3.11, 3.12… instead of one wheel per version[^abi3]. ledge-rs uses `abi3-py310`.
- **Mixed layout**: `python-source = "python"` lets you add pure-Python modules (ledge-rs's `ledgers.fs` [[fsspec]] filesystem) next to the compiled one (`ledgers._ledgers`).
- **Zero-copy data out**: ledge-rs row diffs implement the [[Apache Arrow]] PyCapsule interface, so `polars.DataFrame(d.added)` or `pyarrow.table(d.added)` takes the data without copying through Python objects.
- **Async/GIL**: ledge-rs runs each call on an internal Tokio runtime and releases the GIL while waiting (`py.detach(|| runtime().block_on(fut))`), so other Python threads keep running ([[Rust Async and Tokio]]).

## Example
```bash
cd crates/ledge-rs-py
uv sync                         # builds the extension into .venv via maturin (build backend)
uv run python -c "import ledgers; print(ledgers.__version__)"
# after changing Rust code: uv sync again to rebuild
maturin develop --release       # the classic alternative
```

## Gotchas
- A Rust change isn't visible in Python until you rebuild the extension (`uv sync`).
- Wheel size grows with every Rust dependency: adding Arrow + Parquet took ledge-rs's wheel from 4.8 MB to 9.9 MB (gzipped), behind the default `tables` feature[^rows].
- PyPI names can be refused for similarity to existing ones: ledge-rs wanted `ledge-rs` and got `ledge-rs-py`.

## Related
- [[Rust Toolchain]]
- [[uv]]
- [[Polars]]: same architecture (Rust core, PyO3 bindings)
- [[ledge-rs Architecture]]

## References
[^pyo3]: PyO3, [user guide](https://pyo3.rs/latest/).
[^maturin]: maturin, [user guide](https://www.maturin.rs/).
[^abi3]: Python docs, [C API stability (limited API / stable ABI)](https://docs.python.org/3/c-api/stable.html).
[^rows]: ledge-rs, [design 0009: Row-level diffs](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/design/0009-row-diffs.md).
- Apache Arrow, [The Arrow PyCapsule Interface](https://arrow.apache.org/docs/format/CDataInterface/PyCapsuleInterface.html)
