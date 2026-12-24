---
id: Pod
aliases:
  - Pods
tags:
  - k8s
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-15
---
# Pod

**Up:** [[Kubernetes MOC]]

## What it is
The smallest deployable unit in [[Kubernetes]]: one or more [[Container]]s that share a **network namespace** (same IP, talk over `localhost`) and can share volumes.

## Key points
- Pods are **ephemeral & disposable**. Don't create them directly; use a [[Deployment]] (or StatefulSet, Job…).
- Patterns: **sidecar** (log shipper, proxy), **init containers** (run-to-completion before the app).
- **Probes**: `readinessProbe` (send traffic?), `livenessProbe` (restart?), `startupProbe` (slow boot).
- **Resources**: `requests` drive scheduling, `limits` cap usage (memory over limit → OOMKilled).

## Example
```yaml
apiVersion: v1
kind: Pod
metadata:
  name: web
  labels: { app: web }
spec:
  containers:
    - name: nginx
      image: nginx:1.27
      ports: [{ containerPort: 80 }]
      resources:
        requests: { cpu: 100m, memory: 64Mi }
        limits:   { memory: 128Mi }
      readinessProbe:
        httpGet: { path: /, port: 80 }
```

## Debugging
```bash
kubectl describe pod web        # events! (ImagePullBackOff, FailedScheduling…)
kubectl logs web -c nginx --previous
kubectl exec -it web -- sh
```

## Gotchas
- `CrashLoopBackOff` = container keeps exiting. Check `logs --previous`.
- A missing readiness probe means traffic arrives before the app is ready.

## Related
- [[Resource Requests and Limits]]
- [[Kubernetes Probes]] · [[Graceful Shutdown]] · [[Topology Spread Constraints]]
- [[Deployment]]
- [[Kubernetes Service]]: selects pods by labels
- [[ConfigMap and Secret]]

## References
- [Kubernetes docs: Pods](https://kubernetes.io/docs/concepts/workloads/pods/)
- [Kubernetes docs: Probes](https://kubernetes.io/docs/concepts/workloads/pods/probes/)
- [Kubernetes docs: Resource management](https://kubernetes.io/docs/concepts/configuration/manage-resources-containers/)
