---
id: "Agentic AI MOC"
aliases:
  - "AI Agents MOC"
  - "AI MOC"
  - "Agentic AI"
tags:
  - moc
  - ai
type: moc
status: budding
area: ""
project: ""
created: 2026-12-15
---
# Agentic AI MOC

**Up:** [[Home]]

> **The one-sentence version:** an *agent* is a **model** running in a **loop** with **tools**. Everything else (harnesses, frameworks, platforms, protocols) is plumbing around that loop: *where* it runs, *who* builds it, and *how* it connects to things.

Start with [[Agentic AI Stack]] (the layered mental model), then use the table below to place any new buzzword.

## Where does X fit?
| Thing                                                                                                 | Layer                                      | What it is, in one line                                                                          | Closest DevOps analogy                            |                   |
| ----------------------------------------------------------------------------------------------------- | ------------------------------------------ | ------------------------------------------------------------------------------------------------ | ------------------------------------------------- | ----------------- |
| Claude, GPT, Gemini                                                                                   | **Model**                                  | the text-in/text-out brain ([[LLM]])                                                             | the CPU                                           |                   |
| "an agent"                                                                                            | **Agent**                                  | model + instructions + tools + loop ([[AI Agent]])                                               | a running service                                 |                   |
| [[pi]], [[opencode]], [[Claude Code]], Codex CLI, Gemini CLI                                          | **Harness** (ready-made agent app)         | program that runs the loop, executes tools, manages context, sessions and UI ([[Agent Harness]]) | the OS + shell around the CPU                     |                   |
| [[OpenClaw]]                                                                                          | **Product / assistant** built on a harness | personal assistant in your chat apps; harness is a swappable plugin                              | an app built on a runtime                         |                   |
| [[Google ADK]], [[Microsoft Agent Framework]], LangGraph, OpenAI Agents SDK, Claude Agent SDK, pi SDK | **Framework / SDK**                        | libraries to *build your own* agents & workflows ([[Agent Frameworks]])                          | Flask / Spring Boot                               |                   |
| [[Microsoft Foundry]], Gemini Enterprise Agent Platform, AWS Bedrock AgentCore                        | **Platform** (managed hosting)             | run, scale, secure and observe agents in the cloud ([[Agent Platforms]])                         | managed Kubernetes / Cloud Run                    |                   |
| [[MCP]]                                                                                               | **Protocol**: agent ↔ tools/data           | one standard plug for tools                                                                      | **LSP**, but for agents; or CSI/CNI for k8s       |                   |
| [[A2A]]                                                                                               | **Protocol**: agent ↔ agent                | agents calling *other agents* as opaque services                                                 | service-to-service API (gRPC/REST)                |                   |
| [[Agent Skills]] (`SKILL.md`)                                                                         | **Packaged know-how**                      | instructions + scripts loaded on demand                                                          | a runbook / Helm chart for a task                 |                   |
| [[AGENTS.md Format]]                                                                                  | AGENTS.md                                  | **Repo instructions**                                                                            | README for agents                                 | `CONTRIBUTING.md` |
| [[Ontology]]                                                                                          | **Knowledge / grounding**                  | shared business vocabulary + relationships agents can reason over                                | data catalog / semantic layer ([[Unity Catalog]]) |                   |
| [[RAG]], [[Agent Memory]]                                                                             | **Knowledge / grounding**                  | getting the right facts into the context                                                         | caching / lookups                                 |                   |

## Concepts
- [[LLM]]: tokens, context windows, why models are stateless
- [[Tool Calling]]: how a model "does" things
- [[Agent Loop]]: the core loop (ReAct); cousin of the [[Reconciliation Loop]]
- [[AI Agent]] and [[Workflows vs Agents]]
- [[Agent Harness]]
- [[Context Engineering]]: the real skill behind good agents
- [[Agent Memory]] and [[RAG]]
- [[Multi-Agent Systems]]
- [[Ontology]]
- [[Agent Security]]: prompt injection, sandboxing, the lethal trifecta
- [[Agent Observability and Evals]]

## Standards & protocols
- [[MCP]] (Model Context Protocol)
- [[A2A]] (Agent2Agent)
- [[Agent Skills]]
- [[AGENTS.md Format|AGENTS.md]]
- Governance: the Agentic AI Foundation (Linux Foundation) hosts MCP, AGENTS.md and goose, see [[MCP]]

## Harnesses (ready-made agents)
- [[pi]]: minimal, extensible harness (the one writing these notes)
- [[opencode]]: open-source coding agent with TUI + desktop app
- [[Claude Code]]: Anthropic's coding agent
- [[Coding Agents]]: comparison
- [[OpenClaw]]: personal assistant built on top of harnesses

## Frameworks (build your own)
- [[Google ADK]]
- [[Microsoft Agent Framework]]
- [[Agent Frameworks]]: comparison incl. LangGraph, OpenAI/Claude Agent SDKs

## Platforms (host & operate)
- [[Microsoft Foundry]]
- [[Agent Platforms]]: Foundry vs Google vs AWS vs data platforms

## Naming chaos survival guide
- [[AI Naming Confusion]]: renames, overloaded words, look-alike names

## My stuff
- [[ADK Experiments]]: my `~/google_project` ADK agents
- [[ADK Recipes (google)]]: source note for `~/adk-recipes`

## Agent additions (2026-12-23)
- [[agent-skills]]: my skills repo, installed in pi as a package; how I manage skills is in [[Agent Skills]]
- Your open questions: single vs multi-agent rules of thumb in [[Multi-Agent Systems]] (new section) · [[Agent Evals in CI]] · MCP vs Skill vs CLI is covered in [[MCP]] and [[Agent Skills]]

## Open questions
- [ ] When is a multi-agent system actually better than one agent with good tools?
- [ ] MCP server vs Skill vs plain CLI tool: rules of thumb (see [[Agent Skills]])
- [ ] How do I evaluate an agent in CI? (see [[Agent Observability and Evals]])

## References
- [Anthropic: Building effective agents](https://www.anthropic.com/research/building-effective-agents)
- [Model Context Protocol](https://modelcontextprotocol.io/)
- [A2A protocol](https://a2a-protocol.org/)
- [Agent Skills](https://agentskills.io/)
- [agents.md](https://agents.md/)
