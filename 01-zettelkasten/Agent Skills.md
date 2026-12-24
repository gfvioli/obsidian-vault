---
id: "Agent Skills"
aliases:
  - Skills
  - SKILL.md
  - agentskills.io
tags:
  - ai
  - standard
type: zettel
status: seedling
area: ai
project: ""
created: 2026-12-15
---
# Agent Skills

**Up:** [[Agentic AI MOC]]

## What it is
An open format ([agentskills.io](https://agentskills.io/specification)) for packaging **specialized know-how** for agents: a directory with a `SKILL.md` (YAML frontmatter + instructions) and optional `scripts/`, `references/`, `assets/`.

```
k8s-debug/
├── SKILL.md          # required
├── scripts/collect.sh
└── references/common-errors.md
```
```markdown
---
name: k8s-debug
description: Diagnose failing Kubernetes workloads (CrashLoopBackOff, ImagePullBackOff, pending pods). Use when a pod or deployment is unhealthy.
---
# Kubernetes debugging
1. Run `scripts/collect.sh <namespace>` ...
```
Frontmatter: `name` (lowercase-hyphens, ≤64 chars) and `description` (≤1024 chars, what + **when**) are required; `license`, `compatibility`, `metadata` are optional.[^spec]

## How it works: progressive disclosure
1. At startup the harness puts only **name + description** of each skill in the system prompt (cheap)
2. When a task matches, the model **reads `SKILL.md`** (and later only the reference files it needs)
3. Scripts run via the agent's normal tools

That's why the **description is everything**: it's the routing signal. See [[Context Engineering]].

## Who supports it
[[pi]] (`/skill:name`, user/project skill dirs), [[Claude Code]], [[OpenClaw]] (plus the ClawHub registry), [[Microsoft Foundry]] agents, Google's adk-recipes **plugins** (`SKILL.md` + `EVAL.yaml`), and more.

## Skill vs MCP vs AGENTS.md vs prompt template
| Use… | when you need… |
|---|---|
| **Skill** | a reusable *procedure/knowledge pack* (+ scripts) loaded only when relevant |
| **[[MCP]] server** | a live integration (API, DB, auth, state) usable by many apps |
| **[[AGENTS.md Format|AGENTS.md]]** | always-on project conventions ("use uv", "run `just test`") |
| **Prompt template** | a reusable message you trigger yourself (pi `/template`) |

## Managing skills: my setup (Dec 2026)
- **One repo for my own skills**: [gfvioli/agent-skills](https://github.com/gfvioli/agent-skills), one directory per skill under `skills/` (first one: `second-brain-notes`, moved out of the vault so tooling and notes are versioned separately).
- **Installed as a pi package**: the repo has a `package.json` with `"pi": {"skills": ["./skills"]}` and is installed with `pi install ~/code/mine/agent-skills`. A local path is loaded in place, so edits are live after `/reload`; other machines use `pi install git:github.com/gfvioli/agent-skills`[^pkgs].
- **Third-party skills stay separate**: install another repo as its own package, pinned to a commit, with a filter to load only some skills; never vendor them without reviewing (skills can tell the agent to run scripts). Example source: `anthropics/skills` (reviewed later, not installed).
- **Lazy by design**: only names + descriptions sit in the prompt, so an "always installed" skill costs about one description. `disable-model-invocation: true` removes even that (explicit `/skill:` only).
- Don't symlink skill repos *into* a git-synced vault: git stores the symlink as a path that breaks on other devices.

## Related
- [[AGENTS.md Format|AGENTS.md]]
- [[MCP]]
- [[pi]]: skills are pi resources, installable via pi packages

## References
[^spec]: [Agent Skills specification](https://agentskills.io/specification), frontmatter table.
[^pkgs]: pi docs, `docs/packages.md` and `docs/skills.md` (local install, pi 1.11.0).
- [Agent Skills specification](https://agentskills.io/specification)
- [Anthropic: Equipping agents for the real world with Agent Skills](https://www.anthropic.com/research/equipping-agents-for-the-real-world-with-agent-skills)
