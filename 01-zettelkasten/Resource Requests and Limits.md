---
id: "Resource Requests and Limits"
aliases:
  - "Requests and limits"
  - "QoS classes"
  - "Guaranteed Burstable BestEffort"
  - OOMKilled
  - "CPU throttling"
  - "Node-pressure eviction"
tags:
  - k8s
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-23
---
# Resource Requests and Limits

**Up:** [[Kubernetes MOC]]

## What it is
Each container can declare, per resource (CPU, memory):
- **request**: what it's *guaranteed*; the scheduler only places the pod on a node with that much unreserved capacity.
- **limit**: the *ceiling*; the kernel enforces it.

```yaml
resources:
  requests: {cpu: 100m, memory: 128Mi}
  limits:   {memory: 512Mi}          # common pattern: memory limit, no CPU limit
```

## CPU vs memory behave differently[^res]
| | CPU (compressible) | Memory (incompressible) |
|---|---|---|
| request | a **weight**: under contention, bigger requests get more CPU time | reserved for scheduling |
| over the limit | **throttled** (the cgroup waits until the next period) | **OOM-killed** (`OOMKilled`, container restarts) |

## QoS classes (answering the open question)
Kubernetes derives a **Quality of Service class** from requests and limits[^qos].
| Class | When | Treatment |
|---|---|---|
| **Guaranteed** | every container has CPU and memory requests **equal to** limits | evicted last |
| **Burstable** | anything in between (at least one request or limit set) | middle |
| **BestEffort** | no requests or limits at all | evicted first, can use idle capacity |

**Node-pressure eviction**: when a node runs short of memory/disk, the kubelet evicts pods in this order: BestEffort and Burstable pods **using more than their requests** first (by priority, then by how far over request), then Guaranteed and Burstable pods within their requests, by priority[^evict]. So: **usage above request is what puts a pod at risk**, not the class name alone. (This is different from the per-container OOM kill at the limit.)

## Practical defaults (opinion, common advice)
- Always set **requests** (scheduling, [[Horizontal Pod Autoscaler|HPA]] percentages and eviction all depend on them).
- Set a **memory limit** (often = request for critical pods, which makes memory predictable).
- Be careful with **CPU limits**: throttling causes latency spikes even when the node is idle; many teams set CPU requests only. ledge-rs's chart follows this pattern: `requests: {cpu: 100m, memory: 128Mi}`, `limits: {memory: 512Mi}`.
- Right-size from real usage (VPA in recommendation mode, Prometheus): see [[HPA vs VPA vs KEDA]].

## Gotchas
- JVMs, Python and Node may not respect container memory limits unless configured (heap sizes, `GOMEMLIMIT`, etc.).
- Namespaces can enforce defaults and caps with **LimitRange** and **ResourceQuota**.
- Requests that are too high waste money; too low cause noisy-neighbor problems and evictions.

## Related
- [[Pod]]
- [[HPA vs VPA vs KEDA]]
- [[Kubernetes Architecture]]: the scheduler and kubelet
- [[PodDisruptionBudget]]: doesn't protect against node-pressure eviction

## References
[^res]: Kubernetes docs, [Resource Management for Pods and Containers](https://kubernetes.io/docs/concepts/configuration/manage-resources-containers/).
[^qos]: Kubernetes docs, [Pod Quality of Service Classes](https://kubernetes.io/docs/concepts/workloads/pods/pod-qos/).
[^evict]: Kubernetes docs, [Node-pressure Eviction](https://kubernetes.io/docs/concepts/scheduling-eviction/node-pressure-eviction/).
