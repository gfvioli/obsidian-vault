---
id: "How This Vault Works"
aliases:
  - "Vault Guide"
  - Workflow
tags:
  - meta
type: meta
status: evergreen
area: ""
project: ""
created: 2026-12-15
---
# How This Vault Works

**Up:** [[Home]]

## Folders
| Folder | Purpose |
|---|---|
| `00-inbox/` | Fast capture. No structure, no guilt. Everything new lands here. |
| `01-zettelkasten/` | Atomic, permanent notes: **one concept per note**, written in my own words. |
| `02-maps/` | Maps of Content (MOCs): hub notes that link related notes together. |
| `03-sources/` | One note per course / video / book / article. Raw notes + links to extracted zettels. |
| `04-daily/` | Daily notes (log, what I learned). |
| `05-projects/` | Active projects (repos, goals, log, TODOs). Link them to the zettels they use. |
| `templates/` | Zettel, MOC, Source, Daily templates. |
| `attachments/` | Images, diagrams, PDFs. |

## The loop (capture → process → connect)
1. **Capture**: watching a video or debugging something? Dump it in `00-inbox/` (or in the daily note).
2. **Process** (weekly, ~20 min): for each inbox note either
   - delete it (it wasn't worth it), or
   - rewrite it as an atomic note in `01-zettelkasten/` using the **Zettel** template.
3. **Connect**: every zettel must have
   - an **Up:** link to at least one MOC,
   - at least 2 links under **Related**,
   - tags for the domain (`k8s`, `networking`, `security`, …),
   - a **References** section: official docs/specs/papers, with `[^n]` footnotes on specific or time-sensitive claims (renames, versions, prices).
4. **Grow**: change `status` from `seedling` → `budding` → `evergreen` as the note matures.

## Rules of thumb
- **Link, don't nest.** Folders are for workflow state, links are for meaning.
- **Title = the concept** (`ArgoCD`, `DNS`, `Kubernetes Service`). This makes `[[links]]` natural.
- If a note gets long and covers 2+ ideas, **split it**.
- If you link to a note that doesn't exist yet, that's fine. It's a TODO for your future self (`check_vault.py` lists them under "Unwritten notes"; in Obsidian they show as ghost nodes in the graph).
- **Ask your notes**: agents with the skill can answer questions from this vault and cite the notes they used.
- Seed notes in this vault were bootstrapped by an AI and are marked `seedling`. **Rewrite them in your own words** as you review them; that's where the learning happens.

## Tags
`#k8s` `#containers` `#gitops` `#ci-cd` `#iac` `#networking` `#security` `#observability` `#data` `#ai` `#cloud` `#tools/terminal` `#moc` `#source` `#project`

## Syncing between devices (git, main only)
The vault is the GitHub repo `gfvioli/obsidian-vault`, with one branch (`main`) on every device. Run the sync script when you **start** and **finish** a session:
```bash
vsync                       # auto message: "vault sync: <host> <date>"
vsync "add k8s notes"
```
It scans for secrets (gitleaks), commits everything, pulls with rebase, scans again, and pushes. If a secret is found or there's a conflict it stops and pushes nothing. `vsync --status` previews what would be committed (with the scan); `vsync --pull` only pulls. Agents (pi) pull before working, then review the changes for private information and **ask me before committing**. `vsync` is an alias: `alias vsync=~/code/mine/agent-skills/skills/second-brain-notes/scripts/sync.sh`.

## Agent skill
`second-brain-notes` is an [Agent Skill](https://agentskills.io/specification) with the agent-facing version of these rules, plus scripts. It lives in my skills repo, not in the vault: `~/code/mine/agent-skills/skills/second-brain-notes` ([gfvioli/agent-skills](https://github.com/gfvioli/agent-skills)).
- `scripts/check_vault.py`: broken links, orphans, YAML, footnotes, missing References/Up
- `scripts/check_urls.sh`: dead or redirected external links
- `scripts/normalize_frontmatter.sh`: apply obsidian.nvim frontmatter formatting safely
- `scripts/sync.sh`: commit + pull + push (see above)

The repo is installed in pi as a local package (`pi install ~/code/mine/agent-skills`), so pi offers the skill automatically (or force it with `/skill:second-brain-notes`). Edit it in the skills repo; `/reload` in a running session picks up changes. The scripts find the vault through `$OBSIDIAN_VAULT_PATH` (default `~/obsidian_vault`).

## Neovim (obsidian.nvim)
- `<leader>zn` new note → `00-inbox/` (Zettel template, filename = title)
- `<leader>zo` open · `<leader>zs` search · `<leader>zd` daily note · `<leader>zb` backlinks · `<leader>zt` insert template
- `<CR>` on a link follows it, on a checkbox toggles it
- Full list in [[Neovim]]

## References
- [Zettelkasten.de: Introduction](https://zettelkasten.de/introduction/)
- [Linking Your Thinking: Maps of Content](https://www.linkingyourthinking.com/)
- [Obsidian: Bases](https://obsidian.md/help/bases)
- [obsidian-nvim/obsidian.nvim](https://github.com/obsidian-nvim/obsidian.nvim)
