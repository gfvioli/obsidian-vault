---
id: "ADK Experiments"
aliases:
  - google_project
tags:
  - project
  - ai
type: project
status: active
area: ai
project: adk-experiments
created: 2026-12-15
local_path: ~/google_project
---
# ADK Experiments

**Up:** [[Agentic AI MOC]]

My playground for [[Google ADK]] (`~/google_project`, uv project, `google-adk>=2.16.1`).

## Agents
| Folder | What | Concepts |
|---|---|---|
| `my_agent/` | single agent + mock `get_current_time` tool | [[AI Agent]], [[Tool Calling]] |
| `multi_tool_agent/` | weather + time tools | multiple tools; the docstring is the tool description |
| `agent_team/` | weather tutorial: root weather agent + **greeting** & **farewell** sub-agents, Runner + InMemorySessionService, LiteLLM for other models | [[Multi-Agent Systems]] (delegation), [[Agent Memory]] (sessions) |

## Run
```bash
cd ~/google_project
uv run adk web          # dev UI: watch events, tool calls, sub-agent transfers
uv run adk run my_agent
```
Secrets live in `.env` files (git-ignored), so don't commit them ([[Secrets Management]]).

## Next ideas
- [ ] Add an [[MCP]] toolset (e.g. a Kubernetes or GitHub MCP server)
- [ ] Turn `agent_team` into an ADK 2.0 `Workflow` and compare with sub-agent delegation ([[Workflows vs Agents]])
- [ ] Write an eval set (`adk eval_set` / `adk eval`), see [[Agent Observability and Evals]]
- [ ] Expose one agent via [[A2A]] (`adk generate_agent_card`) and call it from another
- [ ] Deploy with `adk deploy gke` to a local kind/k3d cluster, then manage it with [[ArgoCD]]
- [ ] Port one agent to [[Microsoft Agent Framework]] to compare DX

## References
- [ADK docs](https://adk.dev/)
- [ADK: LiteLLM models](https://adk.dev/agents/models/)
