---
id: "Agent Harness"
aliases:
  - Harness
  - "Agent runtime"
  - Scaffold
tags:
  - ai
  - concept
type: zettel
status: seedling
area: ai
project: ""
created: 2026-12-15
---
# Agent Harness

**Up:** [[Agentic AI MOC]]

## What it is
The **program around the model** that turns it into a usable agent. If the model is the engine, the harness is the rest of the car.

## What a harness does
| Responsibility | Example in [[pi]] |
|---|---|
| Run the [[Agent Loop]] | send request → execute tool calls → repeat |
| Provide tools | built-in `read`, `bash`, `edit`, `write`; [[MCP]] servers; extensions |
| Assemble context | system prompt, `AGENTS.md`/context files, skill descriptions, history ([[Context Engineering]]) |
| Manage sessions | JSONL session tree, branching, resume, **compaction** |
| Permissions & trust | project trust, which tools are enabled ([[Agent Security]]) |
| Talk to models | providers, API keys/subscriptions, model switching |
| UI | TUI, print/JSON mode, RPC, SDK |
| Extensibility | skills, prompt templates, extensions, themes, packages |

## Why harness choice matters as much as the model
The same model performs very differently depending on tool design, prompts and context management. "Claude in Claude Code" vs "Claude in pi" vs "Claude in opencode" = the same brain, different bodies.

## Examples
[[pi]], [[opencode]], [[Claude Code]], OpenAI Codex CLI, Gemini CLI, Goose (Block), Cursor/Copilot agent modes, see [[Coding Agents]].
Products can **embed** harnesses: [[OpenClaw]] treats harnesses (Claude, Codex, …) as swappable plugins.

## Harness vs framework
A harness is an *application* (opinionated, ready to use). A framework ([[Agent Frameworks]]) is a *library* to build your own. Some do both (pi SDK, Claude Agent SDK = Claude Code's harness as a library).

## Related
- [[Agentic AI Stack]]
- [[Coding Agents]]

## References
- [pi on GitHub](https://github.com/earendil-works/pi)
- [Anthropic: Effective harnesses for long-running agents](https://www.anthropic.com/research/effective-harnesses-for-long-running-agents)
