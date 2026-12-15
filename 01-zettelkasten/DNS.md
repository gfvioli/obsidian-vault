---
id: DNS
aliases:
  - "Domain Name System"
  - dig
tags:
  - networking
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-15
---
# DNS

**Up:** [[Networking MOC]]

## What it is
The distributed system that resolves names → records. *"It's always DNS."*

## Resolution flow
client → stub resolver (`/etc/resolv.conf`) → recursive resolver (1.1.1.1, ISP, CoreDNS) → root → TLD (`.com`) → authoritative NS → answer (cached for the **TTL**).

## Record types
| Type | Purpose |
|---|---|
| A / AAAA | name → IPv4 / IPv6 |
| CNAME | alias to another name (not allowed at the zone apex) |
| MX | mail servers |
| TXT | verification, SPF, DKIM, ACME DNS-01 challenges |
| NS | delegates a zone |
| SRV | service + port |
| CAA | which CAs may issue certs for the domain |

## Commands
```bash
dig example.com +short
dig example.com A @1.1.1.1
dig +trace example.com
dig -x 1.2.3.4            # reverse lookup
```

## In Kubernetes
CoreDNS resolves `svc.ns.svc.cluster.local`, see [[Kubernetes Service]]. ExternalDNS creates records from [[Ingress]]/[[Gateway API]] objects.

## Gotchas
- Lower the TTL **before** a migration, not during.
- Negative answers (NXDOMAIN) are cached too.

## Related
- [[cert-manager]] (DNS-01 challenge)
- [[HTTP]]

## References
- [Cloudflare: What is DNS?](https://www.cloudflare.com/learning/dns/what-is-dns/)
- [Julia Evans: How DNS works (zine)](https://wizardzines.com/zines/dns/)
- [Kubernetes docs: DNS for Services and Pods](https://kubernetes.io/docs/concepts/services-networking/dns-pod-service/)
- [ExternalDNS](https://kubernetes-sigs.github.io/external-dns/)
