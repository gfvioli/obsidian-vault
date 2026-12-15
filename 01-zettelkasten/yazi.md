---
id: yazi
aliases:
  - yazi-fm
tags:
  - tools/terminal
type: zettel
status: seedling
area: tooling
project: dotfiles
created: 2026-12-15
---
# yazi

**Up:** [[Terminal Workflow MOC]]

## What it is
A fast terminal file manager (Rust, async I/O) with image previews, a plugin system (`ya pkg`) and vim-like keys.

## Keys
| Key | Action |
|---|---|
| `h/j/k/l` | navigate |
| `space` | select |
| `y` / `x` / `p` | yank / cut / paste |
| `d` / `D` | trash / delete |
| `a` | create (end with `/` for a dir) |
| `r` | rename |
| `.` | toggle hidden |
| `/` · `s` · `S` | find / search by name ([[fd]]) / by content ([[ripgrep]]) |
| `z` · `Z` | jump via [[zoxide]] / [[fzf]] |
| `~` / `F1` | help |

## My config
DuckDB previewer plugin (`wylie102/duckdb`) for csv/json/**parquet**/xlsx: preview data files as tables, which pairs well with [[Parquet]] / [[Polars]] work.

## Gotchas
- The DuckDB plugin needs the `duckdb` binary (installed via [[mise]]).
- The yazi.nvim integration is commented out in my nvim config (`plugins/yazi.lua` returns `{}`).
- Shell wrapper to `cd` into the last directory on exit (`y` function, see yazi docs).

## Related
- [[Neovim]]

## References
- [Yazi docs](https://yazi-rs.github.io/)
- [wylie102/duckdb.yazi](https://github.com/wylie102/duckdb.yazi)
- [DuckDB](https://duckdb.org/)
