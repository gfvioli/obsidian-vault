---
id: "Claude Code"
aliases:
  - claude-code
  - CLAUDE.md
  - "Claude Agent SDK"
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
# Claude Code

**Up:** [[Agentic AI MOC]]

## What it is
Anthropic's agentic coding harness (terminal + IDE integrations). Reads `CLAUDE.md` for project instructions, supports [[MCP]], [[Agent Skills]], sub-agents, hooks and slash commands. I have it configured too (`~/.claude/`).

## Claude Agent SDK
Anthropic exposes the same harness as a **library** (Python/TypeScript) to build your own agents. It's a good example of the harness/framework boundary blurring ([[Agent Harness]]). [[Microsoft Foundry]] can run Claude Agent SDK agents as *hosted agents*.

## Related
- [[Coding Agents]]
- [[pi]]
- [[AGENTS.md Format|AGENTS.md]] (`CLAUDE.md` is the Claude-specific equivalent)

## References
- [Claude Code docs](https://code.claude.com/docs/en/overview)
- [Claude Agent SDK](https://code.claude.com/docs/en/agent-sdk/overview)
