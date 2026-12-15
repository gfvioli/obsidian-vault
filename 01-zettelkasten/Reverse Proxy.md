---
id: "Reverse Proxy"
aliases:
  - Proxy
  - NGINX
  - Envoy
  - Traefik
tags:
  - networking
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-15
---
# Reverse Proxy

**Up:** [[Networking MOC]]

## What it is
A server that sits **in front of** backends and forwards client requests to them. (A *forward* proxy sits in front of **clients**.)

## What it gives you
[[TLS]] termination, routing, caching, compression, rate limiting, auth, [[WAF]], hiding the backend topology. An L7 [[Load Balancer]] is a reverse proxy.

## Common ones
NGINX, Envoy (the basis of most meshes & gateways), Traefik (auto-config from Docker/k8s labels), HAProxy, Caddy (automatic HTTPS).

## Gotchas
- The backend sees the proxy's IP. Use `X-Forwarded-For` / `X-Forwarded-Proto` or the PROXY protocol, and only trust them from known proxies.
- Timeouts & body size limits at the proxy cause mysterious 504/413s.

## Related
- [[Ingress]]
- [[Load Balancer]]
- [[WAF]]

## References
- [Cloudflare: What is a reverse proxy?](https://www.cloudflare.com/learning/cdn/glossary/reverse-proxy/)
- [NGINX docs](https://nginx.org/en/docs/)
- [Envoy docs](https://www.envoyproxy.io/docs)
- [Caddy docs](https://caddyserver.com/docs/)
