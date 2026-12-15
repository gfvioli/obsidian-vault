---
id: ripgrep
aliases:
  - rg
  - rga
  - ripgrep-all
tags:
  - tools/terminal
  - search
type: zettel
status: seedling
area: tooling
project: dotfiles
created: 2026-12-15
---
# ripgrep

**Up:** [[Terminal Workflow MOC]]

## What it is
`rg`: recursive grep that's very fast, respects `.gitignore`, and has sane defaults. It powers live-grep in [[Neovim]] (telescope/snacks) and obsidian.nvim search.

```bash
rg "image:" -t yaml                  # only YAML files
rg -i "todo" -g '!vendor/**'         # glob exclude
rg -l "kind: Ingress"                # just filenames
rg -C 3 "OOMKilled" logs/            # context lines
rg --hidden "OBSIDIAN"               # include dotfiles
rg "foo" -r "bar" --passthru         # preview a replacement
```

## rga (ripgrep-all)
Same thing but searches **inside** PDFs, Office docs, archives, SQLite and more: `rga "invoice 2025" ~/Downloads`.

## Related
- [[fd]]
- [[fzf]]

## References
- [ripgrep](https://github.com/BurntSushi/ripgrep)
- [ripgrep user guide](https://github.com/BurntSushi/ripgrep/blob/master/GUIDE.md)
- [ripgrep-all](https://github.com/phiresky/ripgrep-all)
