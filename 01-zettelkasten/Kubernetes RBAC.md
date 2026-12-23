---
id: "Kubernetes RBAC"
aliases:
  - RBAC
  - Role
  - ClusterRole
  - ServiceAccount
tags:
  - k8s
  - security
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-15
---
# Kubernetes RBAC

**Up:** [[Kubernetes MOC]] · [[Security MOC]]

## What it is
Role-Based Access Control: **who** (subject) can do **what** (verbs) on **which resources**.

| Object | Scope |
|---|---|
| `Role` / `RoleBinding` | one [[Namespace]] |
| `ClusterRole` / `ClusterRoleBinding` | cluster-wide (or reused per-namespace via RoleBinding) |

Subjects: Users, Groups (from your auth provider/OIDC), **ServiceAccounts** (for pods & controllers).

## Example
```yaml
apiVersion: rbac.authorization.k8s.io/v1
kind: Role
metadata: { name: pod-reader, namespace: dev }
rules:
  - apiGroups: [""]
    resources: ["pods", "pods/log"]
    verbs: ["get", "list", "watch"]
```

```bash
kubectl auth can-i delete pods -n dev --as system:serviceaccount:dev:ci
```

## Gotchas
- RBAC is additive only; there are no deny rules.
- `list secrets` effectively = read all secrets.
- Avoid `cluster-admin` for CI/CD; [[ArgoCD]] Projects can restrict what each app can deploy.

## Related
- [[Pod Security Standards]]: what pods may do, once RBAC lets them be created
- [[Workload Identity]]: ServiceAccount → cloud IAM
- [[ledge-rs Security Model]]: the same binding shape (role + subject + scope) in an app
- [[OIDC]]
- [[Cloud IAM]]
- [[Zero Trust]]
- [[ConfigMap and Secret]]

## References
- [Kubernetes docs: Using RBAC authorization](https://kubernetes.io/docs/reference/access-authn-authz/rbac/)
- [Kubernetes docs: RBAC good practices](https://kubernetes.io/docs/concepts/security/rbac-good-practices/)
