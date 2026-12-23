---
id: DaemonSet
aliases:
  - DaemonSets
  - ds
  - "Node agent"
tags:
  - k8s
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-22
---
# DaemonSet

**Up:** [[Kubernetes MOC]]

## What it is
A controller that runs **one copy of a pod on every node** (or every node matching a selector). New nodes get one automatically; removed nodes' pods are garbage-collected[^ds]. It's how you run **node-level agents**.

| Typical DaemonSet | Why per node |
|---|---|
| log collector (Fluent Bit, Vector, Alloy) | reads that node's container logs ([[Structured Logging]]) |
| node-exporter | node metrics for [[Prometheus]] |
| CNI plugin (Calico, Cilium) | networking on each node ([[Kubernetes Networking]]) |
| kube-proxy | Service routing on each node |
| CSI node plugin | mounting volumes on each node |
| security agents (Falco) | watching syscalls per node |

## Key points
- Restrict to some nodes with `nodeSelector` / node affinity (e.g. only GPU nodes).
- Must **tolerate taints** to run on special nodes (control plane, dedicated pools).
- Rolling updates: `updateStrategy.rollingUpdate.maxUnavailable` (one node at a time by default).
- Often uses `hostPath`, `hostNetwork` or privileged access, which is why it collides with [[Pod Security Standards]]; keep agents in their own namespace with a looser policy.

## Example
```bash
kubectl get ds -A                              # what runs on every node
kubectl -n kube-system rollout status ds/kube-proxy
```

## Gotchas
- Its resource requests are paid on **every** node: a 200 MiB agent on 100 nodes is 20 GiB.
- Managed Kubernetes often runs several of its own; check before adding another agent that does the same.

## Related
- [[Deployment]] · [[StatefulSet]] · [[Job and CronJob]]
- [[Kubernetes Architecture]]
- [[Observability]]

## References
[^ds]: Kubernetes docs, [DaemonSet](https://kubernetes.io/docs/concepts/workloads/controllers/daemonset/).
- Kubernetes docs, [Taints and Tolerations](https://kubernetes.io/docs/concepts/scheduling-eviction/taint-and-toleration/)
