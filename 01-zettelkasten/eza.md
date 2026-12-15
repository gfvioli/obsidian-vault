---
id: eza
aliases:
  - exa
  - "ls replacement"
tags:
  - tools/terminal
type: zettel
status: seedling
area: tooling
project: dotfiles
created: 2026-12-15
---
# eza

**Up:** [[Terminal Workflow MOC]]

## What it is
A modern `ls` with colors, icons, git status and tree view.

## My alias
```bash
alias ls="eza --color=always --git --icons=always --no-time --no-user --no-permissions"
eza --tree --level=2 --git-ignore      # tree view (also used in fzf Alt-C preview)
eza -la --sort=modified
```

## Related
- [[bat]]
- [[fzf]]

## References
- [eza](https://github.com/eza-community/eza)
