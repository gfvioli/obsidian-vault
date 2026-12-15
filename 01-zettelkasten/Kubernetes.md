---
id: Kubernetes
aliases:
  - k8s
  - K8s
tags:
  - k8s
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-15
---
# Kubernetes

**Up:** [[Kubernetes MOC]]

## What it is
A container orchestrator. You declare the desired state (in YAML) through an API, and controllers continuously work to make reality match it.

## Why it matters
Gives you scheduling, self-healing, service discovery, rolling updates, scaling and a uniform API for any cloud or on-prem.

## Key points
- Everything is an **API object** with `apiVersion`, `kind`, `metadata`, `spec` (desired) and `status` (observed).
- Core loop: [[Reconciliation Loop]].
- Architecture: [[Kubernetes Architecture]].
- Smallest deployable unit: [[Pod]]. You usually manage pods via a [[Deployment]].
- Networking: [[Kubernetes Service]], [[Ingress]], [[Kubernetes Networking]].

## Local clusters
`kind`, `k3d`, `minikube`, `k3s` (lightweight, great for homelabs)

## Related
- [[kubectl]]
- [[k9s]]
- [[Helm]]
- [[ArgoCD]]

## References
- [Kubernetes docs: Overview](https://kubernetes.io/docs/concepts/overview/)
- [Kubernetes docs: Objects](https://kubernetes.io/docs/concepts/overview/working-with-objects/)
- [kind (local clusters)](https://kind.sigs.k8s.io/)
- [k3s](https://docs.k3s.io/)
