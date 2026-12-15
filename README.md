# 🧠 Obsidian Vault: Gian's Second Brain

[![License: CC BY-SA 4.0](https://img.shields.io/badge/License-CC_BY--SA_4.0-lightgrey.svg)](https://creativecommons.org/licenses/by-sa/4.0/) [![Skill: MIT](https://img.shields.io/badge/Skill-MIT-yellow.svg)](skills/second-brain-notes/LICENSE)

My personal knowledge base: a [Zettelkasten](https://zettelkasten.de/introduction/) of atomic notes connected through Maps of Content, covering DevOps, Kubernetes, networking, security, data engineering, agentic AI and cloud platforms. Written and read in [Obsidian](https://obsidian.md/) and Neovim ([obsidian.nvim](https://github.com/obsidian-nvim/obsidian.nvim)), synced with git.

## What it does for me
- **Memory triggers.** My memory is eidetic: seeing my own note brings back what I read. Writing the note is what forces me to pay enough attention to a topic to remember it.
- **Learning that compounds.** Each topic keeps growing as I keep learning: new facts get linked into existing notes instead of being lost in old tabs and videos.
- **A knowledge base for my agents.** AI agents (pi) can search these notes and answer from *my* understanding, with links back to the notes they used.
- **A map of what I don't know yet.** Links to notes I haven't written yet are deliberate: they're my backlog for completing the map.

## Where to start
- [Home](Home.md): entry point with all Maps of Content
- [How This Vault Works](How%20This%20Vault%20Works.md): folders, workflow, conventions (the full guide)
- Main maps: [DevOps](02-maps/DevOps%20MOC.md) · [Kubernetes](02-maps/Kubernetes%20MOC.md) · [Data Engineering](02-maps/Data%20Engineering%20MOC.md) · [Agentic AI](02-maps/Agentic%20AI%20MOC.md) · [Cloud Providers](02-maps/Cloud%20Providers%20MOC.md)

## Layout
| Folder | Purpose |
|---|---|
| `00-inbox/` | quick captures, processed weekly |
| `01-zettelkasten/` | atomic notes, one concept each |
| `02-maps/` | Maps of Content (hubs) |
| `03-sources/` | courses, videos, books, repos I'm studying |
| `04-daily/` | daily notes |
| `05-projects/` | active projects |
| `templates/` | Zettel, MOC, Source, Daily |
| `skills/` | agent skill for working on this vault |

## Daily workflow
```bash
vsync                      # start of a session: secret scan + commit + pull --rebase + push
# capture in 00-inbox → rewrite into 01-zettelkasten in my own words → link to a MOC
vsync "notes on X"         # end of a session
```
`vsync --status` shows what would be committed (with a secret scan) without committing; `vsync --pull` only pulls. Every commit and push is scanned with [gitleaks](https://github.com/gitleaks/gitleaks), and the sync refuses to publish anything that looks like a credential.

Note maturity lives in the `status` property: `seedling` (raw or AI-drafted) → `budding` → `evergreen` (my own words, well linked). `Review Queue.base` lists what still needs rewriting.

## Setting up a new device
```bash
mise use -g gitleaks                     # required by vsync's secret scan (or brew/apt install gitleaks)
git clone https://github.com/gfvioli/obsidian-vault.git ~/obsidian_vault
echo 'export OBSIDIAN_VAULT_PATH=~/obsidian_vault' >> ~/.profile
echo 'alias vsync="$HOME/obsidian_vault/skills/second-brain-notes/scripts/sync.sh"' >> ~/.zshrc
ln -s ~/obsidian_vault/skills/second-brain-notes ~/.pi/agent/skills/second-brain-notes   # for pi
```
Open the folder as a vault in Obsidian. Obsidian Sync is intentionally disabled: git is the only sync mechanism (single `main` branch).

## For agents
The [`second-brain-notes`](skills/second-brain-notes/SKILL.md) skill ([Agent Skills](https://agentskills.io/specification) format) holds the rules: pull before working, **privacy review + my approval before every commit**, one concept per note, every note linked and cited, verify facts instead of recalling them. It ships helper scripts:
- `sync.sh`: commit + pull + push
- `check_vault.py`: link, orphan, frontmatter and footnote checks
- `check_urls.sh`: dead links
- `normalize_frontmatter.sh`: obsidian.nvim formatting

Agents can also use the vault read-only as a knowledge base: search it, answer with `[[note]]` citations, and point out gaps.

## License
- Notes and content: [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/). Share and adapt freely, with attribution, under the same license. See [LICENSE](LICENSE).
- The agent skill (`skills/second-brain-notes/`, instructions + scripts): [MIT](skills/second-brain-notes/LICENSE).
- Third-party facts and short quotes remain their owners' and are cited in each note's References section.
