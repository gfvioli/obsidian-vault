---
name: second-brain-notes
description: Create, extend, verify and maintain notes in Gian's Obsidian second-brain vault (~/obsidian_vault, Zettelkasten + Maps of Content). Use when asked to write or update notes, add a topic/section to the vault, add citations or references, process the inbox, or check vault health (broken links, orphans, frontmatter, dead URLs).
---

# Second-brain notes

The vault lives at `$OBSIDIAN_VAULT_PATH` (default `~/obsidian_vault`). Read `How This Vault Works.md` in the vault root first: it's the human-facing guide. This skill is the agent-facing version.

## Core rules
1. **Inspect before writing.** List what already exists (`ls 01-zettelkasten 02-maps`, `rg -l "topic"`). Extend existing notes instead of duplicating them. Personalize with the user's real setup (dotfiles, repos in `~`, installed tools) when relevant. Never read `.env` files or secrets.
2. **One concept per note** in `01-zettelkasten/`, filename = concept title (`Kubernetes Service.md`). Hubs (MOCs) go in `02-maps/`, sources in `03-sources/`, projects in `05-projects/`. Full conventions: [references/conventions.md](references/conventions.md).
3. **Every note is connected**: an `**Up:**` link to at least one MOC, ≥2 links under `## Related`, and the MOC links back. New MOCs get linked from `Home.md`. Zero orphans.
4. **Every note cites sources**: a `## References` section with official docs/specs/papers, plus `[^key]` footnotes on specific or time-sensitive claims (renames, versions, prices, governance). Process: [references/research-and-citations.md](references/research-and-citations.md).
5. **Verify, don't recall.** Fetch current docs/READMEs (`gh api repos/<owner>/<repo>/readme -H "Accept: application/vnd.github.raw"`, `curl` + strip HTML, local docs). Things in AI/cloud get renamed constantly. If you can't verify a claim, hedge it explicitly or leave it out.
6. **AI-written notes are `status: seedling`.** The user rewrites them in their own words and promotes them to `budding` → `evergreen`. Never mark your own notes evergreen.
7. **Don't commit** unless the user explicitly asks. The vault is its own git repo.

## Workflow
1. Plan: list the notes to create/update and which MOC each hangs from. For a new domain, create a MOC first (a "where does X fit" table works great for confusing landscapes).
2. Research: gather facts and URLs (see the research reference).
3. Write: frontmatter + body following `templates/Zettel.md` (structure in the conventions reference). For bulk writing, use a shell helper that emits the frontmatter, then a heredoc per note.
4. Wire up: update MOCs, `Home.md`, and the `## Related` sections of neighboring notes (backlinks).
5. Check: run the scripts below and fix everything they report.
6. Normalize: run `scripts/normalize_frontmatter.sh <files...>` so obsidian.nvim's frontmatter formatting is applied once (avoids noisy diffs later).
7. Report: summarize what was created, what was verified vs. from memory, and anything that needs the user's attention.

## Scripts (run from anywhere)
| Script | What it does |
|---|---|
| `python3 scripts/check_vault.py` | broken `[[links]]`, orphan notes, invalid YAML, footnote mismatches, notes missing `## References` or `**Up:**` |
| `scripts/check_urls.sh [file...]` | fetches every external URL (parallel); 403/429 are re-checked through the Wayback Machine; prints redirects so you can store canonical URLs |
| `scripts/normalize_frontmatter.sh <file...>` | saves notes through obsidian.nvim headless, then verifies the note bodies are byte-identical |

## Gotchas learned the hard way
- A note named `AGENTS.md.md` breaks `[[AGENTS.md]]`: Obsidian treats `.md` as the extension. Name it `AGENTS.md Format` and link `[[AGENTS.md Format|AGENTS.md]]`.
- Don't put a footnote marker right before a colon (`X[^a]: text` looks like a definition). Put it at the end of the phrase.
- Wiki links inside inline code (`` `[[link]]` ``) are not links. The checker ignores `link`/`links` placeholders.
- obsidian.nvim rewrites inline YAML lists (`[a, b]`) as block lists on save, which is why the normalize step exists.
- Sites like cloudflare.com, npmjs.com and oreilly.com return 403 to scripts; that isn't a dead link (check_urls.sh handles it).
