---
id: "Google ADK"
aliases:
  - ADK
  - "Agent Development Kit"
  - google-adk
tags:
  - ai
  - framework
type: zettel
status: seedling
area: ai
project: ""
created: 2026-12-15
---
# Google ADK

**Up:** [[Agentic AI MOC]]

## What it is
Google's open-source, **code-first framework** for building, evaluating and deploying agents (ADK 2.0). Python, Java, Go, TypeScript and Kotlin SDKs. Optimized for Gemini but **model-agnostic** (e.g. via LiteLLM) and deployment-agnostic. Docs: adk.dev.

## Building blocks
| Concept | What |
|---|---|
| `Agent` (LlmAgent) | model + `instruction` + `description` + `tools` (+ `sub_agents`) |
| `Workflow` (2.0) | graph runtime: routing, fan-out/fan-in, loops, retry, state, human-in-the-loop, nested workflows ([[Workflows vs Agents]]) |
| Task API | structured agent-to-agent delegation |
| Tools | plain Python functions (docstring = description!), OpenAPI, [[MCP]] tools, Google tools, tool **confirmation** (HITL) |
| Runner + SessionService | executes the [[Agent Loop]]; sessions/state; MemoryService for long-term memory ([[Agent Memory]]) |
| Agent Config | define agents in YAML without code |

```python
from google.adk import Agent

def get_current_time(city: str) -> dict:
    """Returns the current time in a specified city."""
    return {"status": "success", "city": city, "time": "10:30AM"}

root_agent = Agent(
    model="gemini-3.1-flash-lite",
    name="root_agent",
    description="A helpful assistant for user questions.",
    instruction="Answer user questions to the best of your knowledge",
    tools=[get_current_time],
)
```
(That's my `~/google_project/my_agent`, see [[ADK Experiments]].)

## CLI (`adk`)
```bash
adk create my_agent          # scaffold
adk run my_agent             # chat in the terminal
adk web                      # dev UI with traces/events (great for learning the loop)
adk api_server               # FastAPI server
adk eval / adk eval_set      # evaluations, see [[Agent Observability and Evals]]
adk optimize                 # improve root agent instructions
adk generate_agent_card      # A2A agent cards, see [[A2A]]
adk deploy cloud_run | gke | agent_engine | docker
```

## Deployment targets (Google naming!)
- **Cloud Run** or **GKE** (it's a container: [[Kubernetes]], [[Helm]], [[ArgoCD]] all apply)
- **Agent Runtime on Gemini Enterprise Agent Platform**, formerly **Vertex AI Agent Engine**[^agentruntime] (the CLI still says `agent_engine`), see [[AI Naming Confusion]]
- Surfaced to end users through **Gemini Enterprise**; samples in [[ADK Recipes (google)]]

## Related
- [[Microsoft Agent Framework]] (the Microsoft equivalent)
- [[Agent Frameworks]]
- [[A2A]]

## References
[^agentruntime]: [google/adk-python README](https://github.com/google/adk-python): "Agent Runtime on Gemini Enterprise Agent Platform (formerly Vertex AI Agent Engine)".
- [ADK docs](https://adk.dev/)
- [adk-python](https://github.com/google/adk-python)
- [adk-recipes](https://github.com/google/adk-recipes)
