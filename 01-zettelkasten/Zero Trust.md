---
id: "Zero Trust"
aliases:
  - Zero-trust
  - ZTNA
tags:
  - security
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-15
---
# Zero Trust

**Up:** [[Security MOC]]

## What it is
"Never trust, always verify." No implicit trust based on network location (inside the VPN ≠ trusted). Every request is authenticated, authorized and encrypted.

## Pillars in practice
- **Strong identity** for users (SSO + MFA) *and* workloads ([[mTLS]], SPIFFE)
- **Least privilege**: [[Kubernetes RBAC]], scoped IAM
- **Micro-segmentation**: [[Network Policy]], [[Service Mesh]] authz policies
- **Continuous verification & logging**: [[Observability]]
- **Assume breach**: limit blast radius

## Tools you'll meet
Tailscale/Headscale, Cloudflare Access/Tunnel, Teleport, Pomerium, Istio/Linkerd.

## Related
- [[mTLS]]
- [[Network Policy]]
- [[WAF]]

## References
- [NIST SP 800-207: Zero Trust Architecture](https://csrc.nist.gov/pubs/sp/800/207/final)
- [Google BeyondCorp](https://cloud.google.com/beyondcorp)
