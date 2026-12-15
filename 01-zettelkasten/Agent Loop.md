---
id: "Agent Loop"
aliases:
  - ReAct
  - "Agentic loop"
  - Think-act-observe
tags:
  - ai
  - concept
type: zettel
status: seedling
area: ai
project: ""
created: 2026-12-15
---
# Agent Loop

**Up:** [[Agentic AI MOC]]

## What it is
The heart of every agent:
```
while True:
    response = model(system_prompt, history, tools)
    history.append(response)
    if no tool calls in response:
        break                      # final answer
    for call in response.tool_calls:
        result = execute(call)     # harness runs the tool (with permissions!)
        history.append(result)
```
Known as **ReAct** (Reason + Act): think → act (tool) → observe (result) → repeat.

## Same idea as Kubernetes
It's a [[Reconciliation Loop]] where "desired state" is the user's goal, expressed in natural language, and the "controller" is an LLM deciding the next action.

## What harnesses add around the loop
- Permission checks / sandboxing before executing tools
- **Steering** (inject a message mid-run) and aborts. [[pi]] has steering and follow-up queues.
- Max-iterations / budget limits
- **Compaction** when history gets too long ([[Context Engineering]])
- Persistence (sessions) so you can resume or branch

## Related
- [[Tool Calling]]
- [[Agent Harness]]
- [[AI Agent]]

## References
- [Yao et al., ReAct (2022)](https://arxiv.org/abs/2210.03629)
- [Anthropic: Building effective agents](https://www.anthropic.com/research/building-effective-agents)
