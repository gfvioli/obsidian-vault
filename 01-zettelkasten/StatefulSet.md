---
id: StatefulSet
aliases:
  - StatefulSets
  - sts
  - "Headless Service"
  - volumeClaimTemplates
tags:
  - k8s
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-22
---
# StatefulSet

**Up:** [[Kubernetes MOC]]

## What it is
The workload controller for pods that need an **identity that survives rescheduling**. Use it when an app needs one or more of these[^sts].
- **stable, unique network names** (`db-0`, `db-1`, reachable as `db-0.db.ns.svc` through a *headless* Service);
- **stable, persistent storage** per replica (`volumeClaimTemplates` → one PVC per pod, reattached when the pod moves);
- **ordered** deployment, scaling and rolling updates (`db-0` before `db-1`; scale down from the highest ordinal).
If none of that applies, use a [[Deployment]].

## Deployment vs StatefulSet
| | [[Deployment]] | StatefulSet |
|---|---|---|
| Pod names | random suffix | ordinal: `name-0`, `name-1`… |
| Storage | shared or none | a PVC per replica, kept on delete/scale-down |
| Order | all at once | one by one, in order |
| Typical | stateless APIs | databases, Kafka, ZooKeeper/etcd, Elasticsearch |

## Example
```yaml
apiVersion: apps/v1
kind: StatefulSet
metadata: {name: db}
spec:
  serviceName: db               # headless Service giving stable DNS
  replicas: 3
  selector: {matchLabels: {app: db}}
  template: { ... }
  volumeClaimTemplates:
    - metadata: {name: data}
      spec: {accessModes: [ReadWriteOncePod], resources: {requests: {storage: 10Gi}}}
```

## Gotchas
- A StatefulSet gives **identity and disks**, not replication, failover or backups: the app (or an [[Operators and CRDs|operator]]) has to do that. Running databases on Kubernetes usually means an operator (CloudNativePG, Strimzi…).
- PVCs are **not deleted** when you scale down or delete the set (by default); clean up deliberately.
- Avoiding state is often the better design: e.g. ledge-server keeps *all* state in object storage so it can be a plain Deployment with an HPA ([[ledge-rs Architecture]]).

## Related
- [[Deployment]]
- [[DaemonSet]]
- [[Job and CronJob]]
- [[Kubernetes Service]]: headless Services (`clusterIP: None`)

## References
[^sts]: Kubernetes docs, [StatefulSets](https://kubernetes.io/docs/concepts/workloads/controllers/statefulset/).
- Kubernetes docs, [Persistent Volumes](https://kubernetes.io/docs/concepts/storage/persistent-volumes/)
