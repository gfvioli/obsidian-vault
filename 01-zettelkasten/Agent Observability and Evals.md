---
id: "Agent Observability and Evals"
aliases:
  - Evals
  - "Agent evaluation"
  - "LLM tracing"
  - "GenAI observability"
tags:
  - ai
  - observability
type: zettel
status: seedling
area: ai
project: ""
created: 2026-12-15
---
# Agent Observability and Evals

**Up:** [[Agentic AI MOC]] · [[Observability MOC]]

## Observability
Agents are distributed systems with a non-deterministic brain, so **trace everything**: each model call (tokens, latency, cost), each tool call (args, result, errors), decisions and handoffs.
- **[[OpenTelemetry]] GenAI semantic conventions** are the emerging standard. [[Microsoft Agent Framework]] has built-in OTel, MCP (2026-07-28) documents trace context propagation in `_meta`, and [[Microsoft Foundry]] has tracing + App Insights.
- Tools: Langfuse, Arize Phoenix, LangSmith, Weights & Biases Weave, cloud-native tracing; view spans in [[Grafana]] Tempo.

## Evals
Unit tests for non-deterministic systems:
- **Datasets** of tasks + expected outcomes (golden sets)
- **Graders**: exact match, code checks (did the tests pass?), LLM-as-judge with rubrics, human review
- **Trajectory evals**: did it call the right tools in a sensible order?
- Run evals in [[CI-CD]] when prompts, models or tools change. Model upgrades are like dependency upgrades.
- Examples: ADK `adk eval`, Foundry evaluations + agent optimizer, [[Agent Skills]] `EVAL.yaml` in adk-recipes plugins

## Related
- [[Agent Evals in CI]]: a practical recipe (pass@k vs pass^k, regression suites)
- [[Observability]]
- [[Agent Security]]

## References
- [OpenTelemetry: GenAI semantic conventions](https://opentelemetry.io/docs/specs/semconv/gen-ai/)
- [Anthropic: Demystifying evals for AI agents](https://www.anthropic.com/research/demystifying-evals-for-ai-agents)
- [Langfuse docs](https://langfuse.com/docs)
- [Google ADK: Evaluate](https://adk.dev/evaluate/)
