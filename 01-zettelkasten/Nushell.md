---
id: Nushell
aliases:
  - nu
tags:
  - tools/terminal
  - shell
type: zettel
status: seedling
area: tooling
project: dotfiles
created: 2026-12-15
---
# Nushell

**Up:** [[Terminal Workflow MOC]]

## What it is
A modern shell (written in Rust) where pipelines carry **structured data** (tables, records), not text. It's closer to PowerShell's idea than to bash. I'm learning it at my own pace (config in `~/.config/nushell`).

## Why it's nice for DevOps
```nu
ls | where size > 10mb | sort-by modified
open deployment.yaml | get spec.template.spec.containers.0.image
kubectl get pods -o json | from json | get items | select metadata.name status.phase
http get https://api.github.com/repos/nushell/nushell | get stargazers_count
open data.csv | group-by country | transpose
```
Reads JSON/YAML/TOML/CSV natively, so it replaces a lot of [[jq and yq]] work.

## Gotchas
- Not POSIX: copy-pasted bash snippets won't work. Run `bash -c '...'` or `^cmd` for externals.

## Related
- [[zsh]]
- [[jq and yq]]

## References
- [Nushell book](https://www.nushell.sh/book/)
- [Nushell for bash users](https://www.nushell.sh/book/coming_from_bash.html)
