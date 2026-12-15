---
id: "ConfigMap and Secret"
aliases:
  - ConfigMap
  - "Kubernetes Secret"
tags:
  - k8s
  - security
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-15
---
# ConfigMap and Secret

**Up:** [[Kubernetes MOC]] · [[Security MOC]]

## What it is
Ways to decouple configuration from the [[Container Image]].
- **ConfigMap**: non-sensitive key/value or files.
- **Secret**: sensitive data. **base64-encoded, NOT encrypted** by default.

## Consuming them
- As env vars (`envFrom`, `valueFrom`): **not** updated on change, so pods need a restart.
- As mounted volumes: files update eventually (except with `subPath`).

## Gotchas
- Anyone with `get secrets` in a [[Namespace]] can read them, so lock down via [[Kubernetes RBAC]].
- Enable **encryption at rest** for etcd.
- Never commit plain Secrets to Git, even with [[GitOps]]. See [[Secrets Management]] (Sealed Secrets, SOPS, External Secrets Operator).
- Rollout on config change: Helm checksum annotation trick, or Reloader.

## Related
- [[Pod]]
- [[Secrets Management]]

## References
- [Kubernetes docs: ConfigMaps](https://kubernetes.io/docs/concepts/configuration/configmap/)
- [Kubernetes docs: Secrets](https://kubernetes.io/docs/concepts/configuration/secret/)
- [Kubernetes docs: Encrypting data at rest](https://kubernetes.io/docs/tasks/administer-cluster/encrypt-data/)
- [Stakater Reloader](https://github.com/stakater/Reloader)
