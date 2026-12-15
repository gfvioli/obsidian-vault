---
id: Ingress
aliases:
  - "Ingress controller"
tags:
  - k8s
  - networking
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-15
---
# Ingress

**Up:** [[Kubernetes MOC]] · [[Networking MOC]]

## What it is
An API object describing **L7 HTTP(S) routing** (host/path → [[Kubernetes Service]]). It does nothing by itself: an **Ingress controller** (ingress-nginx, Traefik, HAProxy…) watches Ingresses and configures a [[Reverse Proxy]].

## Example
```yaml
apiVersion: networking.k8s.io/v1
kind: Ingress
metadata:
  name: web
  annotations:
    cert-manager.io/cluster-issuer: letsencrypt
spec:
  ingressClassName: nginx
  tls:
    - hosts: [app.example.com]
      secretName: app-tls
  rules:
    - host: app.example.com
      http:
        paths:
          - path: /
            pathType: Prefix
            backend:
              service: { name: web, port: { number: 80 } }
```

## Key points
- [[TLS]] termination usually happens here; certificates come from [[cert-manager]].
- Features beyond basics live in controller-specific **annotations** (not portable), which is the main reason the [[Gateway API]] exists.
- A [[WAF]] can be plugged in at this layer (e.g. ModSecurity/Coraza with the controller).

## Gotchas
- The community `ingress-nginx` project is being retired[^ingress-nginx]; new setups should look at [[Gateway API]] implementations.

## Related
- [[Gateway API]]
- [[Load Balancer]]
- [[cert-manager]]

## References
[^ingress-nginx]: Kubernetes blog, [Ingress NGINX retirement](https://kubernetes.io/blog/2025/11/11/ingress-nginx-retirement/).
- [Kubernetes docs: Ingress](https://kubernetes.io/docs/concepts/services-networking/ingress/)
- [Kubernetes docs: Ingress controllers](https://kubernetes.io/docs/concepts/services-networking/ingress-controllers/)
