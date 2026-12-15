---
id: mise
aliases:
  - rtx
  - mise-en-place
tags:
  - tools
  - dev-env
type: zettel
status: seedling
area: tooling
project: dotfiles
created: 2026-12-15
---
# mise

**Up:** [[Terminal Workflow MOC]]

## What it is
A polyglot **tool version manager** (replaces asdf, nvm, pyenv, tfenv…) + env var manager + task runner. Written in Rust. *(Formerly called `rtx`.)*

## My global tools (`~/.config/mise/config.toml`, stowed from [[Dotfiles]])
`helm`, `jq`, `kubectl`, `k9s`, `duckdb`, `node` (lts), `terraform`, `yq`, `usage`, `npm:neovim`

## Commands
```bash
mise use -g kubectl@latest        # add to global config
mise use terraform@1.9            # pin per project → writes mise.toml
mise install                      # install everything in config
mise ls; mise outdated; mise upgrade
mise exec python@3.12 -- python -V
```
Per-project `mise.toml` can also set `[env]` vars and `[tasks]` (similar to [[just]]).

## Gotchas
- `rtx` is mise's old name. Don't install `rtx-cli` (removed from my setup).
- Activation (`eval "$(mise activate zsh)"`) must come before anything that calls mise-managed tools.
- For Python projects I prefer [[uv]] for envs/deps.

## Related
- [[uv]]
- [[Dotfiles]]
- [[Terraform]], [[Helm]], [[kubectl]] (versions managed here)

## References
- [mise docs](https://mise.jdx.dev/)
- [mise on GitHub](https://github.com/jdx/mise)
