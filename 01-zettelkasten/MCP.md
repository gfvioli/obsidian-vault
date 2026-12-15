---
id: MCP
aliases:
  - "Model Context Protocol"
  - "MCP server"
  - "MCP client"
tags:
  - ai
  - protocol
type: zettel
status: seedling
area: ai
project: ""
created: 2026-12-15
---
# MCP

**Up:** [[Agentic AI MOC]]

## What it is
The **Model Context Protocol**: an open standard for connecting AI applications to **tools, data and prompts**. Write an MCP server once, use it from any MCP client: Claude, ChatGPT, VS Code, Cursor, Gemini, Microsoft Copilot, [[pi]], [[opencode]], [[Microsoft Foundry]] toolboxes, [[Google ADK]]…

> **Analogy:** MCP is to agents what **LSP** is to editors. Before LSP, every editor needed its own plugin per language; before MCP, every agent app needed its own integration per tool.

## Roles
- **Host**: the AI app (e.g. pi)
- **Client**: the connection inside the host, one per server
- **Server**: exposes capabilities:
  - **Tools**: functions the model can call ([[Tool Calling]])
  - **Resources**: readable data (files, records) the app can attach as context
  - **Prompts**: reusable prompt templates
- Server → client features such as elicitation (ask the user for input) and sampling (ask the client's model)

## Transports
- **stdio**: the host spawns a local process (`npx …`, `uvx …`), which is great for local tools
- **Streamable HTTP**: remote servers, with OAuth for auth. (Old SSE transport is deprecated; pi doesn't support it.)

## Versions (spec revisions are dates)
`2024-11-05` → `2025-03-26` → `2025-06-18` → `2025-11-25` → **`2026-07-28`**, a big change[^changelog] that makes MCP **stateless**. No `initialize` handshake or session IDs; each request carries version + capabilities in `_meta`; new `server/discover`; `subscriptions/listen` for change notifications; server→client requests replaced by **multi round-trip requests** (`input_required` results); tasks moved to an extension; OpenTelemetry trace propagation documented. This makes MCP servers much easier to load-balance on [[Kubernetes]], like any stateless HTTP service.

## Governance
Created by Anthropic (Nov 2024); donated in Dec 2025 to the **Agentic AI Foundation (AAIF)**[^aaif], a Linux Foundation directed fund co-founded by Anthropic, Block and OpenAI. Other founding projects: goose (Block) and [[AGENTS.md Format|AGENTS.md]] (OpenAI).

## Using it in pi
```bash
pi mcp add filesystem -- npx -y @modelcontextprotocol/server-filesystem .
pi mcp add docs --url https://example.com/mcp --bearer-token-env-var DOCS_TOKEN
pi mcp list           # inside a session: /mcp
```
Config: `~/.pi/agent/mcp.json` (user) or `.pi/mcp.json` (project, only if trusted). Tools appear as `mcp__<server>__<tool>`.[^pimcp]

## Writing a server (Python)
```python
from fastmcp import FastMCP
mcp = FastMCP("k8s-helper")

@mcp.tool
def pod_count(namespace: str) -> int:
    """Count pods in a Kubernetes namespace."""
    ...

if __name__ == "__main__":
    mcp.run()     # stdio by default
```
Examples on my machine: `~/garmin-connect-mcp` (Python, FastMCP, 22 tools + resources) and `~/runalyze-mcp-server` (TypeScript/NestJS, official SDK).

## MCP vs Skills vs CLI
- **MCP server**: needs a running integration with auth/state (SaaS APIs, databases), shared across many apps
- **[[Agent Skills]]**: mostly *knowledge/procedure* + scripts; cheap on context until used
- **Plain CLI + docs**: if the agent has bash, `kubectl`/`gh`/`jq` are often enough, and models already know them

## Gotchas
- Every connected server's tool definitions cost context tokens. Disable what you don't use.
- MCP servers are code running with your credentials, so review them like dependencies ([[Agent Security]]). Tool descriptions can carry prompt injections.

## Related
- [[A2A]]
- [[Tool Calling]]
- [[Agent Skills]]

## References
[^aaif]: MCP blog, [MCP joins the Agentic AI Foundation](https://blog.modelcontextprotocol.io/posts/2025-12-09-mcp-joins-agentic-ai-foundation/) (Dec 9, 2025).
[^changelog]: MCP spec, [2026-07-28 changelog](https://modelcontextprotocol.io/specification/2026-07-28/changelog).
[^pimcp]: pi docs, `mcp.md` (local: `~/.pi/agent/install/releases/1.10.0/node_modules/@earendil-works/pi-coding-agent/docs/mcp.md`).
- [Model Context Protocol docs](https://modelcontextprotocol.io/)
- [MCP specification repo](https://github.com/modelcontextprotocol/modelcontextprotocol)
- [FastMCP](https://gofastmcp.com/)
- [pi docs: MCP servers](https://github.com/earendil-works/pi)
