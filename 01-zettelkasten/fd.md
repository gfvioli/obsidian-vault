---
id: fd
aliases:
  - fd-find
tags:
  - tools/terminal
  - search
type: zettel
status: seedling
area: tooling
project: dotfiles
created: 2026-12-15
---
# fd

**Up:** [[Terminal Workflow MOC]]

## What it is
A simple, fast, user-friendly alternative to `find` that respects `.gitignore`. It's my [[fzf]] default source (`FZF_DEFAULT_COMMAND="fd --hidden --strip-cwd-prefix --exclude .git"`).

```bash
fd deployment                 # name contains "deployment"
fd -e yaml -e yml             # by extension
fd -t d node_modules          # directories only
fd -H .env                    # include hidden
fd -e tf -x terraform fmt {}  # exec per result
```

## Related
- [[ripgrep]]
- [[fzf]]
- [[fselect]]

## References
- [fd](https://github.com/sharkdp/fd)
