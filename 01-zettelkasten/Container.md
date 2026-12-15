---
id: Container
aliases:
  - Containers
  - "Linux container"
tags:
  - containers
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-15
---
# Container

**Up:** [[Kubernetes MOC]]

## What it is
A process (or group of processes) isolated by Linux kernel features. It's **not a VM**: there's no separate kernel.
- **Namespaces** isolate what the process *sees* (pid, net, mnt, uts, ipc, user).
- **cgroups** limit what it can *use* (CPU, memory, IO).
- **Union filesystem** (overlayfs) stacks the read-only image layers with a writable layer on top.

## Why it matters
"Works on my machine" goes away: the app ships with its userland dependencies as a [[Container Image]].

## Key points
- Containers are ephemeral. Persist data in volumes.
- One main process per container (PID 1). It must handle signals (SIGTERM) properly.
- The runtime stack: [[Docker]]/Podman (CLI) → containerd/CRI-O → runc (OCI runtime).

## Gotchas
- Container ≠ security boundary as strong as a VM (shared kernel).
- PID 1 doesn't get default signal handlers → use `tini` or `exec` form in Dockerfile.

## Related
- [[Container Image]]
- [[Docker]]
- [[Pod]]

## References
- [Docker docs: What is a container?](https://docs.docker.com/learn/content/what-is-a-container/)
- [man7: namespaces(7)](https://man7.org/linux/man-pages/man7/namespaces.7.html)
- [man7: cgroups(7)](https://man7.org/linux/man-pages/man7/cgroups.7.html)
- [Open Container Initiative (OCI)](https://opencontainers.org/)
