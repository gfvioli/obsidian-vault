---
id: "ledge-rs Architecture"
aliases:
  - "ledge-rs crates"
  - ledge-server
  - ledgers
  - "Repo trait"
tags:
  - data
  - rust
  - k8s
type: zettel
status: seedling
area: data
project: ledge-rs
created: 2026-12-22
---
# ledge-rs Architecture

**Up:** [[ledge-rs MOC]] · [[ledge-rs]]

## What it is
How ledge-rs is cut into pieces: **one Rust core library** that implements versioning on object storage, and several **front doors** on top of it (CLI, HTTP server, Python, Rust client, web UI), all speaking the same operations[^readme].

```mermaid
flowchart TD
    cli["ledge CLI"] --> core
    py["Python: ledgers (PyO3)"] --> core
    srv["ledge-server (HTTP, auth, RBAC, audit)"] --> core
    ui["web UI (ledge-rs-ui)"] --> srv
    rc["Rust client (HTTP)"] -->|HTTPS| srv
    py -.->|"Repository.connect(url)"| srv
    cli -.->|"LEDGE_REPO=https://…"| srv
    core["ledge-rs-core: refs, commits, staging, diff, merge"] --> store[("object storage: S3 / Azure / local disk")]
```

## The crates (Rust workspace)
| Crate | What |
|---|---|
| `ledge-rs-core` | the library: [[ledge-rs Storage Layout|storage layout]], [[Prolly Tree|trees]], [[ledge-rs Write and Commit Protocol|staging/commit/merge]], GC, fsck, signing |
| `ledge-rs-cli` | the `ledge` binary (git-like commands: `init branch put commit merge log diff reset revert gc fsck ui`…) |
| `ledge-rs-server` | `ledge-server`: HTTP API, [[OIDC]] + access keys, RBAC, audit log, request limits, Prometheus metrics |
| `ledge-rs-client` | HTTP client implementing the **same `Repo` trait** as the core |
| `ledge-rs-tables` | CSV/TSV/Parquet/JSONL → [[Apache Arrow]], **row-level diffs** |
| `ledge-rs-ui` | server-rendered web UI (no JavaScript), SQL via DataFusion |
| `ledge-rs-py` | Python bindings ([[PyO3]]), import `ledgers`, PyPI `ledge-rs-py`, plus the [[fsspec]] `ledge://` filesystem |

A Rust **workspace** = several crates in one repo sharing one `Cargo.lock` and build directory ([[Rust Toolchain]]).

## Key design ideas
- **The core is a library, not a server.** Embedded use (a batch job writing straight to the bucket) and server use share the exact same protocol, so both can work on the same bucket at once.
- **One interface, two backends**: the `Repo` trait is implemented by the embedded `Repository` and by the HTTP `RemoteRepository`. Python's `Repository.local/.s3/.in_memory/.connect` all return the same class. Code doesn't care where the repo is.
- **Stateless server**: all state is in the bucket, so pods are interchangeable. Scale = more replicas; no database, no StatefulSet, no leader election. Only caches of immutable objects live in memory (one shared byte budget, `LEDGE_CACHE_MIB`).
- **Git vocabulary over REST**: endpoints are named after the git operation they perform (`POST …/branches`, `GET …/refs/{ref}/log`), with an OpenAPI 3.1 description at `/api/v1/openapi.json`. Not Git's wire protocol.
- **Row diffs without a SQL engine**: tables are read into Arrow and compared as a **multiset** (a row appearing twice then once = one removed row), linear in rows, order ignored.

## Running it on Kubernetes
Multi-arch distroless image on GHCR plus a [[Helm]] chart (`deploy/helm/ledge`) with [[Workload Identity]] (IRSA / Azure WI), `ServiceMonitor`, alerts, a [[Grafana]] dashboard, and `gc`/`fsck` CronJobs[^status]. Probes: `/healthz` (alive), `/readyz` (storage reachable, issuer metadata fetched). Metrics on a separate port (`:9090`) for [[Prometheus]].

## Example
```bash
cargo build --release -p ledge-rs-cli -p ledge-rs-server
ledge-server --storage ./lake --auth none          # dev only: everyone is admin
ledge --repo ./lake ui                             # http://127.0.0.1:8080/ui
helm install ledge deploy/helm/ledge               # see docs/deploying.md
```

## Gotchas
- `ledge` built with `--no-default-features` drops the UI and row diffs (no DataFusion, Arrow or axum): a much smaller binary.
- How bytes travel: in v1 uploads stream **through** the server (S3 multipart, constant memory); presigned URLs (client ↔ S3 directly) are planned.
- Roadmap: S3-compatible gateway (so delta-rs/Polars/DuckDB can write to a branch) in v0.3; a lakeFS REST subset from v0.4.

## Related
- [[ledge-rs Security Model]]
- [[ledge-rs Storage Layout]]
- [[Kubernetes]]
- [[Rust Traits]]: the `Repo` trait · [[Cargo Features]]: lean builds · [[object_store]]: the storage layer
- [[Apache DataFusion]] and [[Row-Level Diff]]
- [[LakeFS]]: lakeFS keeps metadata in a KV database; ledge-rs keeps it in the bucket

## References
[^readme]: ledge-rs, [README: Layout](https://github.com/guarapiche-labs/ledge-rs#layout).
[^status]: ledge-rs, [docs/status.md](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/status.md) (Dec 2026).
- ledge-rs, [design 0002: The service](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/design/0002-service.md)
- ledge-rs, [design 0009: Row-level diffs](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/design/0009-row-diffs.md)
- ledge-rs docs, [Rust crates](https://guarapiche-labs.github.io/ledge-rs/latest/rust/)
