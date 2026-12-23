# 🧠 Obsidian Vault: Gian's Second Brain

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
git clone https://github.com/gfvioli/agent-skills.git ~/code/mine/agent-skills   # the agent skill + scripts
echo 'alias vsync="$HOME/code/mine/agent-skills/skills/second-brain-notes/scripts/sync.sh"' >> ~/.zshrc
pi install ~/code/mine/agent-skills                                                # for pi
```
Open the folder as a vault in Obsidian. Obsidian Sync is intentionally disabled: git is the only sync mechanism (single `main` branch).

## For agents
The [`second-brain-notes`](https://github.com/gfvioli/agent-skills/blob/main/skills/second-brain-notes/SKILL.md) skill ([Agent Skills](https://agentskills.io/specification) format, kept in the separate [agent-skills](https://github.com/gfvioli/agent-skills) repo) holds the rules: pull before working, **privacy review + my approval before every commit**, one concept per note, every note linked and cited, verify facts instead of recalling them. It ships helper scripts:
- `sync.sh`: commit + pull + push
- `check_vault.py`: link, orphan, frontmatter and footnote checks
- `check_urls.sh`: dead links
- `normalize_frontmatter.sh`: obsidian.nvim formatting

Agents can also use the vault read-only as a knowledge base: search it, answer with `[[note]]` citations, and point out gaps.

## License
- Notes and content: [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/): share and adapt with attribution, non-commercially, under the same license. See [LICENSE](LICENSE).
- The agent skill lives in [gfvioli/agent-skills](https://github.com/gfvioli/agent-skills) (MIT).
- Third-party facts and short quotes are cited to their sources in each note's References section.
