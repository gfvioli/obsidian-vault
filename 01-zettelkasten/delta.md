---
id: delta
aliases:
  - git-delta
tags:
  - tools/terminal
  - git
type: zettel
status: seedling
area: tooling
project: dotfiles
created: 2026-12-15
---
# delta

**Up:** [[Terminal Workflow MOC]]

## What it is
A syntax-highlighting pager for `git diff`, `git show`, `git log -p`, blame and grep output.

## My `.gitconfig`
```ini
[core]        pager = delta
[interactive] diffFilter = delta --color-only
[delta]       navigate = true      # n / N jump between files
              side-by-side = true
[merge]       conflictstyle = diff3
[diff]        colorMoved = default
```
[[lazygit]] can use it as its pager too.

## Related
- [[lazygit]]
- [[Jujutsu]]

## References
- [delta docs](https://dandavison.github.io/delta/)
