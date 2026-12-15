---
id: "Kubernetes Architecture"
aliases:
  - "Control plane"
  - "k8s architecture"
tags:
  - k8s
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-15
---
# Kubernetes Architecture

**Up:** [[Kubernetes MOC]]

## Control plane
| Component | Job |
|---|---|
| **kube-apiserver** | The front door. Everything (kubectl, controllers, kubelets) talks to it. Validates & stores objects. |
| **etcd** | Distributed key-value store and the single source of truth for cluster state. **Back it up.** |
| **kube-scheduler** | Picks a node for unscheduled pods (resources, affinity, taints). |
| **kube-controller-manager** | Runs built-in controllers (Deployment, ReplicaSet, Node, Job…), see [[Reconciliation Loop]]. |
| **cloud-controller-manager** | Talks to cloud APIs (LoadBalancers, nodes, routes). |

## Worker nodes
| Component | Job |
|---|---|
| **kubelet** | Agent on each node; makes sure the pods assigned to it are running (via CRI). |
| **container runtime** | containerd / CRI-O. |
| **kube-proxy** | Programs iptables/IPVS rules for [[Kubernetes Service]]s (some CNIs like Cilium replace it with eBPF). |
| **CNI plugin** | Pod networking, see [[Kubernetes Networking]]. |

## What happens on `kubectl apply -f deploy.yaml`
1. apiserver authenticates, authorizes ([[Kubernetes RBAC]]), runs admission, then stores in etcd
2. Deployment controller creates a ReplicaSet → ReplicaSet controller creates Pods
3. Scheduler binds pods to nodes
4. kubelet on that node pulls the image and starts containers

## Related
- [[Kubernetes]]
- [[Operators and CRDs]]: custom controllers use the same pattern

## References
- [Kubernetes docs: Cluster Architecture](https://kubernetes.io/docs/concepts/architecture/)
- [Kubernetes docs: Components](https://kubernetes.io/docs/concepts/overview/components/)
- [Kubernetes docs: Controllers](https://kubernetes.io/docs/concepts/architecture/controller/)
