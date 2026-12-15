---
id: Zellij
aliases:
  - zellij
tags:
  - tools/terminal
type: zettel
status: seedling
area: tooling
project: dotfiles
created: 2026-12-15
---
# Zellij

**Up:** [[Terminal Workflow MOC]]

## What it is
A terminal workspace/multiplexer written in Rust: an alternative to [[tmux]] with discoverable keybindings (a status bar shows them), floating panes, KDL layouts and WASM plugins. I'm transitioning to it gradually (config: `~/.config/zellij/config.kdl`).

## Default modes
| Key | Mode |
|---|---|
| `Ctrl-p` | pane (n new, d down, r right, f fullscreen, w floating) |
| `Ctrl-t` | tab |
| `Ctrl-n` | resize |
| `Ctrl-s` | scroll/search |
| `Ctrl-o` | session (w = session manager) |
| `Ctrl-g` | lock (pass all keys to the app, which is useful with [[Neovim]]) |
| `Ctrl-q` | quit |

```bash
zellij -s infra           # new named session
zellij a infra            # attach
zellij --layout dev.kdl   # start with a layout
```

## Zellij vs tmux
| | [[tmux]] | Zellij |
|---|---|---|
| Learning curve | needs memorization | on-screen hints |
| Ecosystem | huge (tpm, sessionx, floax) | growing (WASM plugins) |
| Availability on servers | everywhere | usually not installed |

## Related
- [[tmux]]
- [[mprocs]]

## References
- [Zellij docs](https://zellij.dev/documentation/)
- [Zellij on GitHub](https://github.com/zellij-org/zellij)
