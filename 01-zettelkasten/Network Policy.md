---
id: "Network Policy"
aliases:
  - NetworkPolicy
tags:
  - k8s
  - networking
  - security
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-15
---
# Network Policy

**Up:** [[Kubernetes MOC]] · [[Security MOC]]

## What it is
L3/L4 firewall rules for [[Pod]]s, selected by labels. By default **all traffic is allowed**. Once a pod is selected by a policy for a direction (ingress/egress), only explicitly allowed traffic passes.

## Default-deny + allow pattern
```yaml
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: { name: default-deny, namespace: prod }
spec:
  podSelector: {}
  policyTypes: [Ingress, Egress]
---
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: { name: api-from-web, namespace: prod }
spec:
  podSelector: { matchLabels: { app: api } }
  ingress:
    - from: [{ podSelector: { matchLabels: { app: web } } }]
      ports: [{ port: 8080 }]
```

## Gotchas
- Default-deny egress also blocks **DNS**, so allow UDP/TCP 53 to kube-dns.
- Requires a CNI that enforces it (Cilium, Calico), see [[Kubernetes Networking]].
- L7 rules (HTTP paths) need Cilium policies or a [[Service Mesh]].

## Related
- [[Zero Trust]]
- [[Namespace]]

## References
- [Kubernetes docs: Network Policies](https://kubernetes.io/docs/concepts/services-networking/network-policies/)
- [Network Policy recipes (ahmetb)](https://github.com/ahmetb/kubernetes-network-policy-recipes)
