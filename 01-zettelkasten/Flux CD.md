---
id: "Flux CD"
aliases:
  - Flux
  - FluxCD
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
# Flux CD

**Up:** [[CI-CD and GitOps MOC]]

## What it is
A CNCF-graduated [[GitOps]] toolkit for [[Kubernetes]], built as a set of controllers (source, kustomize, helm, notification, image-automation).

## ArgoCD vs Flux
| | [[ArgoCD]] | Flux |
|---|---|---|
| UI | Rich built-in UI | No official UI (3rd party: Weave GitOps, Capacitor) |
| Model | `Application` CRD | `GitRepository` + `Kustomization` / `HelmRelease` |
| Helm | renders with `helm template` | real Helm releases (`helm list` works) |
| Multi-cluster | central Argo managing many clusters | usually Flux per cluster |
| Image auto-update | Image Updater (add-on) | built-in image automation |

## Related
- [[GitOps Image Promotion]]: Flux image automation
- [[ArgoCD]]
- [[GitOps]]

## References
- [Flux docs](https://fluxcd.io/flux/)
- [Flux: Mozilla SOPS guide](https://fluxcd.io/flux/guides/mozilla-sops/)
