---
id: "Networking MOC"
aliases:
  - "Network MOC"
tags:
  - moc
  - networking
type: moc
status: budding
area: ""
project: ""
created: 2026-12-15
---
# Networking MOC

**Up:** [[DevOps MOC]]

## Fundamentals
- [[OSI Model]]: the layers vocabulary everyone uses
- [[TCP vs UDP]]
- [[CIDR and Subnetting]]
- [[NAT]]
- [[DNS]]

## The web
- [[HTTP]]
- [[TLS]]
- [[mTLS]]

## Traffic management
- [[Load Balancer]] (L4 vs L7)
- [[Reverse Proxy]]
- [[WAF]]

## In the cloud
- [[Cloud Networking]]: VPC vs VNet vs global VPC

## In Kubernetes
- [[Kubernetes Networking]]
- [[Kubernetes Service]] → [[Ingress]] → [[Gateway API]]
- [[Network Policy]]
- [[Service Mesh]]

## Agent additions (2026-12-22)
- APIs over HTTP: [[REST API Design]] (problem+json, cursor pagination, Range requests) · [[OpenAPI]]
- Web apps: [[Server-Side Rendering]] · [[Session Cookies and CSRF]]
- Your open question: [[BGP]] (and why Calico/MetalLB use it)

## Debugging toolbox
`dig`, `curl -v`, `ss -tulpn`, `tcpdump`, `traceroute`/`mtr`, `nc`, `openssl s_client`

## Open questions
- [ ] How does BGP work, and why does Calico/MetalLB use it?

## References
- [Cloudflare Learning Center](https://www.cloudflare.com/learning/)
- [Julia Evans: Networking zines](https://wizardzines.com/)
- [High Performance Browser Networking (free book)](https://hpbn.co/)
