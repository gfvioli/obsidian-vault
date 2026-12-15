---
id: mprocs
aliases: []
tags:
  - tools/terminal
type: zettel
status: seedling
area: tooling
project: dotfiles
created: 2026-12-15
---
# mprocs

**Up:** [[Terminal Workflow MOC]]

## What it is
Runs multiple long-running commands in parallel in one TUI, with a list on the left and output on the right. Great for "dev server + worker + port-forward + logs".

```yaml
# mprocs.yaml
procs:
  dagster: { shell: "uv run dagster dev" }
  pf-argocd: { shell: "kubectl -n argocd port-forward svc/argocd-server 8080:443" }
  logs: { shell: "kubectl logs -f deploy/web" }
```
Keys: `j/k` select, `s` start, `x` stop, `r` restart, `C-a` toggle focus, `q` quit.

## Related
- [[Zellij]]
- [[tmux]]

## References
- [mprocs](https://github.com/pvolok/dekit)
