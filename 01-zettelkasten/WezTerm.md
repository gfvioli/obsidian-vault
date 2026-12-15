---
id: WezTerm
aliases:
  - wezterm
  - Ghostty
tags:
  - tools/terminal
type: zettel
status: seedling
area: tooling
project: dotfiles
created: 2026-12-15
---
# WezTerm

**Up:** [[Terminal Workflow MOC]]

## What it is
A GPU-accelerated, cross-platform terminal emulator configured in **Lua** (`~/.wezterm.lua`). It has its own multiplexer, but I let [[tmux]]/[[Zellij]] handle that.

## My config
- Font: MesloLGS Nerd Font Mono 12, colors: TokyoNight
- Tab bar disabled ("prefer multiplexing in tmux"), integrated window buttons, no padding
- Opens maximized (`gui-startup` event)
- `Ctrl-0` reset font size, `Alt-9` fuzzy launcher for workspaces
- `TERMINAL=wezterm` in [[zsh]]

## Alternatives
Ghostty (has a default config at `~/.config/ghostty`; fast, native, zero-config), Kitty, Alacritty.

## Related
- [[tmux]]
- [[Dotfiles]]

## References
- [WezTerm docs](https://wezterm.org/)
- [Ghostty](https://ghostty.org/)
