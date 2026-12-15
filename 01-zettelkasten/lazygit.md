---
id: lazygit
aliases:
  - "lazy git"
tags:
  - tools/terminal
  - tools
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-15
---
# lazygit

**Up:** [[Terminal Workflow MOC]]

## What it is
A terminal UI for git: stage hunks/lines, interactive rebase, cherry-pick, stash, and resolve conflicts, all with single keys.

## Keys I should remember
`space` stage · `c` commit · `P` push · `p` pull · `e` edit · `i` interactive rebase (on commits panel) · `?` help

## My setup
`~/.config/lazygit/config.yml`: opens files in [[Neovim]] (`nvim --line={{line}}`), startup popups disabled. Use [[delta]] as the pager for nicer diffs.

## Related
- [[Neovim]]
- [[GitOps]] (where commits *are* deployments)

## References
- [lazygit](https://github.com/jesseduffield/lazygit)
- [lazygit keybindings](https://github.com/jesseduffield/lazygit/blob/master/docs/keybindings/Keybindings_en.md)
