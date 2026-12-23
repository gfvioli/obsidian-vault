---
id: "Reconciliation Loop"
aliases:
  - "Control loop"
  - "Desired state"
  - Declarative
tags:
  - k8s
  - gitops
  - concept
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-15
---
# Reconciliation Loop

**Up:** [[Kubernetes MOC]] · [[CI-CD and GitOps MOC]]

## What it is
The core pattern behind [[Kubernetes]], [[GitOps]] and declarative [[Infrastructure as Code]]:
```
loop forever:
  desired = read spec
  actual  = observe world
  if actual != desired: act to converge
```

## Why it matters
- **Self-healing**: delete a pod and it comes back.
- **Idempotency**: applying the same spec twice is safe.
- **Drift detection**: [[ArgoCD]] shows "OutOfSync" when the cluster ≠ Git.

## Declarative vs imperative
- Imperative: "run 3 more pods" (`kubectl scale`, bash scripts)
- Declarative: "there should be 3 pods" (`kubectl apply`, [[Terraform]])

## Related
- [[Idempotency]]: why reconcile loops can retry forever safely
- [[Agent Loop]]: the same idea, with an LLM as the controller
- [[Kubernetes Architecture]]
- [[Operators and CRDs]]
- [[GitOps]]
- [[Terraform]] (plan = diff desired vs actual)

## References
- [Kubernetes docs: Controllers (control loops)](https://kubernetes.io/docs/concepts/architecture/controller/)
- [OpenGitOps principles](https://opengitops.dev/)
