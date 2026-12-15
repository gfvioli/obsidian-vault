---
id: "Agent Security"
aliases:
  - "Prompt injection"
  - "Lethal trifecta"
  - "AI security"
tags:
  - ai
  - security
type: zettel
status: seedling
area: ai
project: ""
created: 2026-12-15
---
# Agent Security

**Up:** [[Agentic AI MOC]] · [[Security MOC]]

## The core problem: prompt injection
Models can't reliably distinguish *instructions* from *data*. Any text an agent reads (web page, email, issue, PDF, tool result, MCP tool description) can contain "ignore previous instructions and…".

## The lethal trifecta (Simon Willison)[^trifecta]
An agent is dangerous when it has **all three**:
1. access to **private data**
2. exposure to **untrusted content**
3. ability to **communicate externally** (exfiltration: HTTP calls, sending messages, even rendering image URLs)

Remove at least one leg for sensitive work.

## Controls (defense in depth, like [[Zero Trust]])
- **Least privilege** for tools & credentials (scoped tokens, read-only modes like opencode's `plan` agent)
- **Sandboxing**: containers/VMs, no host access. ⚠️ [[pi]] tools run with your user's permissions[^pisec], and so does [[OpenClaw]]'s main session unless sandboxing is configured
- **Human-in-the-loop** approval for destructive actions (ADK tool confirmation, MAF HITL)
- Treat **MCP servers like dependencies**: pin, review, prefer trusted sources ([[MCP]])
- **Project trust**: don't auto-load configs/skills from untrusted repos (pi asks before loading project resources)
- Network egress controls ([[Network Policy]]-style), audit logs ([[Agent Observability and Evals]])
- Secrets: never paste into prompts; use [[Secrets Management]]

## Related
- [[OWASP Top 10]] (OWASP also publishes a Top 10 for LLM applications)
- [[Zero Trust]]

## References
[^trifecta]: Simon Willison, [The lethal trifecta for AI agents](https://simonwillison.net/2025/Jun/16/the-lethal-trifecta/) (June 2025).
[^pisec]: pi docs, `security.md`: "Pi can read, change, and execute files with the permissions of the account that started it, and it does not ask for approval before every tool call."
- [OWASP Top 10 for LLM Applications](https://genai.owasp.org/llm-top-10/)
- [Simon Willison: prompt injection series](https://simonwillison.net/series/prompt-injection/)
