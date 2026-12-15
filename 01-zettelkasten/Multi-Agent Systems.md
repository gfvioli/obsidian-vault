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

## Related
- [[A2A]]
- [[Google ADK]]
- [[Microsoft Agent Framework]]

## References
- [Anthropic: How we built our multi-agent research system](https://www.anthropic.com/research/multi-agent-research-system)
- [Cognition: Don't build multi-agents](https://cognition.com/blog/dont-build-multi-agents)
