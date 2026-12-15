---
id: fzf
aliases:
  - "fuzzy finder"
tags:
  - tools/terminal
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-15
---
# fzf

**Up:** [[Terminal Workflow MOC]]

## What it is
A general-purpose command-line fuzzy finder: pipe any list in, get a selection out.

## Shell bindings
- `Ctrl-T`: paste file path
- `Ctrl-R`: fuzzy history search
- `Alt-C`: cd into a directory
- `**<Tab>`: fuzzy completion (`vim **<Tab>`, `kill -9 **<Tab>`)

## Examples
```bash
# fuzzy-pick a pod and exec into it
kubectl get pods --no-headers | fzf | awk '{print $1}' | xargs -o -I{} kubectl exec -it {} -- sh
# preview files with bat
fzf --preview 'bat --color=always {}'
```
`fzf-git.sh` adds git-object pickers (branches, commits, files).

## My setup
- Installed from git (`~/.fzf`), shell integration via `eval "$(fzf --zsh)"`
- [[fd]] as the source: `FZF_DEFAULT_COMMAND="fd --hidden --strip-cwd-prefix --exclude .git"`
- Previews: [[bat]] for files, [[eza]] `--tree` for dirs; `_fzf_comprun` gives custom previews for `cd`, `export`, `ssh` (dig)
- Custom TokyoNight-ish color theme in `FZF_DEFAULT_OPTS`
- **fzf-git.sh** (`~/fzf-git.sh`): `Ctrl-G Ctrl-F` files, `Ctrl-G Ctrl-B` branches, `Ctrl-G Ctrl-H` commit hashes, `Ctrl-G Ctrl-T` tags, `Ctrl-G Ctrl-R` remotes, `Ctrl-G Ctrl-S` stashes, `Ctrl-G Ctrl-W` worktrees

## Related
- [[zoxide]]
- [[tmux]]

## References
- [fzf](https://github.com/junegunn/fzf)
- [fzf-git.sh](https://github.com/junegunn/fzf-git.sh)
- [fzf theme generator](https://vitormv.github.io/fzf-themes/)
