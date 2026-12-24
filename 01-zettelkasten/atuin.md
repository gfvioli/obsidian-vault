---
id: atuin
aliases:
  - Atuin
  - "Shell history sync"
tags:
  - tools/terminal
type: zettel
status: seedling
area: tooling
project: dotfiles
created: 2026-12-23
---
# atuin

**Up:** [[Terminal Workflow MOC]]

## What it is
A replacement for shell history: every command goes into a **local SQLite database** with context (exit code, working directory, hostname, session, duration), searchable with a full-screen `Ctrl-R` UI. **Sync across machines is optional and end-to-end encrypted**, via Atuin's cloud or a self-hosted server; it works fully offline without an account[^readme]. Supports [[zsh]], bash, fish and [[Nushell]]. MIT licensed. (Its current README also pitches storing AI-agent sessions, "Threads", next to shell history.)

## Why (vs plain history + fzf)
| | `~/.zsh_history` + [[fzf]] | atuin |
|---|---|---|
| storage | text file, easily truncated | SQLite, unlimited |
| context | command only | exit code, directory, host, duration |
| filters | text match | by directory, host, session, exit code |
| multiple machines | separate histories | encrypted sync |
| stats | — | `atuin stats` |
Fits a multi-OS setup (one branch per OS in [[Dotfiles]]): one history across all of them.

## Example
```bash
mise use -g atuin                # available in mise's registry (aqua backend)
echo 'eval "$(atuin init zsh)"' >> ~/.zshrc
atuin import auto                # import existing shell history
atuin register / atuin login     # only if you want sync
atuin stats
```
In the search UI, cycle filter modes (global / host / session / directory) with `Ctrl-R` again.

## Gotchas
- It binds `Ctrl-R` and (by default) the up arrow; if up-arrow search feels odd, disable it with `atuin init zsh --disable-up-arrow`.
- Secrets typed on the command line end up in history (synced, though encrypted). Atuin has secret filters, but don't rely on them: use [[Secrets Management]] tools instead of pasting tokens.
- Conflicts with other `Ctrl-R` bindings (fzf's history widget): pick one.

## Related
- [[fzf]] · [[zoxide]]
- [[zsh]] · [[Nushell]]
- [[Dotfiles]]

## References
[^readme]: GitHub, [atuinsh/atuin](https://github.com/atuinsh/atuin).
- Atuin, [docs](https://docs.atuin.sh/)
