---
id: ledge-rs
aliases:
  - ledge
  - ledgers
  - ledge.rs
tags:
  - project
  - data
  - rust
type: project
status: active
area: data
project: ledge-rs
created: 2026-12-22
local_path: ~/code/mine/ledge-rs
repo: https://github.com/guarapiche-labs/ledge-rs
---
# ledge-rs

**Up:** [[ledge-rs MOC]] · [[Data Engineering MOC]]

## What it is
**Git-style version control for data lakes, written in Rust.** Branch, commit, diff and merge over object storage: a pipeline run writes to a branch, and a merge publishes the result to the lake only if the run succeeded[^readme]. A from-scratch, [[Clean-Room Design|clean-room]] reinterpretation of the ideas behind [[LakeFS]], started after lakeFS moved to the Business Source License in 1.87.0. Dual-licensed `MIT OR Apache-2.0`, with a pledge never to relicense.

**Learning it from zero?** Start with [[ledge-rs From the Ground Up]].

## Status (Dec 2026)
- **Public** since 2026-12-22 under the `guarapiche-labs` org; beta, aiming at **v0.1.0** (not tagged yet; release pipeline armed: crates.io, PyPI, GHCR)[^status].
- Storage format `FORMAT = 1` frozen from v0.1.0.
- Docs site: <https://guarapiche-labs.github.io/ledge-rs/>

## Roadmap (from the README)
1. **v0.1**: frozen format, hardened stateless service, tamper-evident audit log, read-only web UI, Rust/Python/CLI clients.
2. **v0.2**: scale (hot-branch merges, compaction, metadata GC), governance (Object Lock, pull requests in the UI), ranged Parquet reads, zero-copy import.
3. **v0.3**: minimal S3 gateway (delta-rs, Polars, DuckDB write to a branch), async Python, [[Dagster]] and rivers integrations.
4. **v0.4+**: a fixed subset of the lakeFS REST API (from public docs), Delta/Iceberg awareness, pre-merge hooks.

## Where to look in the repo
| Want | Read |
|---|---|
| current state, start here | `docs/status.md`, then `AGENTS.md` and `CLEAN_ROOM.md` |
| the core design | `docs/design/0001-core-data-model.md` |
| why things are the way they are | `docs/adr/` ([[Architecture Decision Record|ADRs]]) |
| try it in 15 min | `docs/quickstart.md` (marimo demo + web UI) |
| measured evidence | `docs/verification/` |

## Dev loop
```bash
cd ~/code/mine/ledge-rs
mise install && ./scripts/install-hooks.sh     # once: pinned tools, clean-room + DCO hooks
cargo test --workspace
cargo clippy --workspace --all-targets -- -D warnings
cargo deny check
(cd crates/ledge-rs-py && uv sync && uv run pytest tests)   # Python bindings; re-sync after Rust changes
```
Tools: [[mise]], [[uv]], [[Rust Toolchain]], [[GitHub Actions]] (CI with the clean-room scan, CodeQL, kind e2e).

## Related
- [[ledge-rs Architecture]]
- [[dagster-delta]]: a natural first integration (branch-per-run IO manager)
- [[Data Version Control]]

## References
[^readme]: ledge-rs, [README](https://github.com/guarapiche-labs/ledge-rs#readme).
[^status]: ledge-rs, [docs/status.md](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/status.md) (Dec 2026).
- ledge-rs docs, [home](https://guarapiche-labs.github.io/ledge-rs/)
