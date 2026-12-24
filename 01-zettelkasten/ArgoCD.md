---
id: ArgoCD
aliases:
  - "Argo CD"
  - argocd
  - Argo
tags:
  - gitops
  - k8s
  - tools
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-15
---
# ArgoCD

**Up:** [[CI-CD and GitOps MOC]] · [[Kubernetes MOC]]

## What it is
A declarative [[GitOps]] continuous-delivery tool for [[Kubernetes]]. It runs in the cluster, watches Git repos, renders manifests (plain YAML, [[Helm]], [[Kustomize]], plugins) and syncs them to the cluster, with a great UI showing the resource tree & health.

## Components
- **API server**: UI, CLI, API
- **Repo server**: clones Git and renders manifests
- **Application controller**: compares live vs desired ([[Reconciliation Loop]]) and syncs
- **ApplicationSet controller**: generates many Applications from templates
- Redis (cache), Dex (SSO, optional)

## Key concepts
- [[ArgoCD Application]]: source (repo/path/revision) → destination (cluster/namespace)
- **AppProject**: guardrails (allowed repos, destinations, resource kinds), multi-tenancy with [[Kubernetes RBAC]]
- **Sync status**: `Synced` / `OutOfSync`. **Health**: `Healthy` / `Progressing` / `Degraded`
- **Sync options**: auto-sync, `prune`, `selfHeal`, sync waves & hooks (`argocd.argoproj.io/sync-wave`)
- [[App of Apps Pattern]] and **ApplicationSets** for bootstrapping many apps

## Install & CLI
```bash
kubectl create ns argocd
kubectl apply -n argocd -f https://raw.githubusercontent.com/argoproj/argo-cd/stable/manifests/install.yaml
kubectl -n argocd get secret argocd-initial-admin-secret -o jsonpath='{.data.password}' | base64 -d
kubectl -n argocd port-forward svc/argocd-server 8080:443
argocd login localhost:8080
argocd app list; argocd app sync myapp; argocd app diff myapp
```

## Gotchas
- Without `prune: true`, resources deleted from Git stay in the cluster.
- `selfHeal: true` reverts manual changes; use `ignoreDifferences` for fields mutated by others (e.g. HPA-managed `replicas`).
- Secrets: pair with Sealed Secrets / SOPS / External Secrets, see [[Secrets Management]].
- Argo family: Argo **Rollouts** (canary/blue-green), Argo **Workflows**, Argo **Events**, Argo CD **Image Updater**.

## Related
- [[Argo Rollouts]] · [[GitOps Image Promotion]]
- [[Flux CD]]: the alternative
- [[Helm]]
- [[Kustomize]]
- [[Operators and CRDs]]

## References
- [Argo CD docs](https://argo-cd.readthedocs.io/en/stable/)
- [Argo CD: Getting started](https://argo-cd.readthedocs.io/en/stable/getting_started/)
- [Argo CD: Sync options](https://argo-cd.readthedocs.io/en/stable/user-guide/sync-options/)
- [Argo CD: Sync phases and waves](https://argo-cd.readthedocs.io/en/stable/user-guide/sync-waves/)
- [Argo Rollouts](https://argoproj.github.io/rollouts/)
