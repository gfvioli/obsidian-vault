---
id: NAT
aliases:
  - "Network Address Translation"
  - SNAT
  - DNAT
  - "NAT Gateway"
tags:
  - networking
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-15
---
# NAT

**Up:** [[Networking MOC]]

## What it is
Rewriting IP addresses/ports of packets as they pass a router.
- **SNAT / masquerade**: private hosts reach the internet via a shared public IP (cloud **NAT Gateway** for private subnets).
- **DNAT / port forwarding**: public IP:port → internal host (what a `LoadBalancer`/NodePort ends up doing).

## Why it matters
- Private subnets need a NAT gateway for outbound traffic (pulling images, calling APIs). This is a classic cloud cost item.
- Allow-listing by source IP: everything from the cluster appears as the NAT gateway's IP.
- kube-proxy uses iptables DNAT to implement [[Kubernetes Service]]s.

## Related
- [[Cloud Egress Costs]]: NAT gateway processing fees
- [[CIDR and Subnetting]]
- [[Kubernetes Networking]]

## References
- [RFC 3022: Traditional NAT](https://www.rfc-editor.org/info/rfc3022/)
- [AWS: NAT gateways](https://docs.aws.amazon.com/vpc/latest/userguide/vpc-nat-gateway.html)
