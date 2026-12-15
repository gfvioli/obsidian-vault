---
id: opencode
aliases:
  - OpenCode
  - opencode.ai
  - anomalyco/opencode
tags:
  - ai
  - tools
  - harness
type: zettel
status: seedling
area: ai
project: ""
created: 2026-12-15
---
# opencode

**Up:** [[Agentic AI MOC]]

## What it is
"The open source coding agent": a terminal **TUI** (plus a desktop app in beta) harness, very popular on GitHub (`anomalyco/opencode`, formerly `sst/opencode`)[^repo]. Provider-agnostic: works with Anthropic, OpenAI, Google, local models, and more.

## Built-in agents (modes)
| Agent | Behavior |
|---|---|
| **build** (default) | full access: edits files, runs commands |
| **plan** | read-only analysis: denies edits by default and asks before bash. Great for exploring unfamiliar code |
| **@general** | sub-agent for complex searches / multi-step tasks |
Switch with `Tab`. Custom agents can be defined in config.

## Install
```bash
mise use -g opencode        # fits my mise setup
# or: npm i -g @opencode/cli@latest / brew install anomalyco/tap/opencode-v2
```

## opencode vs pi
| | [[opencode]] | [[pi]] |
|---|---|---|
| Philosophy | batteries included (plan mode, sub-agents, desktop app) | minimal core, extend it yourself |
| Extensibility | config-defined agents, plugins, MCP | TS extensions, skills, packages, MCP, SDK/RPC |
| Read-only mode | built-in `plan` agent | via extension / tool selection (`--tools read`) |

## Related
- [[Coding Agents]]
- [[Agent Harness]]

## References
[^repo]: GitHub API: `sst/opencode` redirects to [anomalyco/opencode](https://github.com/anomalyco/opencode).
- [opencode.ai docs](https://opencode.ai/docs)
- [opencode on GitHub](https://github.com/anomalyco/opencode)
