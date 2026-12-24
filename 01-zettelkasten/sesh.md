---
id: sesh
aliases:
  - Sesh
  - "tmux session manager"
tags:
  - tools/terminal
type: zettel
status: seedling
area: tooling
project: dotfiles
created: 2026-12-23
---
# sesh

**Up:** [[Terminal Workflow MOC]]

## What it is
A **smart session manager for terminal multiplexers**: pick a project and sesh creates or attaches to its session, so "jump to project X" is one keystroke. Supports [[tmux]] (plus a couple of newer multiplexers); MIT licensed[^readme]. Covered on [[DevOps Toolbox (YouTube)]].

Key features (from its README):
- **frecency ranking** of projects, with an import of your [[zoxide]] history;
- **`sesh.toml`**: per-project startup commands, windows, panes, preview commands;
- a built-in picker, or integration with [[fzf]] / television / gum;
- "clone and connect" (clone a repo and open a session in one step) and "mkdir and connect".

## Example
```bash
sesh list                       # sessions, configured projects, zoxide dirs
sesh connect ~/code/mine/ledge-rs
```
Typical tmux binding: a popup with the picker.
```tmux
bind-key "T" display-popup -E -w 60% -h 60% "sesh connect \"$(sesh list | fzf)\""
```

## sesh vs what I have
| | [[tmux]] sessions by hand | [[zoxide]] | sesh |
|---|---|---|---|
| jump to a directory | — | ✅ | ✅ (uses zoxide history) |
| a persistent session per project | manual `tmux new -s` | — | ✅ automatic |
| per-project layout | tmuxinator/scripts | — | `sesh.toml` |
If I mostly use [[Zellij]] instead of tmux, check current multiplexer support first; Zellij has its own session manager built in.

## Gotchas
- Only useful if you live in a multiplexer; with one terminal per project (e.g. [[WezTerm]] workspaces) it adds little.
- Not installed yet (the tool isn't in mise's registry under that name; install via Homebrew, Go or a release binary per its README).

## Related
- [[tmux]] · [[Zellij]]
- [[zoxide]] · [[fzf]]

## References
[^readme]: GitHub, [joshmedeski/sesh](https://github.com/joshmedeski/sesh).
