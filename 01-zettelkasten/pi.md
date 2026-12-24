---
id: pi
aliases:
  - "pi coding agent"
  - pi.dev
  - "Pi harness"
tags:
  - ai
  - tools
  - harness
type: zettel
status: seedling
area: ai
project: ""
created: 2026-12-15
---
# pi

**Up:** [[Agentic AI MOC]] · [[Terminal Workflow MOC]]

## What it is
A **minimal, extensible agent harness** for the terminal (`@earendil-works/pi-coding-agent`, by Mario Zechner / earendil-works; site pi.dev). You give it a goal and a working folder; it reads files, runs commands, edits content and works through multi-step tasks. **It's the harness that bootstrapped this vault**, with Claude Opus 5.5 as the model.

## Philosophy
"Adapt pi to your workflows, not the other way around." It ships strong defaults but deliberately **skips** features like sub-agents and plan mode[^pireadme]. You add them with extensions/packages (or ask pi to build them).

## Anatomy (maps to [[Agent Harness]])
| Piece | In pi |
|---|---|
| Loop | prompt → model streams text + tool calls → pi executes → results → next turn ([[Agent Loop]]) |
| Built-in tools | `read`, `bash`, `edit`, `write` (+ optional **codemode**: the model writes a JS script in a QuickJS sandbox that calls tools in parallel and filters results) |
| Context | base system prompt + **context files** (`AGENTS.md`/`CLAUDE.md`) + tool defs + skill index ([[Context Engineering]]) |
| Sessions | JSONL files forming a **tree** (branches); `/tree`, `/fork`, `/clone`, `/compact` (summaries replace old messages but originals are kept) |
| Models | many providers; `/login` for subscriptions/API keys, `/model`, `/thinking`; local llama.cpp |
| Extensibility | **extensions** (TypeScript: tools, commands, event hooks, UI, providers), **[[Agent Skills]]**, **prompt templates**, **themes**, bundled as **pi packages** (npm/git) |
| [[MCP]] | `pi mcp add …`, `/mcp`; tools named `mcp__server__tool` |
| Interfaces | TUI, `pi -p` (print), `--mode json` (JSONL events), `--mode rpc`, TypeScript **SDK** |

## Daily use
```bash
pi                                   # interactive in the current dir
pi -c                                # continue last session
pi -r                                # pick a session to resume
pi -p "Summarize this repository"    # one-shot
git diff | pi -p "Review this change"
pi mcp add docs --url https://... ; pi mcp list
```
In-session: `/model`, `/login`, `/tree`, `/fork`, `/compact`, `/skill:name`, `/mcp`, `/reload`, `/trust`, `/export`, `/share`.

## Security model (read this)
Tools run with **my user's OS permissions**; pi does *not* ask before every tool call[^pisec]. **Project trust** only controls whether project resources (settings, extensions, skills, MCP config) load; it isn't a sandbox. For untrusted repos, use a container (see pi's containerization docs) and keep [[Agent Security]] in mind.

## Ecosystem
- [[OpenClaw]] began as a real-world integration of pi (credited in its README)
- Public pi session datasets on Hugging Face (`badlogicgames/pi-mono`)

## Related
- [[agent-skills]]: my skills, installed as a pi package
- [[Coding Agents]]
- [[opencode]]
- [[Claude Code]]

## References
[^pireadme]: pi README, [github.com/earendil-works/pi](https://github.com/earendil-works/pi).
[^pisec]: pi docs, `security.md` (local copy in the pi install).
- [pi.dev](https://pi.dev/)
- [pi on GitHub](https://github.com/earendil-works/pi)
- [pi on npm](https://www.npmjs.com/package/@earendil-works/pi-coding-agent)
- [Local docs (this machine)](file:///home/gfvioli/.pi/agent/install/releases/1.10.0/node_modules/@earendil-works/pi-coding-agent/docs/index.md)
