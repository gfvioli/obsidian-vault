---
id: "Cargo Features"
aliases:
  - "Rust features"
  - "Feature flags (Rust)"
  - "Optional dependencies"
  - "Cargo workspace"
tags:
  - rust
  - tools
type: zettel
status: seedling
area: tooling
project: ledge-rs
created: 2026-12-22
---
# Cargo Features

**Up:** [[ledge-rs MOC]]

## What it is
**Compile-time switches** in a Rust crate. A feature can turn on code (`#[cfg(feature = "s3")]`) and pull in **optional dependencies**, so users only compile and ship what they need[^book]. Declared in `Cargo.toml` under `[features]`; `default` lists what's on unless you say `--no-default-features`.

```toml
[features]
default = ["ui", "sql", "tables"]
ui = ["dep:ledge-rs-ui", "dep:axum"]     # `dep:` = enable an optional dependency
sql = ["ui", "ledge-rs-ui/sql"]          # a feature can enable features of other crates
tables = ["dep:ledge-rs-tables"]
```

## Key points
- Features are **additive**: enabling one must never break another, because Cargo unifies features across the whole dependency graph (if any crate enables `tokio/full`, everyone gets it).
- `cargo build --no-default-features --features s3` picks exactly what you want.
- Common uses: optional backends (S3 vs Azure), heavy optional subsystems (a SQL engine), and FFI flags (`pyo3/extension-module`).

## In ledge-rs
| Crate | Features | Effect |
|---|---|---|
| `ledge-rs-core` | `s3`, `azure` (off by default) | which [[Object Storage]] backends `object_store` compiles |
| `ledge-rs-cli` | `ui`, `sql`, `tables` (default on) | `--no-default-features` builds a lean `ledge` without the web UI and row diffs: no DataFusion, Arrow or axum |
| `ledge-rs-ui` | `sql` | SQL via [[Apache DataFusion]] |
| `ledge-rs-py` | `tables` (default on) | `diff_rows` with Arrow/Parquet (+~5 MB in the wheel) |

## Cargo workspaces (the other half)
A **workspace** is several crates in one repo with one `Cargo.lock` and one `target/` dir; `members = ["crates/*"]`. Shared versions and lint settings go in `[workspace.package]`, `[workspace.dependencies]` and `[workspace.lints]`, and member crates inherit them (`version.workspace = true`). ledge-rs also defines custom **profiles** (`ci`, `e2e`) that trade optimization for build speed[^ledge].

## Example
```bash
cargo build -p ledge-rs-cli --no-default-features     # lean CLI
cargo test  -p ledge-rs-core --features s3            # include S3 tests
cargo tree -e features -p ledge-rs-cli | head         # who enables what
```

## Gotchas
- Test with feature combinations CI actually builds; untested combos rot (`cargo hack --feature-powerset` helps).
- Mutually exclusive features ("pick one TLS backend") violate additivity and cause pain downstream.

## Related
- [[Rust Toolchain]]
- [[ledge-rs Architecture]]
- [[PyO3]]: the wheel's features

## References
[^book]: The Cargo Book, [Features](https://doc.rust-lang.org/cargo/reference/features.html).
[^ledge]: ledge-rs, [Cargo.toml](https://github.com/guarapiche-labs/ledge-rs/blob/main/Cargo.toml).
- The Cargo Book, [Workspaces](https://doc.rust-lang.org/cargo/reference/workspaces.html)
- The Cargo Book, [Profiles](https://doc.rust-lang.org/cargo/reference/profiles.html)
