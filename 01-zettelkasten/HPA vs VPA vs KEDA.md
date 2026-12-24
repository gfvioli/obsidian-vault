---
id: "HPA vs VPA vs KEDA"
aliases:
  - "Vertical Pod Autoscaler"
  - VPA
  - KEDA
  - "Kubernetes autoscaling"
  - "Cluster Autoscaler"
  - Karpenter
tags:
  - k8s
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-23
---
# HPA vs VPA vs KEDA

**Up:** [[Kubernetes MOC]]

## The short answer to the open question
They scale **different things** and are often combined:
| | Scales | Based on | Scale to zero |
|---|---|---|---|
| **[[Horizontal Pod Autoscaler|HPA]]** | number of pods | CPU/memory utilization, custom/external metrics | no (min ≥ 1) |
| **VPA** (Vertical Pod Autoscaler) | each pod's **requests/limits** | observed usage history | n/a |
| **KEDA** | number of pods (via an HPA it manages) or Jobs | **event sources**: queue length, Kafka lag, cron, Prometheus queries, HTTP… | **yes** |
| Cluster Autoscaler / Karpenter | number of **nodes** | pending pods that don't fit | n/a |

## VPA
Watches actual usage and recommends or applies better `requests`/`limits` ([[Resource Requests and Limits]]). Update modes include `Off` (recommendations only), `Initial` (set at pod creation), `Recreate` (evict to apply), and in-place modes on clusters that support in-place pod resource updates[^vpa]. It respects [[PodDisruptionBudget|PodDisruptionBudgets]].

## KEDA
"Created by Microsoft and Red Hat"; it doesn't replace the HPA but **feeds it external metrics**, extending autoscaling beyond CPU/memory to event sources, and scales down **to zero** when things go quiet. For batch work it can create **one Job per event** instead of scaling a Deployment[^keda]. CNCF project.

## How to combine them
- **Stateless web service**: HPA on CPU or request rate; VPA in `Off` mode to right-size requests.
- **Queue workers / event-driven**: KEDA (scale on backlog, to zero when idle).
- **Single-replica or hard-to-shard apps**: VPA (vertical is the only option).
- Plus a **node autoscaler**, or pod autoscaling just creates Pending pods.

## Gotchas
- **Don't let HPA and VPA fight over the same metric**: an HPA scaling on CPU% and a VPA changing CPU requests feed back into each other. Use VPA for memory or in recommendation mode, or HPA on a custom metric.
- Scale-to-zero means the **first request waits** for a cold start; fine for queues, often bad for synchronous HTTP (KEDA has an HTTP add-on for that case).
- HPA percentages are relative to **requests**; wrong requests = wrong scaling.

## Related
- [[Horizontal Pod Autoscaler]]
- [[Resource Requests and Limits]]
- [[Job and CronJob]]: KEDA can spawn Jobs per event
- [[Serverless Compute]]: scale-to-zero is the serverless promise

## References
[^vpa]: Kubernetes docs, [Vertical Pod Autoscaling](https://kubernetes.io/docs/concepts/workloads/autoscaling/vertical-pod-autoscale/).
[^keda]: KEDA docs, [KEDA concepts](https://keda.sh/docs/latest/concepts/).
- Kubernetes docs, [Node autoscaling](https://kubernetes.io/docs/concepts/cluster-administration/node-autoscaling/)
- Karpenter, [docs](https://karpenter.sh/docs/)
