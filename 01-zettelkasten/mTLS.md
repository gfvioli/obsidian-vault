---
id: mTLS
aliases:
  - "Mutual TLS"
tags:
  - networking
  - security
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-15
---
# mTLS

**Up:** [[Security MOC]] · [[Networking MOC]]

## What it is
Mutual [[TLS]]: **both** sides present certificates. The server authenticates the client cryptographically, not just by IP.

## Why it matters
- The backbone of [[Zero Trust]] service-to-service communication.
- Workload identity (e.g. SPIFFE IDs: `spiffe://cluster.local/ns/prod/sa/api`).

## How you usually get it
- A [[Service Mesh]] (Istio, Linkerd, Cilium) issues & rotates certs per workload automatically.
- Or manually: [[cert-manager]] + app config (painful at scale).

## Related
- [[TLS]]
- [[Service Mesh]]
- [[Zero Trust]]

## References
- [Cloudflare: What is mTLS?](https://www.cloudflare.com/learning/access-management/what-is-mutual-tls/)
- [SPIFFE](https://spiffe.io/)
