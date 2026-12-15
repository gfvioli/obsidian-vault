---
id: "Agent Platforms"
aliases:
  - "Agent hosting"
  - "AgentOps platforms"
  - "Bedrock AgentCore"
  - "Gemini Enterprise Agent Platform"
tags:
  - ai
  - platform
type: zettel
status: seedling
area: ai
project: ""
created: 2026-12-15
---
# Agent Platforms

**Up:** [[Agentic AI MOC]]

Platforms answer *"where does my agent run in production, and who handles identity, scaling, tools, memory, evaluation and governance?"* It's the PaaS layer of the [[Agentic AI Stack]].

| Platform | Cloud | Hosts | Notes |
|---|---|---|---|
| [[Microsoft Foundry]] (Agent Service) | Azure | prompt agents + hosted agents (any framework) | Toolboxes (managed MCP), Entra agent identity, Fabric IQ |
| Gemini Enterprise Agent Platform (Agent Runtime, formerly Vertex AI Agent Engine) |[^gemini] Google Cloud | ADK and other frameworks | pairs with [[Google ADK]], Gemini Enterprise, Agent Garden |
| Amazon Bedrock AgentCore |[^agentcore] AWS | any framework | runtime, memory, gateway (tools/MCP), identity, observability |
| Databricks (Agent Bricks / Mosaic AI) | any | agents on lakehouse data | governed by [[Unity Catalog]], see [[Databricks]] |
| Snowflake Cortex Agents | any | agents over Snowflake data | see [[Snowflake]] |
| **DIY** on [[Kubernetes]] | any | anything (it's a container) | your own [[Helm]] chart + [[ArgoCD]] + [[OpenTelemetry]] + [[Secrets Management]] |

*(Product names change often, so verify against current docs.)*

## What the managed platforms add over DIY
- **Agent identity**: each agent gets its own principal (like a k8s ServiceAccount, see [[Kubernetes RBAC]])
- **Managed tool gateways** with centralized auth (MCP endpoints)
- **Session/state/memory** services
- **Evaluation & tracing** dashboards
- **Governance**: registries, policies, content safety

## DevOps take
An agent is "just" a stateful-ish service that calls models and tools. Everything in [[DevOps MOC]] still applies: IaC, CI/CD with evals, secrets, network egress control, observability, least privilege.

## Related
- [[Cloud Providers MOC]]
- [[Agent Frameworks]]
- [[Agent Security]]

## References
[^agentcore]: AWS, [Amazon Bedrock AgentCore](https://aws.amazon.com/bedrock/agentcore/).
[^gemini]: [google/adk-python README](https://github.com/google/adk-python) and the [Google Cloud service comparison](https://docs.cloud.google.com/docs/get-started/aws-azure-gcp-service-comparison).
- [Microsoft Foundry Agent Service](https://learn.microsoft.com/en-us/azure/foundry/agents/overview)
- [Amazon Bedrock AgentCore](https://aws.amazon.com/bedrock/agentcore/)
- [Google ADK: Deploy (Agent Runtime, Cloud Run, GKE)](https://adk.dev/)
- [Google Cloud service comparison (generative AI rows)](https://docs.cloud.google.com/docs/get-started/aws-azure-gcp-service-comparison)
