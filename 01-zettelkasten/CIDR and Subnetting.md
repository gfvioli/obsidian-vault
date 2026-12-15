---
id: "CIDR and Subnetting"
aliases:
  - CIDR
  - Subnet
  - Subnetting
tags:
  - networking
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-15
---
# CIDR and Subnetting

**Up:** [[Networking MOC]]

## What it is
CIDR notation `10.0.0.0/16` = network address + prefix length (number of fixed bits). Hosts = 2^(32 − prefix).

| CIDR | Addresses | Typical use |
|---|---|---|
| /32 | 1 | single host (firewall rules) |
| /24 | 256 | a subnet |
| /16 | 65,536 | a VPC |
| /8 | 16.7M | |

## Private ranges (RFC 1918)
`10.0.0.0/8`, `172.16.0.0/12`, `192.168.0.0/16`. Plus `100.64.0.0/10` (CGNAT, used by Tailscale).

## Why it matters
- Designing VPCs: public vs private subnets per AZ.
- Kubernetes needs non-overlapping **node**, **pod** and **service** CIDRs, see [[Kubernetes Networking]].
- VPC peering / VPN fails with overlapping ranges.
- Clouds reserve some addresses per subnet (AWS: 5).

```bash
ipcalc 10.0.4.0/22
```

## Related
- [[NAT]]
- [[OSI Model]]

## References
- [RFC 4632: CIDR](https://www.rfc-editor.org/info/rfc4632/)
- [RFC 1918: Private address space](https://www.rfc-editor.org/rfc/rfc1918)
- [RFC 6598: Shared address space (100.64/10)](https://www.rfc-editor.org/info/rfc6598/)
