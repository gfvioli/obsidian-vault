---
id: "Coding Agents"
aliases:
  - "AI coding assistants"
  - "Coding harnesses"
tags:
  - ai
  - tools
type: zettel
status: seedling
area: ai
project: ""
created: 2026-12-15
---
# Coding Agents

**Up:** [[Agentic AI MOC]]

Coding agents are [[Agent Harness|harnesses]] specialized for software work: read/edit files, run shell commands, use git, run tests.

| Harness | Vendor / license | Models | Notes |
|---|---|---|---|
| [[pi]] | earendil-works, OSS | any provider (subscriptions, API keys, local) | minimal + extensible; SDK/RPC |
| [[opencode]] | Anomaly, OSS | any provider | TUI + desktop; build/plan agents |
| [[Claude Code]] | Anthropic | Claude | `CLAUDE.md`, sub-agents, hooks; Claude Agent SDK |
| Codex CLI | OpenAI, OSS | OpenAI models | |
| Gemini CLI | Google, OSS | Gemini | installed here via [[mise]] (`npm:@google/gemini-cli`) |
| Goose | Block → Agentic AI Foundation, OSS | any | general-purpose, MCP-first |
| IDE agents | Cursor, GitHub Copilot agent mode, Windsurf… | various | editor-integrated |

## How to choose
1. **Model access**: which subscriptions/API keys do you have? Provider-agnostic harnesses (pi, opencode) let you switch.
2. **Opinionated vs minimal**: built-in plan mode/sub-agents vs build-your-own.
3. **Automation**: headless/print modes and SDKs for [[CI-CD]] (e.g. `git diff | pi -p "review"`).
4. **Security**: sandboxing story, permission prompts ([[Agent Security]]).

## Shared conventions that make switching painless
[[AGENTS.md Format|AGENTS.md]], [[Agent Skills]], [[MCP]] servers: invest in these, not in one harness's proprietary config.

## Related
- [[Agent Harness]]
- [[OpenClaw]]

## References
- [OpenAI Codex CLI](https://github.com/openai/codex)
- [Gemini CLI](https://github.com/google-gemini/gemini-cli)
- [goose](https://github.com/aaif-goose/goose)
