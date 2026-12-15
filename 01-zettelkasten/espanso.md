---
id: espanso
aliases:
  - "text expander"
tags:
  - tools
  - productivity
type: zettel
status: seedling
area: tooling
project: dotfiles
created: 2026-12-15
---
# espanso

**Up:** [[Terminal Workflow MOC]]

## What it is
A cross-platform **text expander**: type a trigger, get a snippet anywhere (terminal, browser, Slack).

```yaml
# ~/.config/espanso/match/base.yml
matches:
  - trigger: ":date"
    replace: "{{today}}"
    vars:
      - name: today
        type: date
        params: { format: "%Y-%m-%d" }
  - trigger: ":kdebug"
    replace: "kubectl run tmp --rm -it --image=nicolaka/netshoot -- bash"
```
`espanso status`, `espanso edit`, `espanso restart`

## Related
- [[zsh]] (aliases for shell-only shortcuts)

## References
- [espanso docs](https://espanso.org/docs/get-started/)
