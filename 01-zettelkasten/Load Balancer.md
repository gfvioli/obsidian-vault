---
id: "Load Balancer"
aliases:
  - LB
  - "L4 load balancer"
  - "L7 load balancer"
tags:
  - networking
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-15
---
# Load Balancer

**Up:** [[Networking MOC]]

## What it is
Distributes traffic across healthy backends.

## L4 vs L7
| | L4 (transport) | L7 (application) |
|---|---|---|
| Sees | IP, port, TCP/UDP | [[HTTP]] host, path, headers, cookies |
| Can do | fast forwarding, passthrough [[TLS]] | TLS termination, path routing, retries, [[WAF]], auth |
| Examples | AWS NLB, MetalLB, kube-proxy | AWS ALB, NGINX, Envoy, Traefik, HAProxy |

## Algorithms
round robin, least connections, (consistent) hashing / sticky sessions, weighted (canary)

## Health checks
Active (LB probes backends) vs passive (detects failing responses). In k8s, readiness probes feed Service endpoints.

## In Kubernetes
`Service type: LoadBalancer` → cloud provisions an L4 LB (on bare metal: MetalLB/Cilium LB IPAM) → usually points at an [[Ingress]]/[[Gateway API]] controller doing L7.

## Related
- [[BGP]]: MetalLB on bare metal
- [[Reverse Proxy]]
- [[OSI Model]]
- [[Kubernetes Service]]

## References
- [Cloudflare: What is load balancing?](https://www.cloudflare.com/learning/performance/what-is-load-balancing/)
- [MetalLB](https://metallb.io/)
- [Envoy docs: Load balancing](https://www.envoyproxy.io/docs/envoy/latest/intro/arch_overview/upstream/load_balancing/load_balancing)
