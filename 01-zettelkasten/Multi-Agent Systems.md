---
id: "Multi-Agent Systems"
aliases:
  - Multi-agent
  - Sub-agents
  - "Agent orchestration"
  - Handoff
tags:
  - ai
  - concept
type: zettel
status: seedling
area: ai
project: ""
created: 2026-12-15
---
# Multi-Agent Systems

**Up:** [[Agentic AI MOC]]

## What it is
Several agents with separate instructions/tools/contexts cooperating on a task.

## Patterns
| Pattern | How it works |
|---|---|
| **Orchestrator / sub-agents** | a main agent delegates subtasks to specialists and gets summaries back (opencode's `@general`, ADK sub-agents) |
| **Agent-as-tool** | an agent is exposed as a tool to another agent |
| **Handoff** | control is transferred to another agent (support triage → billing agent) |
| **Sequential / concurrent** | pipeline or fan-out of agents ([[Workflows vs Agents]]) |
| **Group chat** | several agents + a manager take turns (MAF "group collaboration") |
| **Remote agents** | agents in other systems/companies called via [[A2A]] |

## When it helps
- **Context isolation**: a sub-agent burns 100k tokens searching, and the parent only sees a 1k summary ([[Context Engineering]])
- Separation of permissions (a read-only researcher vs a writer)
- Parallelism

## When it hurts
More tokens, more latency, harder debugging, error compounding. Start with **one** good agent. [[pi]] deliberately ships *without* built-in sub-agents (you can add them via extensions/packages).

## Single agent or multi-agent? Rules of thumb (answers the MOC's open question)
The two famous posts disagree on the surface but agree on the mechanism: **it's about context**.
- **Anthropic (pro, for research)**: an orchestrator (Opus 4) with parallel sub-agents (Sonnet 4) beat a single Opus 4 agent by **90.2%** on their internal research eval. Why: separate context windows let the system spend more tokens in parallel; token usage alone explained 80% of the performance variance on BrowseComp. Cost: agents use ~4× the tokens of chat, multi-agent ~15×[^anthropic]. They also say it's a poor fit for domains where all agents must share the same context or that have many dependencies between agents, such as most coding tasks.
- **Cognition (contra, for long-running coding agents)**: "Don't build multi-agents". Two principles: **share context** (sub-agents should see the full trace, not just a task description) and **actions carry implicit decisions** (parallel agents make conflicting assumptions that don't fit together)[^cognition].

| Lean single agent (+ good tools) | Lean multi-agent |
|---|---|
| steps depend on each other (coding, editing one artifact) | breadth-first work that splits into **independent** parts (research, search over many sources) |
| one coherent output | many findings that a lead agent summarizes |
| cost/latency matter | task value justifies ~15× tokens |
| you can't yet evaluate it well | you have evals to prove the gain ([[Agent Evals in CI]]) |

Middle ground that keeps most of the benefit: **read-only sub-agents for context isolation** (search, summarize, return a short answer) while one agent makes all decisions and writes. Anthropic's broader advice applies too: find the simplest solution, add complexity only when it pays ([[Workflows vs Agents]])[^effective].

## Related
- [[A2A]]
- [[Google ADK]]
- [[Microsoft Agent Framework]]
- [[Agent Evals in CI]]: measure before and after adding agents

## References
[^anthropic]: Anthropic, [How we built our multi-agent research system](https://www.anthropic.com/research/multi-agent-research-system).
[^cognition]: Cognition (Walden Yan), [Don't Build Multi-Agents](https://cognition.com/blog/dont-build-multi-agents) (June 2025).
[^effective]: Anthropic, [Building effective agents](https://www.anthropic.com/research/building-effective-agents).
