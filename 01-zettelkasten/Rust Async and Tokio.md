---
id: "Rust Async and Tokio"
aliases:
  - async/await
  - Tokio
  - Futures
  - "async Rust"
tags:
  - rust
type: zettel
status: seedling
area: tooling
project: ledge-rs
created: 2026-12-22
---
# Rust Async and Tokio

**Up:** [[ledge-rs MOC]]

## What it is
**`async`/`await`** lets a program have thousands of operations *waiting* (on the network, on S3) at once without a thread per operation. An `async fn` returns a **future**: a paused computation that does nothing until polled. A **runtime** polls futures, parks the ones waiting on I/O and wakes them when data arrives. **Tokio** is the dominant runtime[^tokio].

```rust
// simplified illustration, not the real ledge-rs code
async fn get(&self, r: &str, path: &str) -> Result<Bytes> {
    let commit = self.resolve(r).await?;   // each .await is a point where the task may pause
    let entry  = self.lookup(commit, path).await?;
    self.store.get(&entry.address).await
}
```

## Why ledge-rs is async
Almost everything it does is **waiting on object storage**: a commit is dozens to thousands of GETs and PUTs. Async lets one server pod run many such requests concurrently, and lets the core fire requests in parallel (e.g. 64 staging records in flight during a copy).

## Key ideas
| Idea | Meaning |
|---|---|
| **task** | a future spawned onto the runtime (`tokio::spawn`): like a very cheap thread |
| **executor threads** | a few OS threads that poll many tasks (multi-threaded runtime) |
| **blocking pool** | separate threads for CPU-heavy or blocking work (`spawn_blocking`) |
| **`Send + Sync`** | the future/data may move or be shared across threads; required by multi-threaded runtimes |
| **streams** | async iterators (`futures::Stream`), e.g. object bytes in chunks with constant memory |

## In the ledge-rs code
- The `Repo` trait has `async fn` methods; it uses the `async-trait` crate so it can be used as `Arc<dyn Repo>` ([[Rust Traits]]).
- Bytes flow as `BoxStream<'static, Result<Bytes>>` (`ByteStream`), so uploads and downloads of any size use constant memory.
- Argon2 password checks run on the **blocking pool**, so a slow hash doesn't stall the threads serving other requests ([[Password Hashing]]).
- The audit design avoids `tokio::task_local!` for request context: any `tokio::spawn` inside a handler would silently drop it. Context is passed explicitly instead[^audit].
- Python bindings keep one Tokio runtime inside the extension and `block_on` it for each call, releasing the GIL meanwhile (`py.detach`); async Python is on the roadmap.

## Gotchas
- **Never block inside async** (no `std::thread::sleep`, no heavy CPU loops): it freezes a whole executor thread. Use `tokio::time::sleep` / `spawn_blocking`.
- Futures are lazy: forgetting `.await` means the work never happens (the compiler warns).
- Cancellation = dropping the future; code after an `.await` may never run, so keep invariants safe at every await point.

## Related
- [[Rust Traits]]
- [[Rust Toolchain]]
- [[Polars]]: also uses Tokio for cloud I/O

## References
[^tokio]: Tokio, [Tutorial](https://tokio.rs/tokio/tutorial).
[^audit]: ledge-rs, [design 0012: Linking core events to requests](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/design/0012-audit-log.md).
- The Rust Async Book, [Asynchronous Programming in Rust](https://rust-lang.github.io/async-book/)
- Tokio docs, [`spawn_blocking`](https://docs.rs/tokio/latest/tokio/task/fn.spawn_blocking.html)
