---
id: "Agentic AI Stack"
aliases:
  - "AI agent layers"
  - "Agent stack"
tags:
  - ai
  - concept
type: zettel
status: seedling
area: ai
project: ""
created: 2026-12-15
---
# Agentic AI Stack

**Up:** [[Agentic AI MOC]]

## The layered mental model
```
┌──────────────────────────────────────────────────────────────────────┐
│ PRODUCTS / ASSISTANTS   OpenClaw, ChatGPT, M365 Copilot, Gemini app   │ what end users touch
├──────────────────────────────────────────────────────────────────────┤
│ PLATFORMS               Microsoft Foundry, Gemini Enterprise Agent    │ host, scale, secure,
│                         Platform, AWS Bedrock AgentCore               │ observe (managed)
├──────────────────────────────────────────────────────────────────────┤
│ FRAMEWORKS / SDKs       Google ADK, Microsoft Agent Framework,        │ build YOUR OWN agent
│                         LangGraph, OpenAI Agents SDK, Claude Agent SDK│ in code
├──────────────────────────────────────────────────────────────────────┤
│ HARNESSES               pi, opencode, Claude Code, Codex CLI,         │ ready-made agent:
│                         Gemini CLI                                    │ loop + tools + UI
├──────────────────────────────────────────────────────────────────────┤
│ AGENT = MODEL + INSTRUCTIONS + TOOLS + LOOP (+ memory)                │ the core idea
├──────────────────────────────────────────────────────────────────────┤
│ MODELS                  Claude, GPT, Gemini, Llama, Qwen…             │ the brain (stateless)
└──────────────────────────────────────────────────────────────────────┘
   Cross-cutting standards:
   • MCP          agent ↔ tools & data
   • A2A          agent ↔ agent
   • Agent Skills packaged instructions loaded on demand
   • AGENTS.md    project instructions for coding agents
   • OpenTelemetry GenAI conventions: tracing
   Knowledge & grounding: RAG, memory, ontology / semantic layer
```

## Key insights
1. **The model does nothing by itself.** It only produces text, which may include a structured request to call a tool ([[Tool Calling]]). Some program must execute that call and feed the result back: that program is the **harness** or the **framework's runner**.
2. **Harness vs framework is "app vs library".** A harness ([[pi]], [[opencode]]) is an agent you *use*. A framework ([[Google ADK]], [[Microsoft Agent Framework]]) is a library you *build* agents with. Lines blur: pi has an SDK, ADK ships `adk web`, and harnesses can be embedded in products ([[OpenClaw]]).
3. **Platforms are just "where it runs in prod"**, like choosing Kubernetes vs Cloud Run for a web app. [[Microsoft Foundry]] can even host agents built with other frameworks (LangGraph, Claude Agent SDK…).
4. **Protocols decouple the layers.** [[MCP]] means a tool written once works in Claude, pi, VS Code, Foundry… [[A2A]] means an ADK agent can call a Foundry agent.
5. **Most "new" things are context management.** Skills, memory, RAG, ontologies, compaction, sub-agents: all are ways to get *the right tokens* into a finite context window ([[Context Engineering]]).

## Concrete example: this vault was written by…
| Layer | Value |
|---|---|
| Model | Claude Opus 5.5 (Anthropic) |
| Harness | [[pi]] 1.10.0 in my terminal |
| Tools | `read`, `bash`, `edit`, `write` (pi built-ins) |
| Context | system prompt + pi docs paths + my messages + tool results |
| Loop | model asks for a tool → pi runs it → result goes back → repeat until done |

## Related
- [[AI Agent]]
- [[Agent Harness]]
- [[AI Naming Confusion]]

## References
- [Anthropic: Building effective agents](https://www.anthropic.com/research/building-effective-agents)
- [Model Context Protocol](https://modelcontextprotocol.io/)
- [A2A protocol](https://a2a-protocol.org/)
- [Agent Skills](https://agentskills.io/)
- [pi docs: How pi works](https://github.com/earendil-works/pi)
