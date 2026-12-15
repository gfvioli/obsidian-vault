---
id: "ArgoCD Application"
aliases:
  - "Argo Application"
  - "Application CRD"
tags:
  - gitops
  - k8s
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-15
---
# ArgoCD Application

**Up:** [[ArgoCD]]

## What it is
The core [[ArgoCD]] CRD: "take *this* from Git and make it so *there*".

## Example
```yaml
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  name: web-prod
  namespace: argocd
  finalizers: [resources-finalizer.argocd.argoproj.io]   # delete app → delete its resources
spec:
  project: default
  source:
    repoURL: https://github.com/me/gitops-config.git
    targetRevision: main
    path: apps/web/overlays/prod          # Kustomize auto-detected
    # helm:
    #   valueFiles: [values-prod.yaml]
  destination:
    server: https://kubernetes.default.svc
    namespace: web
  syncPolicy:
    automated:
      prune: true
      selfHeal: true
    syncOptions:
      - CreateNamespace=true
```

## Related
- [[App of Apps Pattern]]
- [[Kustomize]]
- [[Helm]]

## References
- [Argo CD: Declarative setup (Application spec)](https://argo-cd.readthedocs.io/en/stable/operator-manual/declarative-setup/)
- [Argo CD: Automated sync policy](https://argo-cd.readthedocs.io/en/stable/user-guide/auto_sync/)
