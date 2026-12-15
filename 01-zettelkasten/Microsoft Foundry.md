---
id: "Microsoft Foundry"
aliases:
  - "Azure AI Foundry"
  - "Azure AI Studio"
  - "Foundry Agent Service"
tags:
  - ai
  - platform
  - azure
type: zettel
status: seedling
area: ai
project: ""
created: 2026-12-15
---
# Microsoft Foundry

**Up:** [[Agentic AI MOC]]

## What it is
Microsoft's unified Azure **platform** for agents, models and tools ("one Azure resource provider namespace"), formerly **Azure AI Foundry** (and before that **Azure AI Studio**)[^evolution]. Not to be confused with *Palantir* Foundry ([[AI Naming Confusion]]).

## Capabilities
| Area | What |
|---|---|
| **Models** | catalog of 10,000+ models (Microsoft, OpenAI, Anthropic, Meta, DeepSeek…) |
| **Foundry Agent Service** | build/run agents (below) |
| **Toolboxes** | curate tools once (web search, file search, code interpreter, [[MCP]] servers, OpenAPI) and share them across agents via **one managed MCP endpoint** with central auth/governance/versioning |
| **Knowledge** | retrieval, memory (preview); connectors like SharePoint, WorkIQ, **Fabric IQ** (business [[Ontology]]) |
| **Observability** | tracing, evaluations, App Insights, an **agent optimizer** (preview) that rewrites instructions/tool descriptions |
| **Governance** | Microsoft Entra identity (agents get their own identity), RBAC, content filters, VNet isolation, Azure Policy, **Entra Agent Registry** |
| **Publishing** | versioned endpoints; share to Teams / Microsoft Copilot |

## Agent types (the important part)[^agenttypes]
| Type | You provide | Foundry manages | Like… |
|---|---|---|---|
| **Prompt agent** | instructions + model + tools (portal, SDK, REST, `azd`) | everything (runtime, loop). Optional **Microsoft Copilot harness** (preview) for multi-step tool/skill workflows | a declarative config / SaaS |
| **Voice-based prompt agent** | the same + audio settings | voice orchestration (Voice Live) | |
| **Hosted agent** | **your code**: [[Microsoft Agent Framework]], LangGraph, OpenAI Agents SDK, Claude Agent SDK, Copilot SDK, custom; as a container or a .zip of source | endpoint, scaling, Entra identity, session state, observability | [[Kubernetes]]/Cloud Run for agents |
| *(Bring your own runtime)* | agent runs elsewhere and just calls the **Responses API** | models + tools only | |

## Developer surfaces
Portal · SDKs (Python, C#, JS, Java) · **Azure Developer CLI (`azd`)** for hosted-agent projects · VS Code extension · a **Foundry Skill + MCP server** so coding agents ([[Claude Code]], Copilot, [[pi]]) can drive Foundry.

## DevOps angle
Prompt agent definitions in source control + `azd` deploy → [[GitOps]]-style agent releases; infra via Bicep/[[Terraform]]; evaluations in [[CI-CD]] ([[Agent Observability and Evals]]).

## Related
- [[Agent Platforms]]
- [[Microsoft Agent Framework]]
- [[Ontology]]

## References
[^evolution]: Microsoft Learn, [What is Microsoft Foundry? (Evolution of Foundry)](https://learn.microsoft.com/en-us/azure/foundry/what-is-foundry).
[^agenttypes]: Microsoft Learn, [Agents in Microsoft Foundry](https://learn.microsoft.com/en-us/azure/foundry/agents/overview).
- [Microsoft Learn: What is Microsoft Foundry?](https://learn.microsoft.com/en-us/azure/foundry/what-is-foundry)
- [Microsoft Learn: Agents in Microsoft Foundry](https://learn.microsoft.com/en-us/azure/foundry/agents/overview)
