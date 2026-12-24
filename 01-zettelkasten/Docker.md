---
id: Docker
aliases:
  - docker
tags:
  - containers
  - tools
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-15
---
# Docker

**Up:** [[Kubernetes MOC]]

## What it is
A toolset to build, ship and run [[Container]]s: CLI + daemon (`dockerd`) + BuildKit + Compose.

## Key commands
```bash
docker build -t myapp:1.0 .
docker run --rm -it -p 8080:80 myapp:1.0
docker ps -a; docker logs -f <c>; docker exec -it <c> sh
docker image ls; docker system prune -af
docker compose up -d
```

## Key points
- Kubernetes doesn't use Docker as runtime anymore (dockershim removed in 1.24)[^dockershim]; it uses containerd/CRI-O. Images built with Docker still work since they're OCI.
- `docker compose` is great for local multi-container dev.

## Related
- [[lazydocker]]
- [[Distroless Images]]
- [[Container Image]]
- [[Podman]]: daemonless alternative
- [[Kubernetes]]

## References
[^dockershim]: Kubernetes blog, [Dockershim removal FAQ](https://kubernetes.io/blog/2022/02/17/dockershim-faq/).
- [Docker documentation](https://docs.docker.com/)
- [Docker Compose docs](https://docs.docker.com/compose/)
