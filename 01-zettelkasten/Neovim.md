---
id: Neovim
aliases:
  - nvim
  - vim
  - LazyVim
tags:
  - tools/terminal
  - editor
type: zettel
status: seedling
area: tooling
project: dotfiles
created: 2026-12-15
---
# Neovim

**Up:** [[Terminal Workflow MOC]]

## What it is
A modal, keyboard-driven, Lua-configurable editor. I build it from source (stable branch); [[Rust Toolchain|bob]] can manage versions. Config: `~/.config/nvim` → [[Dotfiles]], based on **LazyVim**.

## My setup highlights
- **LazyVim extras**: telescope, harpoon2, overseer, dap, neotest, refactoring, outline, yanky, dial, mini-surround; languages: python, rust, go, docker, helm, terraform, yaml, json, sql, markdown, tex, toml, nushell, cmake
- **Completion**: blink.cmp (+ emoji, pandoc references)
- **Extra plugins**: vim-tmux-navigator, toggleterm (`<leader>ot` floating terminal), git-worktree, venv-selector, undotree (`<leader>tu`), vim-pencil + zen-mode/twilight for writing, [[Quarto]] + otter + jupytext + vim-slime for notebooks, vim-dadbod (DB UI), live-preview, render-markdown

## Obsidian from Neovim (obsidian-nvim/obsidian.nvim fork)
Vault from `$OBSIDIAN_VAULT_PATH`. New notes go to `00-inbox/` using `templates/Zettel.md`, and the filename is the note title.

| Keys | Action |
|---|---|
| `<CR>` | smart action: follow link / toggle checkbox / tag search |
| `<leader>zn` | new note (inbox) |
| `<leader>zo` | quick switch (open note) |
| `<leader>zs` | search vault |
| `<leader>zd` | today's daily note (`04-daily/`) |
| `<leader>zg` | tags |
| `<leader>zb` / `<leader>zl` | backlinks / outgoing links |
| `<leader>zt` | insert template |
| `<leader>zr` | rename note (updates links) |
| `<leader>zx` (visual) | extract selection into a new note |
| `<leader>of` / `<leader>od` | follow link / toggle checkbox (my original mappings) |

Commands: `:Obsidian new|today|search|backlinks|template|new_from_template|tags|rename|extract_note|paste_img`

## Related
- [[tmux]]
- [[lazygit]]
- [[How This Vault Works]]

## References
- [Neovim docs](https://neovim.io/doc/)
- [LazyVim](https://www.lazyvim.org/)
- [obsidian-nvim/obsidian.nvim](https://github.com/obsidian-nvim/obsidian.nvim)
- [bob (Neovim version manager)](https://github.com/MordechaiHadad/bob)
