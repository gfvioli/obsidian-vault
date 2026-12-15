---
id: "Microsoft Agent Framework"
aliases:
  - MAF
  - agent-framework
  - Microsoft.Agents.AI
  - "Semantic Kernel"
  - AutoGen
tags:
  - ai
  - framework
type: zettel
status: seedling
area: ai
project: ""
created: 2026-12-15
---
# Microsoft Agent Framework

**Up:** [[Agentic AI MOC]]

## What it is
Microsoft's open-source framework (**MAF**) for building **production-grade agents and multi-agent workflows** in **Python and .NET** (Go in a separate repo). It's the successor to and merger of **Semantic Kernel** and **AutoGen**, with migration guides from both[^migrate]. Not Azure-only: it supports Microsoft Foundry, Azure OpenAI, OpenAI, the GitHub Copilot SDK and other providers.

## Features
- **Agents** with providers, tools, **middleware** (request/response pipelines, like web middleware)
- **Workflows**: graph-based: sequential, concurrent, handoff, group collaboration; **checkpointing**, streaming, human-in-the-loop, **time-travel** ([[Workflows vs Agents]], [[Multi-Agent Systems]])
- **Observability**: built-in [[OpenTelemetry]]
- **Declarative agents** in YAML
- **Agent Skills** (MAF's own notion: domain knowledge from files/code/libraries), see [[AI Naming Confusion]]
- **DevUI**: local developer UI for testing/debugging
- **Foundry Hosted Agents**: deploy to [[Microsoft Foundry]] "with 2 lines of code"
- [[MCP]] and [[A2A]] support

```python
# pip install agent-framework   (az login for credentials)
import asyncio
from agent_framework import Agent
from agent_framework.foundry import FoundryChatClient
from azure.identity import AzureCliCredential

async def main():
    agent = Agent(
        client=FoundryChatClient(credential=AzureCliCredential()),
        name="HaikuAgent",
        instructions="You are an upbeat assistant that writes beautifully.",
    )
    print(await agent.run("Write a haiku about Kubernetes."))

asyncio.run(main())
```
.NET: `dotnet add package Microsoft.Agents.AI`

## MAF vs ADK at a glance
| | [[Microsoft Agent Framework]] | [[Google ADK]] |
|---|---|---|
| Languages | Python, .NET (+ Go) | Python, Java, Go, TS, Kotlin |
| Home cloud | [[Microsoft Foundry]] (hosted agents) | Gemini Enterprise Agent Platform / Cloud Run |
| Workflows | graph workflows + checkpointing/time-travel | `Workflow` graph runtime |
| Dev UI | DevUI | `adk web` |
| Lineage | Semantic Kernel + AutoGen | new (2025) |
Both are model-agnostic, open source, and speak MCP + A2A.

## Related
- [[Agent Frameworks]]
- [[Microsoft Foundry]]

## References
[^migrate]: Microsoft Learn, [Migrate from Semantic Kernel](https://learn.microsoft.com/en-us/agent-framework/migration-guide/from-semantic-kernel/) and [from AutoGen](https://learn.microsoft.com/en-us/agent-framework/migration-guide/from-autogen/).
- [Agent Framework on GitHub](https://github.com/microsoft/agent-framework)
- [Microsoft Learn: Agent Framework overview](https://learn.microsoft.com/en-us/agent-framework/overview/)
- [Agent Framework blog](https://devblogs.microsoft.com/agent-framework/)
