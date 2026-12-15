---
id: "Tool Calling"
aliases:
  - "Function calling"
  - "Tool use"
  - Tools
tags:
  - ai
  - concept
type: zettel
status: seedling
area: ai
project: ""
created: 2026-12-15
---
# Tool Calling

**Up:** [[Agentic AI MOC]]

## What it is
The mechanism that lets a model *act*. You send the model a list of tools (name + description + JSON Schema of parameters). Instead of plain text, the model can answer with "call `get_weather` with `{"city": "Santiago"}`". **Your code** (the harness/runner) executes it and sends the result back.

```
→ request: messages + tools=[{name: "bash", description: "...", input_schema: {...}}]
← response: tool_call(bash, {"command": "kubectl get pods"})
→ request: messages + tool_result("NAME  READY  STATUS ...")
← response: "You have 3 pods, one is CrashLoopBackOff…"
```

## Key points
- The model **never executes anything**. It only asks. Security lives in whoever executes ([[Agent Security]]).
- **Descriptions are prompts**: tool names, descriptions and parameter docs heavily influence when and how the model uses the tool.
- Fewer, well-designed tools beat many overlapping ones. Too many tools waste context and confuse the model. Harnesses use tricks like tool search and [[pi]]'s codemode.
- Sources of tools: built-ins (read/write/bash), custom functions (in [[Google ADK]], plain Python functions with docstrings), [[MCP]] servers, OpenAPI specs.

## Related
- [[Agent Loop]]
- [[MCP]]
- [[LLM]]

## References
- [Anthropic: Tool use](https://platform.claude.com/docs/en/agents-and-tools/tool-use/overview)
- [OpenAI: Function calling](https://developers.openai.com/api/docs/guides/function-calling)
- [Anthropic: Writing effective tools for agents](https://www.anthropic.com/research/writing-tools-for-agents)
