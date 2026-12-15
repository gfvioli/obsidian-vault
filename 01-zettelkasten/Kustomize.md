---
id: Kustomize
aliases:
  - kustomize
  - overlays
tags:
  - k8s
  - tools
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-15
---
# Kustomize

**Up:** [[Kubernetes MOC]] · [[CI-CD and GitOps MOC]]

## What it is
Template-free customization of Kubernetes YAML: a **base** plus per-environment **overlays** that patch it. Built into kubectl (`kubectl apply -k`).

## Layout
```
app/
├── base/
│   ├── deployment.yaml
│   ├── service.yaml
│   └── kustomization.yaml
└── overlays/
    ├── dev/kustomization.yaml
    └── prod/kustomization.yaml
```
```yaml
# overlays/prod/kustomization.yaml
resources: [../../base]
namespace: prod
images:
  - name: ghcr.io/me/web
    newTag: 1.4.2
patches:
  - target: { kind: Deployment, name: web }
    patch: |-
      - op: replace
        path: /spec/replicas
        value: 5
```

## Related
- [[Helm]]
- [[ArgoCD]]
- [[GitOps]]

## References
- [Kustomize docs](https://kubectl.docs.kubernetes.io/references/kustomize/)
- [Kubernetes docs: Managing objects with Kustomize](https://kubernetes.io/docs/tasks/manage-kubernetes-objects/kustomization/)
