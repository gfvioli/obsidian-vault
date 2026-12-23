---
id: PodDisruptionBudget
aliases:
  - PDB
  - "Pod disruption budget"
  - "Voluntary disruptions"
  - "Node drain"
tags:
  - k8s
type: zettel
status: seedling
area: devops
project: ledge-rs
created: 2026-12-22
---
# PodDisruptionBudget

**Up:** [[Kubernetes MOC]]

## What it is
A promise you make to the cluster: "**during voluntary disruptions, keep at least N pods of this app running**" (or "make at most N unavailable"). The eviction API respects it, so `kubectl drain`, node upgrades and cluster-autoscaler scale-downs wait instead of taking all your replicas down at once[^pdb].

```yaml
apiVersion: policy/v1
kind: PodDisruptionBudget
spec:
  minAvailable: 1          # or maxUnavailable: 1
  selector:
    matchLabels: {app.kubernetes.io/name: ledge}
```

## Voluntary vs involuntary
| Voluntary (PDB applies) | Involuntary (PDB can't help) |
|---|---|
| node drain for upgrade/maintenance | node hardware failure, kernel panic |
| cluster autoscaler removing a node | cloud VM deleted, zone outage |
| evictions through the eviction API | OOM kill |
For involuntary failures you need replicas spread across nodes/zones (topology spread constraints, anti-affinity).

## In ledge-rs
The chart enables a PDB **by default** with `minAvailable: 1`, alongside `replicaCount: 2`: a node drain can move one ledge-server pod at a time while the other keeps serving[^ledge]. Because the server is stateless and drains in-flight requests on SIGTERM (`terminationGracePeriodSeconds: 30`), a rolling eviction is invisible to clients (retries cover the rest).

## Gotchas
- `minAvailable` equal to the replica count (e.g. 1 with 1 replica) **blocks drains forever**; cluster upgrades hang. Keep at least one spare.
- A PDB doesn't affect Deployment rolling updates; those use `maxUnavailable`/`maxSurge` in the Deployment.
- Pair with a [[Horizontal Pod Autoscaler]]'s `minReplicas` ≥ 2, or the budget has nothing to spare.

## Related
- [[Topology Spread Constraints]]: protection against involuntary disruptions
- [[Horizontal Pod Autoscaler]]
- [[Deployment]]
- [[Pod]]
- [[Managed Kubernetes]]: node upgrades are where PDBs matter most

## References
[^pdb]: Kubernetes docs, [Disruptions](https://kubernetes.io/docs/concepts/workloads/pods/disruptions/).
[^ledge]: ledge-rs, [Helm chart `values.yaml`](https://github.com/guarapiche-labs/ledge-rs/blob/main/deploy/helm/ledge/values.yaml) and [`templates/pdb.yaml`](https://github.com/guarapiche-labs/ledge-rs/blob/main/deploy/helm/ledge/templates/pdb.yaml).
- Kubernetes docs, [Specifying a Disruption Budget for your Application](https://kubernetes.io/docs/tasks/run-application/configure-pdb/)
