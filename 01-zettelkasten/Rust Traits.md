---
id: "Rust Traits"
aliases:
  - Traits
  - "Trait objects"
  - "dyn Trait"
  - "Interfaces (Rust)"
tags:
  - rust
type: zettel
status: seedling
area: tooling
project: ledge-rs
created: 2026-12-22
---
# Rust Traits

**Up:** [[ledge-rs MOC]]

## What it is
A **trait** is Rust's way to describe *behavior* that many types can share: a set of method signatures a type promises to implement. Closest analogies: a Python `Protocol`/ABC, a Go or Java interface[^book].

```rust
#[async_trait]
pub trait Repo: Send + Sync + std::fmt::Debug {
    fn default_branch(&self) -> &str;
    async fn create_branch(&self, name: &str, from: &str) -> Result<CommitId>;
    async fn merge(&self, source: &str, dest: &str, opts: &MergeOptions,
                   author: Option<String>) -> Result<CommitId>;
    // ...
}
impl Repo for Repository { /* talks to the bucket */ }
impl Repo for RemoteRepository { /* talks to ledge-server over HTTP */ }
```

## Two ways to use a trait
| | Generics (`fn f<R: Repo>(r: &R)`) | Trait objects (`Arc<dyn Repo>`) |
|---|---|---|
| Dispatch | static: a copy of `f` per type, inlined | dynamic: a vtable lookup at runtime |
| Choose type | at compile time | at runtime (e.g. from a URL) |
| Cost | bigger binary, fastest calls | tiny call overhead |
ledge-rs uses `Arc<dyn Repo>` because the backend is chosen at runtime: `LEDGE_REPO=./lake` vs `https://…`.

## In ledge-rs: "one interface, two backends"
The `Repo` trait (`ledge_rs_core::api`) is the heart of [[ledge-rs Architecture]]: the embedded `Repository` and the HTTP `RemoteRepository` implement the same methods with the same errors, so the CLI, the row-diff code and integrations are written once and work against either[^api]. Python's `Repository` mirrors the same idea on the Python side.

Other traits you'll meet in the code:
- `object_store::ObjectStore`: the storage abstraction over S3/Azure/GCS/local/in-memory (tests use `InMemory`).
- `serde::Serialize/Deserialize`: JSON for commits and refs (derived with `#[derive]`).
- `thiserror::Error` (derived): the single `Error` enum every fallible function returns.

## Gotchas
- `async fn` in traits used as `dyn` objects needed the `async-trait` macro (it boxes the futures); native async-fn-in-traits exists now but doesn't cover `dyn` use as easily.
- Supertraits like `Send + Sync` are required to share a trait object across Tokio threads ([[Rust Async and Tokio]]).
- Adding a method to a public trait breaks every external implementor; give it a default body or seal the trait.

## Related
- [[Rust Async and Tokio]]
- [[Rust Toolchain]]
- [[ledge-rs Architecture]]

## References
[^book]: The Rust Programming Language, [Traits: Defining Shared Behavior](https://doc.rust-lang.org/book/ch10-02-traits.html).
[^api]: ledge-rs, [`crates/ledge-rs-core/src/api.rs`](https://github.com/guarapiche-labs/ledge-rs/blob/main/crates/ledge-rs-core/src/api.rs).
- The Rust Programming Language, [Using Trait Objects](https://doc.rust-lang.org/book/ch18-02-trait-objects.html)
- async-trait, [docs.rs](https://docs.rs/async-trait/latest/async_trait/)
