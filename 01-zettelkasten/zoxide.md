---
id: zoxide
aliases:
  - z
  - "smarter cd"
tags:
  - tools/terminal
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-15
---
# zoxide

**Up:** [[Terminal Workflow MOC]]

## What it is
A smarter `cd` that remembers directories by **frecency** (frequency + recency).

```bash
eval "$(zoxide init --cmd cd zsh)"   # my setup: replaces cd
cd obs        # jumps to ~/obsidian_vault if visited often
cdi           # interactive pick with fzf
```

Also used by [[tmux]] sessionx (zoxide mode) and [[yazi]] (`z`).

## Related
- [[fzf]]
- [[tmux]]

## References
- [zoxide](https://github.com/ajeetdsouza/zoxide)
