---
id: zsh
aliases:
  - "Z shell"
  - oh-my-zsh
  - powerlevel10k
  - p10k
tags:
  - tools/terminal
  - shell
type: zettel
status: seedling
area: tooling
project: dotfiles
created: 2026-12-15
---
# zsh

**Up:** [[Terminal Workflow MOC]]

## My setup
- **Oh My Zsh** framework with plugins: `git`, `zsh-autosuggestions`, `zsh-syntax-highlighting`, `web-search`
- **Powerlevel10k** prompt (lean, 2 lines, transient prompt). [[Starship]] config exists as an alternative.
- `EDITOR=nvim`; [[zoxide]] replaces `cd`; [[fzf]] for Ctrl-T/Ctrl-R/Alt-C; [[eza]] replaces `ls`; [[mise]] activated for tool versions
- auto-activate `.venv` on `cd` (`chpwd` hook)

## Power features I configured
| Feature | Example |
|---|---|
| **Suffix aliases** | typing `config.yaml` opens it with `bat -l yaml`; `*.py`, `*.go`, `*.rs` open in nvim |
| **Global aliases** | `cmd NE` (stderr→null), `cmd JQ` (`\| jq`), `cmd L` (`\| less`) |
| **Edit command in $EDITOR** | `Ctrl-X Ctrl-E` |
| **Custom widgets** | `Ctrl-X l` clear but keep buffer, `Ctrl-X c` copy command, `Ctrl-X g c` → `git commit -m ""` |
| `zmv` | batch rename: `zmv '(*).txt' '$1.md'` |
| k8s aliases | `k`, `kg`, `kd`, `kl`, `ke`, `kcns <ns>`, see [[kubectl]] |
| git aliases | `gst`, `gp`, `gP`, `gs`, `gwa`/`gwr` (worktrees) |

## Gotchas
- Redirect both streams with `2>&1`, not `2>1` (which creates a file named `1`). My `NUL` alias had this bug.

## Related
- [[atuin]]: shell history in SQLite, synced
- [[Nushell]]
- [[Dotfiles]]

## References
- [Zsh manual](https://zsh.sourceforge.io/Doc/)
- [Oh My Zsh](https://ohmyz.sh/)
- [Powerlevel10k](https://github.com/romkatv/powerlevel10k)
- [zsh-autosuggestions](https://github.com/zsh-users/zsh-autosuggestions)
