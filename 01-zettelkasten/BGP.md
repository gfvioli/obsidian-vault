---
id: BGP
aliases:
  - "Border Gateway Protocol"
  - "Autonomous system"
  - ASN
  - iBGP
  - eBGP
  - "Route reflector"
tags:
  - networking
  - protocol
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-23
---
# BGP

**Up:** [[Networking MOC]]

## What it is
**Border Gateway Protocol** (BGP-4, RFC 4271)[^rfc] is the routing protocol that glues the internet together. Networks under one administration are **autonomous systems** (AS, each with an ASN: your ISP, a cloud provider, a large company). Routers **peer** over TCP (port 179) and tell each other "I can reach these IP prefixes, via this path of ASes". Each router picks best paths with policy (prefer this neighbor, avoid that path) rather than pure shortest distance.

| Term | Meaning |
|---|---|
| **eBGP** | BGP between different ASes (the internet) |
| **iBGP** | BGP inside one AS |
| **prefix / route** | a CIDR block being advertised ([[CIDR and Subnetting]]) |
| **AS path** | the list of ASes a route passed through (loop prevention, policy) |
| **route reflector** | an iBGP router that redistributes routes, so not every router peers with every other |
| **ECMP** | equal-cost multipath: several next hops for one prefix, traffic spread across them |

## Answering the open question: why Calico and MetalLB use it
BGP is just "a standard way to tell routers where an IP lives". Kubernetes needs exactly that, in two places:
- **[[Kubernetes Networking|Calico]] (pod networking)**: each node advertises the pod CIDR it hosts, so traffic to a pod IP is routed straight to the right node **without an overlay** (no encapsulation). Calico's default is a **full mesh** of iBGP sessions between nodes, which works well up to roughly 100 nodes; beyond that, **route reflectors**, or peering with top-of-rack switches on-prem[^calico]. In clouds that don't run your BGP, Calico uses overlays (IPIP/VXLAN) instead.
- **MetalLB (LoadBalancer Services on bare metal)**: in BGP mode each node peers with your routers and advertises the Service's external IP. With multipath (ECMP) on the routers, traffic is load-balanced across all nodes advertising the IP[^metallb]. This is how you get `type: LoadBalancer` without a cloud ([[Load Balancer]]).
Analogy: BGP is to routers what DNS is to names: a distributed way to publish "where this lives".

## Gotchas
- BGP trusts what peers announce: **route leaks and hijacks** (someone announcing your prefixes) cause real outages; RPKI route origin validation mitigates them.
- A BGP session flap withdraws routes: MetalLB in BGP mode can reset connections when nodes change.
- In managed cloud VPCs you usually can't speak BGP to the fabric (except via VPN/interconnect gateways), which is why cloud CNIs use other mechanisms.

## Related
- [[Kubernetes Networking]]
- [[Load Balancer]]
- [[OSI Model]]: BGP is an application-layer protocol (over TCP) that controls layer-3 routing
- [[Cloud Networking]]: BGP shows up in VPN and interconnect setups

## References
[^rfc]: IETF, [RFC 4271: A Border Gateway Protocol 4 (BGP-4)](https://www.rfc-editor.org/rfc/rfc4271).
[^calico]: Calico docs, [Configure BGP peering](https://docs.tigera.io/calico/latest/networking/configuring/bgp).
[^metallb]: MetalLB docs, [MetalLB in BGP mode](https://metallb.io/concepts/bgp/).
- Cloudflare Learning, [What is BGP?](https://www.cloudflare.com/learning/security/glossary/what-is-bgp/)
