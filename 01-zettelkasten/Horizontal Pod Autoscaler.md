---
id: "Horizontal Pod Autoscaler"
aliases:
  - HPA
  - Autoscaling
  - HorizontalPodAutoscaler
tags:
  - k8s
type: zettel
status: seedling
area: devops
project: ledge-rs
created: 2026-12-22
---
# Horizontal Pod Autoscaler

**Up:** [[Kubernetes MOC]]

## What it is
A Kubernetes controller that **changes the replica count** of a [[Deployment]] (or StatefulSet) to keep a metric near a target. Scaling *out* (more pods), as opposed to *vertical* scaling (bigger pods). It's a [[Reconciliation Loop]]:

```
desiredReplicas = ceil(currentReplicas × currentMetric / targetMetric)
```
CPU at 140% of target with 4 pods → `ceil(4 × 1.4) = 6` pods[^hpa].

## Key points
| Piece | Notes |
|---|---|
| metrics | `Resource` (CPU/memory, % of the pod's **requests**), `Pods`/`Object`/`External` via custom metrics adapters (e.g. Prometheus Adapter, KEDA) |
| `minReplicas` / `maxReplicas` | hard bounds |
| `behavior` | scale-up/down policies and a **stabilization window** (default scale-down waits so it doesn't flap) |
| API | `autoscaling/v2` |

## Only works for stateless-ish workloads
Adding a replica must just add capacity. That's exactly why **ledge-server** can autoscale: it's stateless, all state lives in the bucket, no leader election ([[ledge-rs Architecture]]).

ledge-rs's chart[^ledge]. HPA **off by default** (`autoscaling.enabled: false`); when on, `minReplicas: 2`, `maxReplicas: 10`, target **70% CPU**. Default `replicaCount: 2`, CPU request `100m`, memory limit `512Mi`.

Things to know before turning it on for ledge-rs:
- Per-principal [[Rate Limiting|rate limits]] are **per replica**, so effective limits grow with the replica count.
- More replicas = more concurrent CAS contenders on hot branches ([[Merge Queue]]).
- Each replica has its own node/commit cache (`LEDGE_CACHE_MIB`), so cold replicas start with more S3 reads.

## Gotchas
- **CPU % is relative to requests**: no CPU request → HPA can't compute utilization.
- Don't set `replicas` in the Deployment manifest *and* use an HPA with GitOps: [[ArgoCD]] will fight the autoscaler (ignore the field or omit it).
- I/O-bound services (waiting on S3) may never show high CPU; a request-rate or latency metric fits better.
- Pair with a [[PodDisruptionBudget]] so scale-downs and node drains don't remove too much at once.

## Related
- [[HPA vs VPA vs KEDA]]
- [[PodDisruptionBudget]]
- [[Deployment]]
- [[Reconciliation Loop]]
- [[Prometheus]]: source of custom metrics

## References
[^hpa]: Kubernetes docs, [Horizontal Pod Autoscaling](https://kubernetes.io/docs/concepts/workloads/autoscaling/horizontal-pod-autoscale/).
[^ledge]: ledge-rs, [Helm chart `values.yaml`](https://github.com/guarapiche-labs/ledge-rs/blob/main/deploy/helm/ledge/values.yaml) and [`templates/hpa.yaml`](https://github.com/guarapiche-labs/ledge-rs/blob/main/deploy/helm/ledge/templates/hpa.yaml).
- KEDA, [Kubernetes Event-driven Autoscaling](https://keda.sh/)
