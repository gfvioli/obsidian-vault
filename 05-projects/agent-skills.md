---
id: agent-skills
aliases:
  - gfvioli/agent-skills
  - "My skills repo"
tags:
  - project
  - ai
type: project
status: active
area: ai
project: agent-skills
created: 2026-12-23
local_path: ~/code/mine/agent-skills
repo: https://github.com/gfvioli/agent-skills
---
# agent-skills

**Up:** [[Agentic AI MOC]]

## What it is
My personal [[Agent Skills]] in one public repo: one directory per skill under `skills/`, each with a `SKILL.md` and optional `scripts/`, `references/`, `assets/`. Packaged as a [[pi]] package (`package.json` → `pi.skills`). MIT licensed.

## Skills
| Skill | What it does |
|---|---|
| `second-brain-notes` | create, verify, search and sync this vault (moved here from `obsidian_vault/skills/` on 2026-12-23, history preserved) |

## Setup
```bash
git clone https://github.com/gfvioli/agent-skills.git ~/code/mine/agent-skills
pi install ~/code/mine/agent-skills          # loaded in place; /reload after edits
alias vsync="$HOME/code/mine/agent-skills/skills/second-brain-notes/scripts/sync.sh"   # in dotfiles
```

## Decisions
- Skills live outside the vault: tooling and notes are versioned (and licensed) separately; no symlinks inside the git-synced vault.
- Third-party skills are installed as separate, pinned pi packages after review, not copied in.
- Skills stay model-invocable (no `disable-model-invocation`): pi only loads names and descriptions up front.

## Next / ideas
- [ ] Review `anthropics/skills` (e.g. `skill-creator`, `mcp-builder`) before installing a pinned subset
- [ ] Per-OS dotfiles branches: carry the `vsync` alias change to the other OS branches

## Related
- [[Agent Skills]]
- [[pi]]
- [[Dotfiles]]

## References
- GitHub, [gfvioli/agent-skills](https://github.com/gfvioli/agent-skills)
- [Agent Skills specification](https://agentskills.io/specification)
