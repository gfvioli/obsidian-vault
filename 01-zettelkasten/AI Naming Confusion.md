---
id: "AI Naming Confusion"
aliases:
  - "AI buzzwords"
  - "Naming chaos"
tags:
  - ai
type: zettel
status: seedling
area: ai
project: ""
created: 2026-12-15
---
# AI Naming Confusion

**Up:** [[Agentic AI MOC]]

A survival guide to renames, overloaded words and look-alikes (as of Dec 2026, so expect more renames).

## Renames
| Old name(s) | Current name |
|---|---|
| Azure AI Studio → Azure AI Foundry |[^foundry] **[[Microsoft Foundry]]** (portal for the old hub-based projects = "Foundry (classic)") |
| Azure AI Services | **Foundry Tools** |
| Semantic Kernel + AutoGen (two Microsoft frameworks) |[^maf] **[[Microsoft Agent Framework]]** (MAF), with migration guides from both |
| Vertex AI Agent Engine |[^adk] **Agent Runtime** on **Gemini Enterprise Agent Platform**, see [[Google ADK]] |
| `sst/opencode` |[^opencode] `anomalyco/opencode`, see [[opencode]] |
| Clawdbot / Moltbot (earlier names, per the project's lore) | **[[OpenClaw]]** |
| Databricks Delta Live Tables / Workflows | Lakeflow Declarative Pipelines / Lakeflow Jobs (not AI, but the same pattern), see [[Databricks]] |

## Look-alikes that are NOT the same thing
- **Microsoft Foundry** (Azure AI platform) ≠ **Palantir Foundry** (data platform, famous for *its* "Ontology") ≠ **Foundry** (Ethereum dev toolkit). See [[Ontology]].
- **Agent Engine/Runtime** (Google hosting) ≠ **agent runtime** (generic: whatever runs the loop).
- **opencode** ≠ **OpenAI Codex** ≠ **OpenClaw**: three different projects.
- **Gemini** (model) ≠ **Gemini app** (product) ≠ **Gemini CLI** (harness) ≠ **Gemini Enterprise** (platform/product).
- **Copilot**: GitHub Copilot (coding), Microsoft 365 Copilot (office), Copilot Studio (low-code agent builder), "Microsoft Copilot harness" in Foundry. Same brand, different things.

## Overloaded words
| Word | Meanings you'll see |
|---|---|
| **Agent** | (a) model+tools+loop; (b) a harness product ("the opencode agent"); (c) a *mode/persona* inside a harness (opencode's `build`/`plan` agents); (d) a deployed resource in a platform (Foundry "prompt agent") |
| **Harness** | (a) the program running the agent loop ([[Agent Harness]]); (b) "Microsoft Copilot harness" = a Foundry-operated loop for prompt agents; (c) "eval harness" = test runner for evaluations |
| **Skill** | (a) [[Agent Skills]] open format (`SKILL.md`); (b) MAF "Agent Skills" (knowledge sources); (c) OpenClaw skills; (d) Alexa-style skills (old) |
| **Tool** | a function the model can call (via [[Tool Calling]]), whether built-in, custom, or from an [[MCP]] server |
| **Workflow** | a deterministic graph of steps (some LLM-powered), see [[Workflows vs Agents]] |
| **Memory** | conversation history *or* long-term stored facts, see [[Agent Memory]] |
| **Plugin / Extension / Package** | harness-specific add-on mechanisms ([[pi]] extensions & packages, OpenClaw plugins) |

## Related
- [[Agentic AI Stack]]

## References
[^foundry]: Microsoft Learn, [What is Microsoft Foundry?](https://learn.microsoft.com/en-us/azure/foundry/what-is-foundry) ("Previous concepts and their current equivalents").
[^maf]: [microsoft/agent-framework README](https://github.com/microsoft/agent-framework) (migration guides from Semantic Kernel and AutoGen).
[^adk]: [google/adk-python README](https://github.com/google/adk-python).
[^opencode]: GitHub redirect `sst/opencode` → [anomalyco/opencode](https://github.com/anomalyco/opencode).
- [Microsoft Learn: What is Microsoft Foundry? (Evolution of Foundry)](https://learn.microsoft.com/en-us/azure/foundry/what-is-foundry)
- [Microsoft Agent Framework README](https://github.com/microsoft/agent-framework)
- [Google ADK README](https://github.com/google/adk-python)
- [Palantir Foundry Ontology](https://www.palantir.com/docs/foundry/ontology/overview)
