---
id: "GNU Stow"
aliases:
  - stow
tags:
  - tools/terminal
  - dotfiles
type: zettel
status: seedling
area: tooling
project: dotfiles
created: 2026-12-15
---
# GNU Stow

**Up:** [[Terminal Workflow MOC]] · [[Dotfiles]]

## What it is
A symlink farm manager. Run `stow .` inside `~/.dotfiles` and it symlinks every file into the parent directory (`~`), mirroring the layout. Example: `~/.config/nvim → ~/.dotfiles/.config/nvim`.

## My usage
```bash
cd ~/.dotfiles && stow .          # create links
stow -D .                         # remove links
stow --adopt .                    # pull existing files INTO the repo (careful: overwrites repo version)
```
`.stowrc` ignores `setup.sh`, `.git`, `LICENSE`, `.viminfo`, …

## Gotchas
- Conflicts if a real file already exists (e.g. the default `~/.bashrc`): delete it or use `--adopt`.
- Editing `~/.config/nvim/...` *is* editing the repo, so remember to commit.

## Related
- [[Dotfiles]]

## References
- [GNU Stow manual](https://www.gnu.org/software/stow/manual/stow.html)
