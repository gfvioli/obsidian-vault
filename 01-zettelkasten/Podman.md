---
id: Podman
aliases:
  - podman
tags:
  - containers
  - tools
type: zettel
status: seedling
area: tooling
project: dotfiles
created: 2026-12-15
---
# Podman

**Up:** [[Kubernetes MOC]] · [[Terminal Workflow MOC]]

## What it is
A **daemonless**, **rootless-by-default** container engine with a Docker-compatible CLI (`alias docker=podman` mostly works). Made by Red Hat; uses the same OCI images as [[Docker]].

## Why it's interesting
- No root daemon → smaller attack surface
- Native **pods** (like k8s [[Pod]]s): containers sharing a network namespace
- Kubernetes bridge:
  ```bash
  podman generate kube mypod > pod.yaml   # from running pod → k8s YAML
  podman kube play pod.yaml               # run k8s YAML locally
  ```
- **Quadlets**: run containers as systemd services with `.container` unit files

## Related
- [[Docker]]
- [[Container]]

## References
- [Podman documentation](https://docs.podman.io/en/latest/)
- [podman-kube-play](https://docs.podman.io/en/latest/markdown/podman-kube-play.1.html)
- [Quadlet (podman-systemd.unit)](https://docs.podman.io/en/latest/markdown/podman-systemd.unit.5.html)
