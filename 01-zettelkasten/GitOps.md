---
id: GitOps
aliases:
  - "Git Ops"
tags:
  - gitops
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-15
---
# GitOps

**Up:** [[CI-CD and GitOps MOC]]

## What it is
Operating infrastructure and apps with Git as the **single source of truth** for the desired state. An agent in the cluster **pulls** and continuously reconciles.

## The 4 OpenGitOps principles[^opengitops]
1. **Declarative**: desired state is expressed declaratively.
2. **Versioned & immutable**: stored in Git, with full history.
3. **Pulled automatically**: agents pull the desired state.
4. **Continuously reconciled**: see [[Reconciliation Loop]].

## Why it matters
- Rollback = `git revert`.
- Audit log = `git log`. Change review = Pull Requests.
- Disaster recovery: point a new cluster at the repo.
- No cluster credentials in CI.

## Repo strategies
- App code and config in **separate repos** (common): CI bumps the image tag in the config repo.
- Env per directory (`envs/dev`, `envs/prod`), not env per branch.

## Tools
- [[ArgoCD]]
- [[Flux CD]]

## Gotchas
- Secrets can't go to Git in plain text, see [[Secrets Management]].
- Manual `kubectl edit` gets reverted (that's a feature).

## Related
- [[CI-CD]]
- [[Kustomize]]
- [[Helm]]

## References
[^opengitops]: OpenGitOps, [Principles v1.0.0](https://opengitops.dev/).
- [OpenGitOps](https://opengitops.dev/)
- [Argo CD docs](https://argo-cd.readthedocs.io/en/stable/)
- [Flux docs](https://fluxcd.io/flux/)
