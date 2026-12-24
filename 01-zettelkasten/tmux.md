---
id: tmux
aliases:
  - "terminal multiplexer"
  - tpm
  - sessionx
  - floax
tags:
  - tools/terminal
type: zettel
status: seedling
area: tooling
project: dotfiles
created: 2026-12-15
---
# tmux

**Up:** [[Terminal Workflow MOC]]

## What it is
A terminal multiplexer: **sessions** (per project) → **windows** (tabs) → **panes** (splits). Sessions survive closing the terminal or SSH disconnects.

> ⚠️ My config is in [[Dotfiles]] (`~/.tmux.conf`), but **tmux isn't installed** on this machine (`sudo apt install tmux`; plugins are already in `~/.tmux/plugins`). I'm also trying [[Zellij]].

## My keybindings (prefix = `Ctrl-Space`)
| Keys | Action |
|---|---|
| `prefix \|` / `prefix -` | split horizontal / vertical |
| `prefix h/j/k/l` | resize pane (repeatable) |
| `prefix m` | maximize/zoom pane |
| `prefix r` | reload config |
| `prefix o` | **sessionx**: fuzzy session picker with [[zoxide]] mode (Omer's plugin) |
| `prefix p` | **floax**: floating scratch pane at 80% (Omer's plugin) |
| `prefix [` | copy mode (vi: `v` select, `y` yank) |
| `Ctrl-h/j/k/l` | move between tmux panes *and* [[Neovim]] splits (vim-tmux-navigator) |
| `prefix I` | install plugins (tpm) |

Windows & panes start at index 1; mouse on.

## Plugins (tpm)
`vim-tmux-navigator`, `tmux-themepack` (powerline cyan), `tmux-continuum` (auto-save + restore), `omerxx/tmux-sessionx`, `omerxx/tmux-floax`

> `continuum` depends on `tmux-resurrect`, so both must be enabled.

## Commands
```bash
tmux new -s infra; tmux ls; tmux a -t infra; tmux kill-session -t infra
```

## Related
- [[sesh]]: session manager
- [[Zellij]]
- [[Neovim]]
- [[fzf]]
- [[DevOps Toolbox (YouTube)]] (sessionx and floax come from Omer)

## References
- [tmux wiki](https://github.com/tmux/tmux/wiki)
- [tpm (plugin manager)](https://github.com/tmux-plugins/tpm)
- [omerxx/tmux-sessionx](https://github.com/omerxx/tmux-sessionx)
- [omerxx/tmux-floax](https://github.com/omerxx/tmux-floax)
- [tmux-resurrect](https://github.com/tmux-plugins/tmux-resurrect)
- [tmux-continuum](https://github.com/tmux-plugins/tmux-continuum)
