---
id: Quarto
aliases:
  - quarto
  - qmd
tags:
  - tools
  - data
  - writing
type: zettel
status: seedling
area: tooling
project: dotfiles
created: 2026-12-15
---
# Quarto

**Up:** [[Terminal Workflow MOC]] · [[Data Engineering MOC]]

## What it is
An open-source scientific & technical publishing system: Markdown + executable code (Python, R, Julia) → HTML, PDF, slides, websites, books. It's the successor to R Markdown and works with Jupyter.

## My setup
[[Neovim]] with `quarto-nvim` + `otter.nvim` (LSP inside code cells) + `jupytext` + `vim-slime` for a notebook-like workflow in plain `.qmd` text files, which are diff-friendly, unlike `.ipynb`.

```bash
quarto preview analysis.qmd
quarto render report.qmd --to pdf
quarto convert notebook.ipynb     # → .qmd
```

## Related
- [[marimo]]: reactive notebooks stored as Python
- [[Polars]] (analysis notebooks)
- [[presenterm]]

## References
- [Quarto docs](https://quarto.org/docs/guide/)
- [quarto-nvim](https://github.com/quarto-dev/quarto-nvim)
- [otter.nvim](https://github.com/jmbuhr/otter.nvim)
