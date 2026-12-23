---
id: "Distroless Images"
aliases:
  - distroless
  - "Multi-stage builds"
  - cargo-chef
  - "Non-root containers"
tags:
  - containers
  - security
type: zettel
status: seedling
area: devops
project: ledge-rs
created: 2026-12-22
---
# Distroless Images

**Up:** [[Kubernetes MOC]] · [[ledge-rs MOC]]

## What it is
[[Container Image|Container images]] that contain **only your application and its runtime dependencies**: no package manager, no shell, none of the programs of a normal Linux distribution[^distroless]. Google maintains the common ones (`gcr.io/distroless/static`, `base`, `cc`, `java…`, `python…`), each in `latest`, `nonroot`, `debug` variants.

## Why
| Benefit | Because |
|---|---|
| smaller attack surface | no shell or tools for an attacker to use after a compromise |
| fewer CVEs to triage | fewer packages in the image (and in its [[Software Supply Chain Security|SBOM]]) |
| smaller images | MBs instead of hundreds of MBs |
| non-root by default (`:nonroot`) | the user is UID **65532** |
Pick by what the binary needs: `static` for fully static binaries (Go, Rust with musl), `cc` when it links glibc and libgcc (most Rust binaries).

## How you build one: multi-stage
Compile in a full image, copy only the binary into distroless:
```dockerfile
FROM rust:1-bookworm AS build
COPY . .
RUN cargo build --release -p ledge-rs-server

FROM gcr.io/distroless/cc-debian12:nonroot
COPY --from=build /src/target/release/ledge-server /usr/local/bin/
USER 65532:65532            # numeric, so Kubernetes can verify runAsNonRoot
ENTRYPOINT ["/usr/local/bin/ledge-server"]
```

## ledge-rs's Dockerfile, the extra tricks[^ledge]
- **cargo-chef**: compiles all *dependencies* in their own layer from a "recipe" (`cargo chef prepare` / `cook`), so Docker's layer cache keeps them until `Cargo.lock` changes; only ledge's own crates rebuild per run[^chef].
- **Cross-compiling instead of emulation**: builds amd64 and arm64 on the build machine's native arch (`--platform=$BUILDPLATFORM`, `rustup target add`, an aarch64 linker), much faster than QEMU.
- **Pinned downloads**: the cargo-chef binary is checked against a SHA-256 before use.
- Build **profiles**: `release` (LTO) for tagged releases, a faster `ci` profile for test images ([[Cargo Features]] note covers profiles).
- OCI labels (`org.opencontainers.image.source`, `licenses`) so registries link back to the repo.

## Gotchas
- **No shell means no `kubectl exec -- sh`**. Debug with the `:debug` variant (has busybox) or an ephemeral container (`kubectl debug`).
- Health checks can't shell out to `curl`; use HTTP probes ([[Kubernetes]] `httpGet`).
- Debian base versions move (debian12 → debian13); pin and update deliberately.

## Related
- [[Container Image]]
- [[Docker]]
- [[Pod]]: `securityContext.runAsNonRoot`
- [[Software Supply Chain Security]]

## References
[^distroless]: GitHub, [GoogleContainerTools/distroless](https://github.com/GoogleContainerTools/distroless).
[^ledge]: ledge-rs, [Dockerfile](https://github.com/guarapiche-labs/ledge-rs/blob/main/Dockerfile).
[^chef]: GitHub, [LukeMathWalker/cargo-chef](https://github.com/LukeMathWalker/cargo-chef).
- Docker docs, [Multi-stage builds](https://docs.docker.com/build/building/multi-stage/)
- Kubernetes docs, [Debugging with an ephemeral container](https://kubernetes.io/docs/tasks/debug/debug-application/debug-running-pod/#ephemeral-container)
