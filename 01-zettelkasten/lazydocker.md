---
id: lazydocker
aliases:
  - Lazydocker
tags:
  - tools/terminal
  - containers
type: zettel
status: seedling
area: tooling
project: dotfiles
created: 2026-12-23
---
# lazydocker

**Up:** [[Terminal Workflow MOC]]

## What it is
A **terminal UI for Docker and Docker Compose** by the author of [[lazygit]]: one screen showing containers, services, images, volumes and networks, with logs, stats and common actions on single keys. Written in Go, MIT licensed[^readme]. Its README's motivation is exactly the `docker compose ps` → `restart` → `logs --follow` → service died again loop.

## What it gives you
- state of all containers / compose services at a glance;
- **log stream per container or service** that survives restarts;
- CPU/memory graphs per container;
- restart, stop, remove, attach, exec a shell, view config, prune images/volumes, all on single keys (`?` shows them).

## Example
```bash
mise use -g lazydocker          # in mise's registry (aqua backend)
lazydocker                      # in a directory with a compose file, services show up
```
With [[Podman]], point it at Podman's Docker-compatible socket (`DOCKER_HOST=unix:///run/user/$UID/podman/podman.sock`).

## Where it fits
| Tool | For |
|---|---|
| lazydocker | local Docker/Compose |
| [[k9s]] | Kubernetes clusters |
| [[lazygit]] | Git |
Same keyboard-driven TUI idea at three layers.

## Gotchas
- It's a UI over the Docker API: anything with socket access is effectively root on the machine; don't expose the socket carelessly.
- Not installed yet.

## Related
- [[Docker]] · [[Podman]]
- [[k9s]]
- [[lazygit]]

## References
[^readme]: GitHub, [jesseduffield/lazydocker](https://github.com/jesseduffield/lazydocker).
