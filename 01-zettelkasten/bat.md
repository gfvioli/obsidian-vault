---
id: bat
aliases:
  - batcat
tags:
  - tools/terminal
type: zettel
status: seedling
area: tooling
project: dotfiles
created: 2026-12-15
---
# bat

**Up:** [[Terminal Workflow MOC]]

## What it is
`cat` with syntax highlighting, line numbers, git change markers and paging.

## My setup
- Theme: `BAT_THEME=tokyonight_night` (custom tmTheme + `bat cache --build`)
- Used for [[fzf]] previews (`bat -n --color=always --line-range :500 {}`)
- Suffix aliases in [[zsh]]: typing `file.md` runs `bat file.md`

```bash
bat values.yaml
bat -l json <(kubectl get pod x -o json)
bat -A file           # show non-printable characters
export MANPAGER="sh -c 'col -bx | bat -l man -p'"   # colored man pages (not set yet)
```

## Related
- [[eza]]
- [[fzf]]

## References
- [bat](https://github.com/sharkdp/bat)
