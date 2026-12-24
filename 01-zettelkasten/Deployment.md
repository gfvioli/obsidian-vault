---
id: Deployment
aliases:
  - Deployments
  - ReplicaSet
tags:
  - k8s
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-15
---
# Deployment

**Up:** [[Kubernetes MOC]]

## What it is
Manages stateless [[Pod]]s declaratively. A Deployment owns **ReplicaSets**, which own Pods. Changing the pod template creates a new ReplicaSet and does a **rolling update**.

## Example
```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: web
spec:
  replicas: 3
  selector:
    matchLabels: { app: web }
  strategy:
    type: RollingUpdate
    rollingUpdate: { maxSurge: 1, maxUnavailable: 0 }
  template:
    metadata:
      labels: { app: web }
    spec:
      containers:
        - name: web
          image: ghcr.io/me/web:1.4.2
```

## Useful commands
```bash
kubectl rollout status deploy/web
kubectl rollout history deploy/web
kubectl rollout undo deploy/web
kubectl set image deploy/web web=ghcr.io/me/web:1.4.3   # imperative, avoid with GitOps
```

## Gotchas
- `selector` is immutable after creation.
- With [[GitOps]], don't `kubectl edit`/`set image`. [[ArgoCD]] will revert it (or show drift).
- Stateful apps → StatefulSet (stable names + per-pod volumes).

## Related
- [[Deployment Strategies]] · [[Resource Requests and Limits]]
- [[StatefulSet]] · [[DaemonSet]] · [[Job and CronJob]]: the other workload controllers
- [[Horizontal Pod Autoscaler]] · [[PodDisruptionBudget]]
- [[Pod]]
- [[Kubernetes Service]]
- [[Reconciliation Loop]]

## References
- [Kubernetes docs: Deployments](https://kubernetes.io/docs/concepts/workloads/controllers/deployment/)
- [Kubernetes docs: StatefulSets](https://kubernetes.io/docs/concepts/workloads/controllers/statefulset/)
