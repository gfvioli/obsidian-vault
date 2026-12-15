---
id: k9s
aliases:
  - K9s
tags:
  - k8s
  - tools/terminal
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-15
---
# k9s

**Up:** [[Terminal Workflow MOC]] · [[Kubernetes MOC]]

## What it is
A terminal UI for [[Kubernetes]]: browse, filter, describe, log, exec, port-forward and delete resources in real time.

## Keys
| Key | Action |
|---|---|
| `:pod`, `:deploy`, `:svc`, `:ns`, `:ctx` | jump to resource / switch context |
| `/` | filter |
| `d` / `y` / `e` | describe / YAML / edit |
| `l` | logs |
| `s` | shell into container |
| `shift-f` | port-forward |
| `ctrl-d` | delete |
| `:xray deploy` | resource tree |
| `:pulses` | cluster overview |
| `?` | help |

## Status
Installed via [[mise]] (`k9s = "latest"` in the global config).

## Related
- [[kubectl]]

## References
- [k9s docs](https://k9scli.io/)
- [k9s on GitHub](https://github.com/derailed/k9s)
