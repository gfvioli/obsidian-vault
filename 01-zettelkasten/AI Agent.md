---
id: "AI Agent"
aliases:
  - Agent
  - Agents
  - "LLM agent"
tags:
  - ai
  - concept
type: zettel
status: seedling
area: ai
project: ""
created: 2026-12-15
---
# AI Agent

**Up:** [[Agentic AI MOC]]

## Definition that actually helps
> **Agent = model + instructions + tools + a loop**, where the model decides the next step itself.

- **Model**: the reasoning engine ([[LLM]])
- **Instructions**: system prompt / persona / rules
- **Tools**: ways to read and change the world ([[Tool Calling]], [[MCP]])
- **Loop**: keep going until the goal is done ([[Agent Loop]])
- Optional: memory ([[Agent Memory]]), knowledge ([[RAG]], [[Ontology]]), skills ([[Agent Skills]])

## The autonomy spectrum
| Level | Example | Who decides the steps? |
|---|---|---|
| Single LLM call | "summarize this" | nobody, there's one step |
| Workflow / chain | fixed pipeline: extract → classify → write | **you** (code) |
| Router | LLM picks which branch | mostly you |
| Agent | LLM loops with tools until done | **the model** |
| Multi-agent | agents delegating to agents | models, across agents |

**Rule of thumb:** use the *least* autonomy that solves the problem. Workflows are cheaper, faster and more predictable; agents handle open-ended tasks. See [[Workflows vs Agents]].

## Related
- [[Agentic AI Stack]]
- [[Agent Harness]]
- [[Multi-Agent Systems]]

## References
- [Anthropic: Building effective agents](https://www.anthropic.com/research/building-effective-agents)
- [OpenAI: A practical guide to building agents (PDF)](https://cdn.openai.com/business-guides-and-resources/a-practical-guide-to-building-agents.pdf)
