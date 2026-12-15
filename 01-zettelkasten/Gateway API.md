---
id: "Gateway API"
aliases:
  - "Kubernetes Gateway API"
  - HTTPRoute
tags:
  - k8s
  - networking
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-15
---
# Gateway API

**Up:** [[Kubernetes MOC]] · [[Networking MOC]]

## What it is
The successor to [[Ingress]]: a more expressive, role-oriented, portable set of CRDs for traffic routing.

## Resources & roles
| Resource | Owned by | Purpose |
|---|---|---|
| `GatewayClass` | infra provider | which controller implements it (Envoy Gateway, Cilium, Istio, Traefik, NGINX Gateway Fabric…) |
| `Gateway` | cluster operator | listeners: ports, protocols, [[TLS]] certs |
| `HTTPRoute` / `GRPCRoute` / `TCPRoute` | app teams | routing rules → [[Kubernetes Service]]s |

## Why it's better than Ingress
- Header matching, traffic splitting (canary), redirects, rewrites are **in the spec**, not annotations.
- Cross-namespace routing with explicit `ReferenceGrant`s.
- L4 + L7.

## Example
```yaml
apiVersion: gateway.networking.k8s.io/v1
kind: HTTPRoute
metadata: { name: web }
spec:
  parentRefs: [{ name: public-gw, namespace: infra }]
  hostnames: [app.example.com]
  rules:
    - backendRefs:
        - { name: web-v1, port: 80, weight: 90 }
        - { name: web-v2, port: 80, weight: 10 }
```

## Related
- [[Ingress]]
- [[Service Mesh]] (GAMMA initiative: Gateway API for mesh)
- [[Load Balancer]]

## References
- [Gateway API docs](https://gateway-api.sigs.k8s.io/)
- [Gateway API implementations](https://gateway-api.sigs.k8s.io/docs/implementations/list/)
- [Kubernetes docs: Gateway API](https://kubernetes.io/docs/concepts/services-networking/gateway/)
