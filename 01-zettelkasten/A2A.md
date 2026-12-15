---
id: A2A
aliases:
  - Agent2Agent
  - "Agent2Agent Protocol"
  - "Agent Card"
tags:
  - ai
  - protocol
type: zettel
status: seedling
area: ai
project: ""
created: 2026-12-15
---
# A2A

**Up:** [[Agentic AI MOC]]

## What it is
The **Agent2Agent protocol**: an open standard for agents built on *different frameworks, by different vendors, on different servers* to talk to each other **as agents**, not as tools. Contributed by Google; now a Linux Foundation project (Apache 2.0)[^a2alf]. v1.0 released in 2026.

## MCP vs A2A (the key distinction)
| | [[MCP]] | A2A |
|---|---|---|
| Connects | agent → **tools/data** | agent → **another agent** |
| Other side is | a transparent capability (function with a schema) | an **opaque** peer with its own model, memory and tools |
| Interaction | mostly request/response calls | **tasks**, possibly long-running, multi-turn, streaming |
| Analogy | calling a library / API | calling another team's microservice |

They're complementary: an agent uses MCP for its tools and A2A to delegate to other agents.

## Core concepts
- **Agent Card**: JSON describing the agent (skills, endpoint, auth), discoverable at `https://<domain>/.well-known/agent-card.json`[^discovery]
- **Task**: unit of work with a lifecycle (submitted → working → input-required → completed/failed…)
- **Messages & Parts**: text, files, structured data; **Artifacts** are task outputs
- Transport: **JSON-RPC 2.0 over HTTP(S)**; streaming via SSE; async **push notifications** (webhooks)
- SDKs: Python (`a2a-sdk`), Go, JS, Java, .NET

## Where it shows up
- [[Google ADK]]: expose an agent as an A2A server / consume remote agents
- [[Microsoft Agent Framework]] / [[Microsoft Foundry]]: A2A support for cross-platform agents
- LangGraph, BeeAI, and others

## Related
- [[Multi-Agent Systems]]
- [[MCP]]

## References
[^a2alf]: GitHub, [a2aproject/A2A README](https://github.com/a2aproject/A2A) ("an open source project under the Linux Foundation, contributed by Google"); v1.0.1 release May 2026.
[^discovery]: A2A docs, [Agent discovery](https://a2a-protocol.org/latest/topics/agent-discovery/).
- [A2A protocol docs](https://a2a-protocol.org/)
- [A2A on GitHub](https://github.com/a2aproject/A2A)
