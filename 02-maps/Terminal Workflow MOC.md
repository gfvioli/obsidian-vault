---
id: "Terminal Workflow MOC"
aliases:
  - "Terminal MOC"
  - "DevOps Toolbox tools"
  - "Toolbox MOC"
tags:
  - moc
  - tools/terminal
type: moc
status: budding
area: ""
project: ""
created: 2026-12-15
---
# Terminal Workflow MOC

**Up:** [[DevOps MOC]]

A big part of [[DevOps Toolbox (YouTube)]] is the "live in the terminal" workflow. This MOC collects my tools; **how they're installed** lives in [[Dotfiles]].

## Shell
- [[zsh]] (Oh My Zsh + Powerlevel10k): aliases, widgets, suffix/global aliases
- [[Nushell]]: structured-data shell (learning)
- [[Starship]]: cross-shell prompt (config only)
- [[tldr]]: example-first help

## Terminal & multiplexing
- [[WezTerm]]: terminal emulator
- [[tmux]] (+ Omer's sessionx & floax)
- [[Zellij]]: modern alternative
- [[mprocs]]: many long-running processes in one TUI

## Editor
- [[Neovim]] (LazyVim + obsidian.nvim)

## AI agents in the terminal
- [[pi]] · [[opencode]] · [[Claude Code]] · Gemini CLI, see [[Coding Agents]]

## Navigate, find & view
- [[zoxide]]: smarter `cd`
- [[fzf]] (+ fzf-git): fuzzy everything
- [[fd]] / [[fselect]]: find files
- [[ripgrep]] (+ rga): search contents
- [[bat]] / [[eza]]: view files & dirs
- [[yazi]]: file manager

## Git
- [[lazygit]] · [[gitui]]: TUIs
- [[delta]]: diffs
- [[Jujutsu]]: next-gen VCS
- [[GitHub CLI]]

## Dev environments
- [[mise]]: tool versions (kubectl, terraform, helm, node…)
- [[uv]]: Python
- [[Rust Toolchain]]: cargo, binstall, sccache, bacon
- [[just]] (+ mask): task runners
- [[Quarto]] / [[presenterm]]: docs, notebooks, slides

## Containers, k8s & data wrangling
- [[Docker]] · [[Podman]]
- [[kubectl]] · [[k9s]]
- [[jq and yq]]

## System
- [[btop]] · [[Disk Usage Tools]] · [[hyperfine]] · [[tokei]]

## Secrets
- [[Doppler]] · [[pass]], see [[Secrets Management]]

## Misc
- [[espanso]] · [[GNU Stow]] · [[Misc Terminal Apps]]

## Agent additions (2026-12-22)
- [[Git Hooks]]: pre-commit / commit-msg / pre-push, sharing them with `core.hooksPath`
- From your *To explore* list: [[atuin]] · [[sesh]] · [[lazydocker]]

## To explore
- [ ] Atuin (shell history sync)
- [ ] sesh (session manager, Omer covered it)
- [ ] lazydocker

## References
- [DevOps Toolbox (YouTube)](https://www.youtube.com/@devopstoolbox?cbrd=1&ucbcb=1)
- [Modern Unix tools list](https://github.com/ibraheemdev/modern-unix)
