---
id: "Container Image"
aliases:
  - "Docker image"
  - "OCI image"
tags:
  - containers
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-15
---
# Container Image

**Up:** [[Kubernetes MOC]]

## What it is
An immutable, layered filesystem bundle + metadata (entrypoint, env, ports), following the **OCI image spec**. Identified by `registry/repo:tag` or, immutably, by `@sha256:<digest>`.

## Key points
- Each Dockerfile instruction that changes the filesystem creates a **layer**, and layers are cached.
- Order Dockerfile instructions from least → most frequently changing (deps before source).
- **Multi-stage builds** keep build tools out of the final image.
- Prefer small bases: `distroless`, `alpine`, `chainguard`, `scratch`.

## Example
```dockerfile
FROM golang:1.23 AS build
WORKDIR /src
COPY go.mod go.sum ./
RUN go mod download
COPY . .
RUN CGO_ENABLED=0 go build -o /app

FROM gcr.io/distroless/static
COPY --from=build /app /app
USER nonroot
ENTRYPOINT ["/app"]
```

## Gotchas
- `:latest` is just a tag, not "the newest". Pin tags or digests in prod.
- Secrets copied into a layer stay in history even if deleted later.

## Related
- [[Image Scanning and Signing]]
- [[Distroless Images]]: minimal runtime images, built multi-stage
- [[Container]]
- [[Docker]]
- [[CI-CD]]: build once, promote the same digest

## References
- [OCI Image Format Specification](https://github.com/opencontainers/image-spec)
- [Docker docs: Multi-stage builds](https://docs.docker.com/build/building/multi-stage/)
- [Docker docs: Build cache](https://docs.docker.com/build/cache/)
- [Distroless images](https://github.com/GoogleContainerTools/distroless)
