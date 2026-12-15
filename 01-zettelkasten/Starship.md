---
id: Starship
aliases:
  - "starship prompt"
tags:
  - tools/terminal
  - shell
type: zettel
status: seedling
area: tooling
project: dotfiles
created: 2026-12-15
---
# Starship

**Up:** [[Terminal Workflow MOC]]

## What it is
A fast, cross-shell prompt (Rust) configured in `~/.config/starship.toml`. It works in [[zsh]], [[Nushell]], fish, bash, so you get the same prompt everywhere.

## My config (in dotfiles)
Minimal left prompt (`$directory$character`), everything else on the right (`right_format = "$all"`), catppuccin_mocha palette, AWS profile/region module.

## Status
⚠️ Config exists but the binary isn't installed on this machine; zsh currently uses Powerlevel10k. To try it: `cargo binstall starship` and `eval "$(starship init zsh)"`.

## Related
- [[zsh]]

## References
- [Starship docs](https://starship.rs/)
- [Starship configuration](https://starship.rs/config/)
