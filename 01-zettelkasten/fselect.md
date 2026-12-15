---
id: fselect
aliases: []
tags:
  - tools/terminal
  - search
type: zettel
status: seedling
area: tooling
project: dotfiles
created: 2026-12-15
---
# fselect

**Up:** [[Terminal Workflow MOC]]

## What it is
Find files with **SQL-like queries**.
```bash
fselect size, path from ~/obsidian_vault where name = '*.md' order by size desc limit 10
fselect path from . where name = '*.parquet' and size gt 100mb
fselect "MIN(size), MAX(size), AVG(size), COUNT(*) from ~/Downloads"
```

## Related
- [[fd]]

## References
- [fselect](https://github.com/jhspetersson/fselect)
