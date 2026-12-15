---
id: "App of Apps Pattern"
aliases:
  - "App of Apps"
  - ApplicationSet
tags:
  - gitops
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-15
---
# App of Apps Pattern

**Up:** [[ArgoCD]] · [[CI-CD and GitOps MOC]]

## What it is
One root [[ArgoCD Application]] whose path contains *other* Application manifests. Applying the root bootstraps a whole cluster: you only `kubectl apply` once and everything else comes from Git.

```
root-app ──► apps/
              ├── cert-manager.yaml   (Application)
              ├── ingress.yaml        (Application)
              ├── monitoring.yaml     (Application)
              └── web.yaml            (Application)
```

## ApplicationSet: the scalable evolution
Generates Applications from **generators**: list, cluster, git directory, matrix…
```yaml
apiVersion: argoproj.io/v1alpha1
kind: ApplicationSet
metadata: { name: apps, namespace: argocd }
spec:
  generators:
    - git:
        repoURL: https://github.com/me/gitops-config.git
        revision: main
        directories: [{ path: apps/* }]
  template:
    metadata: { name: '{{path.basename}}' }
    spec:
      project: default
      source: { repoURL: https://github.com/me/gitops-config.git, targetRevision: main, path: '{{path}}' }
      destination: { server: https://kubernetes.default.svc, namespace: '{{path.basename}}' }
      syncPolicy: { automated: { prune: true, selfHeal: true } }
```

## Gotchas
- Use **sync waves** so CRDs/operators ([[cert-manager]]) exist before things that use them.

## Related
- [[GitOps]]
- [[ArgoCD]]

## References
- [Argo CD: Cluster bootstrapping (app of apps)](https://argo-cd.readthedocs.io/en/stable/operator-manual/cluster-bootstrapping/)
- [Argo CD: ApplicationSet](https://argo-cd.readthedocs.io/en/stable/operator-manual/applicationset/)
