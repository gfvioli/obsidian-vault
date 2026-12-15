---
name: second-brain-notes
license: MIT
compatibility: Requires git, python3 (+ PyYAML), gitleaks (secret scan), and optionally nvim with obsidian.nvim and curl.
description: Create, extend, verify, search and maintain Gian's Obsidian second-brain vault (~/obsidian_vault, Zettelkasten + Maps of Content). Use when asked to answer a question from the vault or "my notes" (knowledge base), write or update notes, add a topic/section to the vault, add citations or references, process the inbox, check vault health (broken links, orphans, frontmatter, dead URLs), or sync the vault with GitHub.
---

# Second-brain notes

The vault lives at `$OBSIDIAN_VAULT_PATH` (default `~/obsidian_vault`). Read `How This Vault Works.md` in the vault root first: it's the human-facing guide. This skill is the agent-facing version.

## Why this vault exists (shapes every rule)
Gian has an eidetic memory: **his own notes act as memory triggers**, and writing them is how he pays enough attention to remember. The vault also tracks how his understanding of a topic grows, and it's a **knowledge base agents retrieve from**. Consequences:
- Notes in **his words are precious**. Never rewrite `budding`/`evergreen` notes in your words: append clearly marked sections (`## Agent additions (YYYY-MM-DD)`) or propose edits in chat.
- Prefer **extending** an existing note (new facts, new links) over creating parallel ones: learning should compound in one place.

## ⚠️ Sync protocol: pull freely, commit only with approval
The vault is a git repo (`github.com/gfvioli/obsidian-vault`, **main-only**, shared by several devices, and it **may become public**). `scripts/sync.sh` runs a gitleaks secret scan before every commit and push, but a scanner can't recognize private *information*, so you must.

**Before any vault work:**
1. `scripts/sync.sh --status`: shows local changes, ahead/behind, and scans pending changes for secrets.
2. No local changes → `scripts/sync.sh --pull`. Local changes exist (the user's own unsynced edits) → don't commit them; tell the user, then `scripts/sync.sh --pull` (autostash keeps their edits).

**After the work (before any commit):**
1. Run the checks (`check_vault.py`), then `scripts/sync.sh --status` and read the full `git diff` (plus new untracked files).
2. **Privacy review.** Look for anything that shouldn't be in a possibly-public repo:
   - credentials: tokens, keys, passwords, connection strings, `.env` content (even partial)
   - work/employer information: internal hostnames, IPs, URLs, repo or project names, customers, incidents, architecture, anything from a work device that looks confidential
   - personal data: addresses, phone numbers, health, finances, other people's private info
   - verbatim copies of paid or copyrighted material (course transcripts, slides, book passages); paraphrased notes in the user's words are fine
   - local details beyond the usual (usernames, absolute paths, machine names) when not needed
3. **Ask the user before committing.** Show: the files changed (one line each), privacy review results ("nothing found" or each specific concern), and the proposed commit message. Wait for an explicit yes.
4. Only then: `scripts/sync.sh "<message>"`.

**Never:** commit without approval, bypass or weaken the secret scan (`gitleaks:allow`, `.gitleaksignore`) unless the user confirms a false positive, force-push, switch branches, or resolve conflicts on your own. On any error or conflict: stop and show the output.

## Core rules
1. **Inspect before writing.** List what already exists (`ls 01-zettelkasten 02-maps`, `rg -l "topic"`). Extend existing notes instead of duplicating them. Personalize with the user's real setup (dotfiles, repos in `~`, installed tools) when relevant. Never read `.env` files or secrets.
2. **One concept per note** in `01-zettelkasten/`, filename = concept title (`Kubernetes Service.md`). Hubs (MOCs) go in `02-maps/`, sources in `03-sources/`, projects in `05-projects/`. Full conventions: [references/conventions.md](references/conventions.md).
3. **Every note is connected**: an `**Up:**` link to at least one MOC, ≥2 links under `## Related`, and the MOC links back. New MOCs get linked from `Home.md`. Zero orphans, except `README.md` (the GitHub landing page: intentionally no frontmatter and no incoming links; the checker exempts it).
   - **Links to unwritten notes are allowed and intentional**: they're Gian's TODO list for completing the map (`check_vault.py` lists them as "Unwritten notes"). Never delete or "fix" them. Do fix `CASE`/`TYPO?` findings, which are mistakes.
4. **Every note cites sources**: a `## References` section with official docs/specs/papers, plus `[^key]` footnotes on specific or time-sensitive claims (renames, versions, prices, governance). Process: [references/research-and-citations.md](references/research-and-citations.md).
5. **Verify, don't recall.** Fetch current docs/READMEs (`gh api repos/<owner>/<repo>/readme -H "Accept: application/vnd.github.raw"`, `curl` + strip HTML, local docs). Things in AI/cloud get renamed constantly. If you can't verify a claim, hedge it explicitly or leave it out.
6. **AI-written notes are `status: seedling`.** The user rewrites them in their own words and promotes them to `budding` → `evergreen`. Never mark your own notes evergreen.
7. **Git only through `scripts/sync.sh`**, following the sync protocol above (approval before every commit). No manual commits, branches, rebases or force pushes unless the user explicitly asks.

## Knowledge-base mode (answering questions from the vault)
When asked "what do my notes say about X", "remind me how Y works", etc.:
1. Run `scripts/sync.sh --pull` (get the latest from other devices; never commit in this mode).
2. Search titles, aliases and bodies: `rg -il "X" --glob '*.md'`, `rg -i "^  - .*X" --glob '*.md'` (aliases), then read the best matches and follow their `[[links]]` one hop.
3. Answer **from the notes first**, citing them as `[[Note Name]]`. Clearly separate "your notes say…" from anything you add from outside knowledge (and cite that).
4. Point out gaps, stale facts, or unwritten-note links related to the question, and offer to create or extend notes. Don't modify the vault unless asked.

## Workflow
0. Sync: `scripts/sync.sh --status`, then `--pull` (see the sync protocol).
1. Plan: list the notes to create/update and which MOC each hangs from. For a new domain, create a MOC first (a "where does X fit" table works great for confusing landscapes).
2. Research: gather facts and URLs (see the research reference).
3. Write: frontmatter + body following `templates/Zettel.md` (structure in the conventions reference). For bulk writing, use a shell helper that emits the frontmatter, then a heredoc per note.
4. Wire up: update MOCs, `Home.md`, and the `## Related` sections of neighboring notes (backlinks).
5. Check: run the scripts below and fix everything they report.
6. Normalize: run `scripts/normalize_frontmatter.sh <files...>` so obsidian.nvim's frontmatter formatting is applied once (avoids noisy diffs later).
7. Privacy review and **ask the user**; on approval, `scripts/sync.sh "<what changed>"`.
8. Report: summarize what was created, what was verified vs. from memory, and anything that needs the user's attention.

## Scripts (run from anywhere)
| Script | What it does |
|---|---|
| `scripts/sync.sh ["message"]` | secret scan → commit all → pull --rebase → secret scan of unpushed commits → push; exit 1 conflict, 3 secret found |
| `scripts/sync.sh --status` / `--pull` | read-only status + secret scan of pending changes / pull only (autostash), never commits |
| `python3 scripts/check_vault.py [--strict]` | `CASE`/`TYPO?` links, orphans, invalid YAML, footnote mismatches, missing `## References` or `**Up:**`; lists unwritten-note links (TODOs; `--strict` fails on them) |
| `scripts/check_urls.sh [file...]` | fetches every external URL (parallel); 403/429 are re-checked through the Wayback Machine; prints redirects so you can store canonical URLs |
| `scripts/normalize_frontmatter.sh <file...>` | saves notes through obsidian.nvim headless, then verifies the note bodies are byte-identical |

## Gotchas learned the hard way
- A note named `AGENTS.md.md` breaks `[[AGENTS.md]]`: Obsidian treats `.md` as the extension. Name it `AGENTS.md Format` and link `[[AGENTS.md Format|AGENTS.md]]`.
- Don't put a footnote marker right before a colon (`X[^a]: text` looks like a definition). Put it at the end of the phrase.
- Wiki links inside inline code (`` `[[link]]` ``) are not links. The checker ignores `link`/`links` placeholders.
- `README.md` is for GitHub: keep it free of frontmatter and wiki links (use relative Markdown links with `%20` for spaces), and update it when folders, workflow or setup steps change.
- obsidian.nvim rewrites inline YAML lists (`[a, b]`) as block lists on save, which is why the normalize step exists.
- Sites like cloudflare.com, npmjs.com and oreilly.com return 403 to scripts; that isn't a dead link (check_urls.sh handles it).
