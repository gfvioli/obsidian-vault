---
id: Namespace
aliases:
  - Namespaces
  - "k8s namespace"
tags:
  - k8s
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-15
---
# Namespace

**Up:** [[Kubernetes MOC]]

## What it is
A logical partition of a cluster: a scope for names, [[Kubernetes RBAC]], ResourceQuotas, LimitRanges and [[Network Policy]].

## Key points
- Not a hard security boundary on its own. Combine with RBAC + NetworkPolicy + Pod Security.
- Some objects are cluster-scoped (Nodes, PVs, ClusterRoles, CRDs, Namespaces themselves).
- DNS: `svc.namespace.svc.cluster.local` (see [[Kubernetes Service]]).

```bash
kubectl get ns
kubectl config set-context --current --namespace=dev
kubectl api-resources --namespaced=false
```

## Related
- [[Kubernetes RBAC]]
- [[kubectl]]

## References
- [Kubernetes docs: Namespaces](https://kubernetes.io/docs/concepts/overview/working-with-objects/namespaces/)
- [Kubernetes docs: Resource quotas](https://kubernetes.io/docs/concepts/policy/resource-quotas/)
