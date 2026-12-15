---
id: OpenClaw
aliases:
  - openclaw
  - Molty
  - Clawdbot
  - Moltbot
tags:
  - ai
  - tools
  - assistant
type: zettel
status: seedling
area: ai
project: ""
created: 2026-12-15
---
# OpenClaw

**Up:** [[Agentic AI MOC]]

## What it is
An open-source **personal AI assistant that runs on your own machine** and meets you in the chat apps you already use (WhatsApp, Telegram, Slack, Discord, Signal, iMessage, Teams, and 20+ more), plus companion apps (macOS, iOS, Android, Windows, Linux). Created by Peter Steinberger; now stewarded by the **OpenClaw Foundation** (a 501(c)(3); OpenAI is a donor, not an owner)[^governance]. Mascot: Molty the space lobster 🦞.

## Where it sits in the stack
It's a **product/assistant layer**, not a harness or framework. "Models and agent harnesses (Claude, Codex, local models) are **plugins** you can swap."[^harnessplugins] It started as a real-world integration of [[pi]], and its README thanks Mario Zechner for pi.

## Architecture
- **Gateway**: the local control plane (sessions, tools, events, channel connections); runs as a daemon
- **Channels**: connectors to messaging apps
- **Control UI / CLI / TUI**: talk to the gateway
- **Nodes / companion apps**: voice, camera, screen, device-local actions
- **Tools, [[Agent Skills|skills]], plugins**, shared via the **ClawHub** registry
- State, memory and credentials live **on your hardware**

```bash
curl -fsSL https://openclaw.ai/install.sh | bash
openclaw onboard --install-daemon
openclaw gateway status
openclaw dashboard
```

## Security notes ([[Agent Security]])
- Treat inbound messages as **untrusted input**: anyone who can DM it can attempt prompt injection. Unknown senders must be paired/approved (`openclaw pairing approve <channel> <code>`).
- Tools run **on the host** for the main session unless sandboxing is configured. That's the lethal trifecta territory: private data + untrusted messages + the ability to act.
- Update checks/telemetry are on by default (`update.checkOnStart: false` to opt out).

## Related
- [[pi]]
- [[Agent Harness]]
- [[AI Naming Confusion]] (≠ opencode ≠ OpenAI Codex)

## References
[^governance]: OpenClaw README, [Governance](https://github.com/openclaw/openclaw#governance).
[^harnessplugins]: OpenClaw README, [intro](https://github.com/openclaw/openclaw).
- [OpenClaw on GitHub](https://github.com/openclaw/openclaw)
- [OpenClaw docs](https://docs.openclaw.ai/)
