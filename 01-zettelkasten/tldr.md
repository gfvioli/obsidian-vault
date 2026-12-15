---
id: tldr
aliases:
  - tlrc
  - cheatsheets
tags:
  - tools/terminal
type: zettel
status: seedling
area: tooling
project: dotfiles
created: 2026-12-15
---
# tldr

**Up:** [[Terminal Workflow MOC]]

Community-maintained **example-first** man pages. The client I use is `tlrc` (Rust).
```bash
tldr tar
tldr kubectl-port-forward
tldr --update
```
Companion: `thefuck` (installed via `uv tool`, but its alias is commented out in `.zshrc`, so it's unused). Re-enable with `eval $(thefuck --alias fk)` or uninstall it.

## Related
- [[zsh]]

## References
- [tldr pages](https://tldr.sh/)
- [tlrc client](https://github.com/tldr-pages/tlrc)
- [thefuck](https://github.com/nvbn/thefuck)
