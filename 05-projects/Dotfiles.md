---
id: Dotfiles
aliases:
  - .dotfiles
  - "dotfiles repo"
  - "My setup"
tags:
  - project
  - tools/terminal
  - dotfiles
type: project
status: active
area: tooling
project: dotfiles
created: 2026-12-15
local_path: ~/.dotfiles
repo: https://github.com/gfvioli/.dotfiles
---
# Dotfiles

**Up:** [[Terminal Workflow MOC]]

My machine setup (Ubuntu), managed with [[GNU Stow]] from `~/.dotfiles` (branch `ubuntu`). `setup.sh` bootstraps a fresh machine; `README.md` has per-tool instructions.

## Install order (from setup.sh)
1. apt repos & packages: build deps, git, zsh, stow, [[eza]], node, [[Helm]], [[Docker]] (+ buildx, compose), [[Podman]], [[Doppler]], [[pass]], [[jq and yq|jq]]
2. Clone dotfiles → `stow .`
3. [[zsh]]: Oh My Zsh, Powerlevel10k, autosuggestions, syntax-highlighting
4. [[Rust Toolchain]]: rustup → sccache → cargo-binstall → all cargo tools
5. [[Neovim]] built from source (stable)
6. thefuck (via [[uv]]), [[lazygit]]
7. Others: [[fzf]] (git clone), [[Quarto]], [[mise]]-managed tools ([[kubectl]], [[Terraform]], [[Helm]], jq, yq, node)

## Inventory
| Category | Tools |
|---|---|
| Shell & prompt | [[zsh]], [[Nushell]], [[Starship]] (config only) |
| Terminal & multiplexers | [[WezTerm]], [[tmux]], [[Zellij]], [[mprocs]] |
| Editor | [[Neovim]] (LazyVim) |
| Navigation & search | [[zoxide]], [[fzf]], [[fd]], [[ripgrep]], [[fselect]], [[yazi]] |
| Viewing | [[bat]], [[eza]], [[tldr]] |
| Git | [[lazygit]], [[gitui]], [[delta]], [[Jujutsu]], [[GitHub CLI]] |
| Dev envs | [[mise]], [[uv]], [[Rust Toolchain]], [[just]] (+ mask) |
| Containers & k8s | [[Docker]], [[Podman]], [[kubectl]], [[Helm]] |
| IaC | [[Terraform]] |
| Secrets | [[Doppler]], [[pass]] |
| Data & writing | [[Quarto]], [[presenterm]], [[jq and yq]] |
| System | [[btop]], [[Disk Usage Tools]], [[hyperfine]], [[tokei]] |
| Productivity & fun | [[espanso]], [[Misc Terminal Apps]] |

## Issues found & fixed (2026-12-15)
- [x] `setup.sh`: getopts (`e:f:`, `case "$flag"`), `add-apt-repository`, `cargo instal`, the `install_update_lazygit()` syntax error
- [x] `setup.sh`: Oh My Zsh now `--unattended` (it used to drop into zsh and stop the script); rustup `-y` + source `~/.cargo/env`
- [x] `setup.sh`: installs what `.zshrc` expects (tmux + tpm, fzf + fzf-git, [[mise]], [[uv]] via the official installer, [[Jujutsu|jj]], wl-clipboard); `bat cache --build`; no longer deletes `~/.profile`
- [x] `setup.sh`: removed `rtx-cli` (old [[mise]]) and the duplicate `tlrc`/`eza`; `cargo uninstall rtx-cli` done
- [x] mise config moved into the repo (`.config/mise/config.toml`, stowed) + added [[k9s]] and duckdb (installed)
- [x] `.zshrc`: `NUL` alias `2>&1`, yaml suffix alias, removed a dead p10k line pointing at `~/dotfiles`, guarded `source ~/.profile`
- [x] `.tmux.conf`: re-enabled `tmux-resurrect` (required by continuum)
- [x] nvim: `plugins/yazi.lua` returns `{}` → no more startup error
- [x] nvim: obsidian.nvim migrated to the maintained fork, config fixed
- [x] README: `zelijj` typo
- [ ] **Install tmux** (needs sudo): `sudo apt install tmux`, then start tmux and press `prefix I`
- [ ] Commit the dotfiles changes

## Related
- [[How This Vault Works]]

## References
- [gfvioli/.dotfiles](https://github.com/gfvioli/.dotfiles)
- [GNU Stow manual](https://www.gnu.org/software/stow/manual/stow.html)
- [Oh My Zsh unattended install](https://github.com/ohmyzsh/ohmyzsh#unattended-install)
