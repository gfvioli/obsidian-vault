---
id: "Service Mesh"
aliases:
  - Istio
  - Linkerd
  - Mesh
tags:
  - networking
  - k8s
  - security
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-15
---
# Service Mesh

**Up:** [[Networking MOC]] · [[Kubernetes MOC]]

## What it is
An infrastructure layer handling **service-to-service** (east-west) traffic: [[mTLS]], retries, timeouts, traffic splitting, L7 authz and telemetry, without changing app code.

## Data plane styles
- **Sidecar**: an Envoy/linkerd-proxy injected into every [[Pod]] (Istio classic, Linkerd)
- **Sidecar-less**: per-node proxies / eBPF (Istio Ambient, Cilium)

## When you need it
- Strict [[Zero Trust]] (mTLS everywhere, identity-based policies)
- Rich traffic control (canary across services) and golden-signal metrics for free
- Otherwise, it's significant operational complexity. Don't add it "just because".

## Related
- [[mTLS]]
- [[Kubernetes Networking]]
- [[Gateway API]]
- [[Observability]]

## References
- [Istio docs](https://istio.io/latest/docs/)
- [Linkerd docs](https://linkerd.io/docs/)
- [Gateway API: GAMMA (mesh)](https://gateway-api.sigs.k8s.io/concepts/gamma/)
