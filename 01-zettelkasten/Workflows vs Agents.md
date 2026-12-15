---
id: "Workflows vs Agents"
aliases:
  - "Agentic workflow"
  - Workflow
tags:
  - ai
  - concept
type: zettel
status: seedling
area: ai
project: ""
created: 2026-12-15
---
# Workflows vs Agents

**Up:** [[Agentic AI MOC]]

| | Workflow | Agent |
|---|---|---|
| Control flow | defined in **code** (graph/DAG) | decided by the **model** at runtime |
| Predictability | high | lower |
| Cost / latency | bounded | open-ended |
| Good for | known processes (ETL-like, approvals, document processing) | open-ended tasks (debugging, research, coding) |
| Testing | like normal software + evals per step | needs scenario evals |

## Common workflow patterns
Prompt chaining (sequential), routing, parallelization / fan-out-fan-in, orchestrator–workers, evaluator–optimizer (generate → critique → retry), human-in-the-loop approval.

## Frameworks support both
- [[Google ADK]]: `Agent` + `Workflow` (graph runtime: routing, fan-out/fan-in, loops, retries, HITL)
- [[Microsoft Agent Framework]]: agents + graph-based workflows (sequential, concurrent, handoff, group chat) with checkpointing and time-travel
- LangGraph: graph-first

## DevOps analogy
A workflow is a CI pipeline ([[GitHub Actions]]) or a [[Dagster]] job; an agent is an on-call engineer who decides what to run next.

## Related
- [[AI Agent]]
- [[Multi-Agent Systems]]

## References
- [Anthropic: Building effective agents (workflows vs agents)](https://www.anthropic.com/research/building-effective-agents)
- [LangGraph docs](https://langchain-ai.github.io/langgraph/)
