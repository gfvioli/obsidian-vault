---
id: "Topology Spread Constraints"
aliases:
  - "Pod anti-affinity"
  - topologySpreadConstraints
  - "Zone spreading"
  - Affinity
tags:
  - k8s
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-22
---
# Topology Spread Constraints

**Up:** [[Kubernetes MOC]]

## What it is
Scheduler rules that **spread a workload's pods across failure domains** (nodes, zones, regions), so one node or zone failing doesn't take out every replica. Two tools:

| Tool | Says | Good for |
|---|---|---|
| **pod anti-affinity** | "don't put me next to pods with label X" (on the same node/zone) | hard "one per node" rules |
| **topology spread constraints** | "keep the count of my pods per domain within `maxSkew`" | even spreading at any scale |

```yaml
topologySpreadConstraints:
  - maxSkew: 1
    topologyKey: topology.kubernetes.io/zone      # or kubernetes.io/hostname
    whenUnsatisfiable: ScheduleAnyway             # or DoNotSchedule
    labelSelector:
      matchLabels: {app.kubernetes.io/name: myapp}
```
- `maxSkew: 1`: no domain may have more than 1 pod above the least-loaded one.
- `topologyKey`: the node label defining domains (well-known labels for zone and hostname).
- `whenUnsatisfiable`: `DoNotSchedule` (hard, pods may stay Pending) vs `ScheduleAnyway` (soft preference)[^tsc].

## Why it matters
Replicas give no availability if they all land on one node. The [[PodDisruptionBudget]] protects against *voluntary* evictions; spreading is what protects against *involuntary* ones (node crash, zone outage).

## Gotchas
- Hard constraints + too few nodes/zones = Pending pods. Start with `ScheduleAnyway` for zones.
- Spreading only happens at scheduling time; it doesn't rebalance running pods (the descheduler can).
- Clusters often set **default** cluster-level spread constraints; check before adding your own.
- Charts commonly expose an `affinity` value (and sometimes `topologySpreadConstraints`); e.g. the ledge-rs chart passes `affinity` through as-is, so spreading is the operator's choice.

## Related
- [[PodDisruptionBudget]]
- [[Kubernetes Architecture]]: the scheduler makes these decisions
- [[Managed Kubernetes]]: multi-zone node pools

## References
[^tsc]: Kubernetes docs, [Pod Topology Spread Constraints](https://kubernetes.io/docs/concepts/scheduling-eviction/topology-spread-constraints/).
- Kubernetes docs, [Assigning Pods to Nodes: affinity and anti-affinity](https://kubernetes.io/docs/concepts/scheduling-eviction/assign-pod-node/#affinity-and-anti-affinity)
- Kubernetes docs, [Well-Known Labels](https://kubernetes.io/docs/reference/labels-annotations-taints/)
