---
id: "Kubernetes Networking"
aliases:
  - CNI
  - "Pod networking"
tags:
  - k8s
  - networking
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-15
---
# Kubernetes Networking

**Up:** [[Kubernetes MOC]] · [[Networking MOC]]

## The model (rules every cluster follows)
1. Every [[Pod]] gets its own IP.
2. Pods can reach all other pods **without [[NAT]]**.
3. Nodes can reach all pods (and vice versa).

## Who implements what
| Concern | Implemented by |
|---|---|
| Pod IPs & routing | **CNI plugin**: Cilium (eBPF), Calico, Flannel… |
| [[Kubernetes Service]] VIPs | kube-proxy (iptables/IPVS) or Cilium eBPF |
| In-cluster [[DNS]] | CoreDNS |
| North-south L7 | [[Ingress]] / [[Gateway API]] controller |
| Firewalling | [[Network Policy]] (needs a CNI that enforces it) |
| mTLS, retries, L7 east-west | [[Service Mesh]] |

## Traffic flow example
`client → DNS → cloud LB → Gateway/Ingress controller pod → Service (ClusterIP) → kube-proxy rules → Pod IP`

## Gotchas
- Flannel does **not** enforce NetworkPolicies.
- Pod CIDR, Service CIDR and the VPC CIDR must not overlap, see [[CIDR and Subnetting]].
- DNS `ndots:5` causes many extra lookups for external names.

## Related
- [[BGP]]: how Calico routes pod CIDRs
- [[OSI Model]]
- [[Load Balancer]]

## References
- [Kubernetes docs: Cluster networking](https://kubernetes.io/docs/concepts/cluster-administration/networking/)
- [Kubernetes docs: Services, Load Balancing, and Networking](https://kubernetes.io/docs/concepts/services-networking/)
- [Cilium docs](https://docs.cilium.io/en/stable/)
- [CNI specification](https://www.cni.dev/)
