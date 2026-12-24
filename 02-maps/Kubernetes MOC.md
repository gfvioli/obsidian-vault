---
id: "Kubernetes MOC"
aliases:
  - "K8s MOC"
tags:
  - moc
  - k8s
type: moc
status: budding
area: ""
project: ""
created: 2026-12-15
---
# Kubernetes MOC

**Up:** [[DevOps MOC]]

## Foundations
- [[Container]] → [[Container Image]] → [[Docker]] / [[Podman]]
- [[Kubernetes]]: what & why
- [[Kubernetes Architecture]]: control plane & nodes
- [[Reconciliation Loop]]: the core idea behind all of k8s

## Workloads
- [[Pod]]
- [[Deployment]] (and ReplicaSets)
- StatefulSet / DaemonSet / Job / CronJob: *to write*

## Config
- [[ConfigMap and Secret]]
- [[Namespace]]

## Networking
- [[Kubernetes Service]]
- [[Ingress]] and [[Gateway API]]
- [[Kubernetes Networking]] (CNI)
- [[Network Policy]]
- [[Service Mesh]]

## Security
- [[Kubernetes RBAC]]
- [[Network Policy]]
- [[cert-manager]]

## Extending
- [[Operators and CRDs]]

## Agent additions (2026-12-22)
- Minimal, non-root images: [[Distroless Images]] (multi-stage builds, cargo-chef)
- Validating chart values: [[JSON Schema]] (`values.schema.json`)
- Scaling and availability: [[Horizontal Pod Autoscaler]] · [[PodDisruptionBudget]] · [[Topology Spread Constraints]]
- Zero-downtime basics: [[Kubernetes Probes]] · [[Graceful Shutdown]]
- Workloads you had as *to write*: [[StatefulSet]] · [[DaemonSet]] · [[Job and CronJob]]
- Pod hardening: [[Pod Security Standards]]
- Your open questions: [[Resource Requests and Limits]] (QoS classes, eviction) · [[HPA vs VPA vs KEDA]]
- Rollouts: [[Deployment Strategies]] · [[Argo Rollouts]]

## Packaging & deploying
- [[Helm]]
- [[Kustomize]]
- [[ArgoCD]] (see [[CI-CD and GitOps MOC]])

## In the cloud
- [[Managed Kubernetes]]: EKS vs AKS vs GKE
- [[Workload Identity]]: pods → cloud IAM without keys

## Tools
- [[kubectl]]
- [[k9s]]
- [[jq and yq]]

## Open questions
- [ ] How do requests/limits interact with QoS classes and eviction?
- [ ] HPA vs VPA vs KEDA?

## References
- [Kubernetes documentation](https://kubernetes.io/docs/home/)
- [Kubernetes the Hard Way](https://github.com/kelseyhightower/kubernetes-the-hard-way)
- [CNCF Landscape](https://landscape.cncf.io/)
