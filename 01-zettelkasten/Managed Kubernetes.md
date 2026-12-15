---
id: "Managed Kubernetes"
aliases:
  - EKS
  - AKS
  - GKE
  - "GKE Autopilot"
  - "AKS Automatic"
  - "EKS Auto Mode"
tags:
  - cloud
  - k8s
type: zettel
status: seedling
area: cloud
project: ""
created: 2026-12-15
---
# Managed Kubernetes

**Up:** [[Cloud Providers MOC]] · [[Kubernetes MOC]]

The provider runs the control plane ([[Kubernetes Architecture]]); you run (or rent) the nodes.

| | **EKS** (AWS) | **AKS** (Azure) | **GKE** (Google) |
|---|---|---|---|
| Control-plane fee | $0.10 per cluster-hour; more on extended-support versions[^eks] | **Free tier** (no SLA); Standard/Premium add an uptime SLA[^aks] | $0.10 per cluster-hour; free-tier credit ≈ 1 zonal or Autopilot cluster[^gke] |
| Hands-off mode | **EKS Auto Mode**, Fargate profiles | **AKS Automatic** (Standard tier by default)[^aks] | **Autopilot** (pay per pod resources) |
| Node groups | managed node groups, Karpenter | node pools (VM Scale Sets) | node pools |
| Networking | VPC CNI: pods get VPC IPs (watch IP exhaustion) | Azure CNI overlay / VNet IPs; Cilium dataplane option | VPC-native alias IPs; Dataplane V2 (Cilium/eBPF) |
| Ingress / Gateway | AWS Load Balancer Controller | Application Gateway for Containers | GKE Gateway controller |
| Pod identity | EKS Pod Identity / IRSA | Entra Workload ID | Workload Identity Federation for GKE |
| K8s-native cloud resources | ACK | Azure Service Operator | Config Connector |
| Fleet / multi-cluster | (DIY: ArgoCD hub, Karpenter) | **Azure Kubernetes Fleet Manager**, Azure Arc | GKE Fleets, Config Sync |
| GitOps add-on | **EKS Capabilities**: managed Argo CD, ACK, KRO[^eks] | Flux via Azure Arc / AKS GitOps extension | Config Sync |
| CLI to get creds | `aws eks update-kubeconfig` | `az aks get-credentials` | `gcloud container clusters get-credentials` |

## What stays the same (the portable layer)
[[kubectl]], [[Helm]], [[ArgoCD]], [[Kustomize]], [[Prometheus]], [[cert-manager]], [[Network Policy]]: that's why Kubernetes is the usual multi-cloud abstraction.

## Gotchas
- Version support windows differ; upgrades are *your* job on all three (plan for it like a [[Terraform]] change).
- Cloud load balancers per `Service type: LoadBalancer` cost money; consolidate with [[Gateway API]].

## Related
- [[Workload Identity]]
- [[AWS vs Azure vs GCP]]

## References
[^eks]: AWS, [Amazon EKS pricing](https://aws.amazon.com/eks/pricing/).
[^aks]: Microsoft Learn, [AKS Free, Standard, and Premium pricing tiers](https://learn.microsoft.com/en-us/azure/aks/free-standard-pricing-tiers).
[^gke]: Google Cloud, [GKE pricing](https://cloud.google.com/kubernetes-engine/pricing).
- Google Cloud, [Autopilot overview](https://docs.cloud.google.com/kubernetes-engine/docs/concepts/autopilot-overview)
- Google Cloud comparison table: "GKE Autopilot ≈ AWS Fargate with Amazon EKS ≈ Azure AKS Automatic" ([service comparison](https://docs.cloud.google.com/docs/get-started/aws-azure-gcp-service-comparison))
