---
id: marimo
aliases:
  - "marimo notebook"
  - "Reactive notebook"
tags:
  - python
  - data
  - tools
type: zettel
status: seedling
area: data
project: ""
created: 2026-12-22
---
# marimo

**Up:** [[Data Engineering MOC]]

## What it is
A **reactive Python notebook**: run a cell or move a UI slider, and every cell that depends on it re-runs automatically (or is marked stale), so code and outputs never disagree. Every notebook is stored as **pure Python** (Git-friendly), runs as a script, and deploys as an app[^docs]. Apache-2.0[^gh].

## marimo vs Jupyter
| | Jupyter | marimo |
|---|---|---|
| File | `.ipynb` JSON (outputs inside, noisy diffs) | `.py` (clean diffs, importable) |
| Execution | any order, hidden state | dependency graph between cells (by variable names) |
| Run as script | needs conversion | `python notebook.py` |
| Interactive UI | ipywidgets | built-in `mo.ui.*` elements, reactive |
| Rule | — | each variable is defined in exactly one cell |

## In ledge-rs
The demo (`examples/python/demo.py`) is a marimo notebook: three repositories (bronze/silver/gold), a branch with changes, a [[Row-Level Diff]] review, and an **Approve & merge** button, a [[Write-Audit-Publish]] loop you can click through. Because it's plain Python, the same file runs headless in CI (`python demo.py` approves the merge itself). It also uses an inline script-metadata header (PEP 723) listing its dependencies, so tools like [[uv]] can run it directly.

## Example
```bash
uv run --project crates/ledge-rs-py marimo edit examples/python/demo.py   # interactive
uv run --project crates/ledge-rs-py python examples/python/demo.py         # as a script
marimo convert notebook.ipynb -o notebook.py                               # from Jupyter
```

## Gotchas
- Redefining a variable in two cells is an error by design; rename or merge the cells.
- Mutating objects in place (e.g. `df.append` style) isn't tracked as a change; prefer reassignment.

## Related
- [[Quarto]]: another "documents from code" tool
- [[Polars]]: the demo's DataFrame library
- [[uv]]

## References
[^docs]: marimo docs, [marimo: the reactive Python notebook](https://docs.marimo.io/).
[^gh]: GitHub, [marimo-team/marimo](https://github.com/marimo-team/marimo).
- ledge-rs, [Quick start: the demo notebook](https://guarapiche-labs.github.io/ledge-rs/latest/quickstart/)
- Python, [PEP 723: Inline script metadata](https://peps.python.org/pep-0723/)
