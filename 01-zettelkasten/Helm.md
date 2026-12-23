---
id: Helm
aliases:
  - "Helm chart"
  - helm
tags:
  - k8s
  - tools
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-15
---
# Helm

**Up:** [[Kubernetes MOC]] · [[CI-CD and GitOps MOC]]

## What it is
The package manager for [[Kubernetes]]. A **chart** = Go-templated manifests + `values.yaml`. A **release** = an installed instance of a chart.

## Commands
```bash
helm repo add bitnami https://charts.bitnami.com/bitnami
helm search repo redis
helm show values bitnami/redis > values.yaml
helm upgrade --install my-redis bitnami/redis -n data --create-namespace -f values.yaml
helm template . -f values-prod.yaml | less   # render locally, great for reviewing
helm list -A; helm rollback my-redis 1
```

## Helm vs Kustomize
| [[Helm]] | [[Kustomize]] |
|---|---|
| templating + packaging + releases | template-free patching/overlays |
| great for distributing 3rd party apps | great for your own apps across envs |

Common combo: Helm for 3rd-party charts, Kustomize for own apps, both rendered by [[ArgoCD]].

## Gotchas
- With [[ArgoCD]], Helm is used only to **render** (`helm template`), so `helm list` shows nothing.
- Templating YAML with whitespace-sensitive Go templates is error-prone. Use `helm lint` and `nindent`.

## Related
- [[JSON Schema]]: `values.schema.json` validates values on install
- [[Kustomize]]
- [[ArgoCD Application]]

## References
- [Helm docs](https://helm.sh/docs/)
- [Helm chart best practices](https://helm.sh/docs/chart_best_practices/)
- [Artifact Hub (find charts)](https://artifacthub.io/)
