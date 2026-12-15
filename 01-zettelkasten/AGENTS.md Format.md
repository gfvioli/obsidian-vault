---
id: "AGENTS.md Format"
aliases:
  - "AGENTS.md format"
  - CLAUDE.md
  - "Context files"
tags:
  - ai
  - standard
type: zettel
status: seedling
area: ai
project: ""
created: 2026-12-15
---
# AGENTS.md Format

**Up:** [[Agentic AI MOC]]

## What it is
A simple open format: a Markdown file at the root of a repo (and optionally in subfolders) with instructions for coding agents, a **README for agents**. Originated at OpenAI; now a founding project of the Agentic AI Foundation alongside [[MCP]][^aaif].

## What to put in it
- Setup & commands: `uv sync`, `just test`, `ruff check`
- Conventions: code style, naming, commit message format
- Boundaries: "never commit", "don't touch `vendor/`"
- Architecture pointers: where things live

Real example: `~/adk-recipes/AGENTS.md` ("say *recipe* not *sample*", "never `git commit` unless explicitly asked", "don't use deprecated Gemini models").

## Who reads it
Most harnesses: [[pi]] (context files), [[opencode]], Codex, Gemini CLI, Cursor, Copilot… [[Claude Code]] uses `CLAUDE.md` (many repos symlink one to the other). `~/garmin-connect-mcp` has a `CLAUDE.md`.

## Tips
- Keep it short. It's loaded **every** session (always-on context cost).
- Move rarely needed procedures to [[Agent Skills]].
- It's like `CONTRIBUTING.md`: write what a new teammate needs on day one.

## Related
- [[Agent Skills]]
- [[Context Engineering]]

## References
[^aaif]: MCP blog, [MCP joins the Agentic AI Foundation](https://blog.modelcontextprotocol.io/posts/2025-12-09-mcp-joins-agentic-ai-foundation/).
- [agents.md](https://agents.md/)
- [agentsmd/agents.md on GitHub](https://github.com/agentsmd/agents.md)
