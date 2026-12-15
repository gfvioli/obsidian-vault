---
id: "Agent Frameworks"
aliases:
  - "Agent SDKs"
  - LangGraph
  - "OpenAI Agents SDK"
  - CrewAI
tags:
  - ai
  - framework
type: zettel
status: seedling
area: ai
project: ""
created: 2026-12-15
---
# Agent Frameworks

**Up:** [[Agentic AI MOC]]

Frameworks are **libraries to build your own agents** (vs [[Agent Harness|harnesses]], which are ready-made agents).

| Framework | By | Languages | Sweet spot |
|---|---|---|---|
| [[Google ADK]] | Google | Py, Java, Go, TS, Kotlin | Gemini/Google Cloud, workflows + agents, A2A |
| [[Microsoft Agent Framework]] | Microsoft | Py, .NET, Go | enterprise, Azure/[[Microsoft Foundry]], graph workflows |
| LangGraph (LangChain) | LangChain | Py, JS | explicit state graphs; huge ecosystem |
| OpenAI Agents SDK | OpenAI | Py, JS | lightweight agents + handoffs + guardrails |
| Claude Agent SDK | Anthropic | Py, TS | [[Claude Code]]'s harness as a library |
| pi SDK | earendil-works | TS | embed [[pi]] sessions in your app |
| CrewAI, Pydantic AI, LlamaIndex, smolagents… | various | Py | role-based crews, typed agents, RAG-heavy, minimal |

## What they all provide
Model clients · tool definitions ([[Tool Calling]]) · the [[Agent Loop]] runner · sessions/state/memory · multi-agent orchestration · tracing hooks · (often) a dev UI and eval tooling.

## How to choose
1. **Where will it run?** Azure → MAF; Google Cloud → ADK; anywhere → any (they're containers, see [[Agent Platforms]]).
2. **Language** of your team (.NET → MAF).
3. **Workflow-heavy or agent-heavy?** ([[Workflows vs Agents]])
4. **Interop**: [[MCP]] for tools, [[A2A]] for cross-framework agents. Supporting both lowers lock-in.
5. Do you even need one? For a coding/ops assistant, a harness like [[pi]] + skills + MCP may be enough.

## Related
- [[Agentic AI Stack]]

## References
- [LangGraph](https://langchain-ai.github.io/langgraph/)
- [OpenAI Agents SDK](https://openai.github.io/openai-agents-python/)
- [Claude Agent SDK](https://code.claude.com/docs/en/agent-sdk/overview)
- [CrewAI docs](https://docs.crewai.com/)
- [Pydantic AI](https://pydantic.dev/docs/ai/overview/)
