---
id: "OSI Model"
aliases:
  - "OSI layers"
  - L4
  - L7
tags:
  - networking
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-15
---
# OSI Model

**Up:** [[Networking MOC]]

## The layers (and what DevOps people actually mean)
| # | Layer | Examples | You hear it as… |
|---|---|---|---|
| 7 | Application | [[HTTP]], gRPC, [[DNS]] | "L7 load balancer", [[WAF]] |
| 6 | Presentation | encoding, [[TLS]]* | |
| 5 | Session | | |
| 4 | Transport | [[TCP vs UDP]] | "L4 load balancer", [[Network Policy]] ports |
| 3 | Network | IP, ICMP, routing | [[CIDR and Subnetting]], [[NAT]] |
| 2 | Data link | Ethernet, MAC, ARP, VLAN | |
| 1 | Physical | cables, radio | |

\*TLS doesn't map cleanly. It sits between L4 and L7.

Mnemonic (1→7): **P**lease **D**o **N**ot **T**hrow **S**ausage **P**izza **A**way.

## Why it matters
It's the shared vocabulary for "where does this tool operate?": a [[Load Balancer]] at L4 sees IPs/ports; at L7 it sees URLs/headers/cookies.

## Related
- [[TCP vs UDP]]
- [[Load Balancer]]

## References
- [Cloudflare: What is the OSI model?](https://www.cloudflare.com/learning/ddos/glossary/open-systems-interconnection-model-osi/)
- [Wikipedia: OSI model](https://en.wikipedia.org/wiki/OSI_model)
