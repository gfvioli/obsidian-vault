---
id: "Agent Memory"
aliases:
  - Memory
  - "Long-term memory"
  - "Session memory"
tags:
  - ai
  - concept
type: zettel
status: seedling
area: ai
project: ""
created: 2026-12-15
---
# Agent Memory

**Up:** [[Agentic AI MOC]]

Models are stateless ([[LLM]]), so "memory" is always something the harness/framework stores and re-injects.

| Type | What | Examples |
|---|---|---|
| **Short-term / working** | current conversation history | session in [[pi]]; `SessionService` in [[Google ADK]] |
| **State** | structured key-values for this session/user | ADK `session.state`, MAF workflow checkpoints |
| **Long-term** | facts/preferences across sessions | ADK `MemoryService`, Foundry memory (preview), OpenClaw memory on your hardware |
| **Knowledge** | documents/data the agent can look up | [[RAG]], [[Ontology]] |
| **Procedural** | *how* to do things | [[Agent Skills]], [[AGENTS.md Format|AGENTS.md]] |

## Gotchas
- Memory is an attack surface: poisoned memories persist ([[Agent Security]]).
- Retrieval quality > quantity, see [[Context Engineering]].

## Related
- [[RAG]]
- [[Context Engineering]]

## References
- [Google ADK: Sessions, state and memory](https://adk.dev/sessions/)
- [Anthropic: Memory tool](https://platform.claude.com/docs/en/agents-and-tools/tool-use/memory-tool)
