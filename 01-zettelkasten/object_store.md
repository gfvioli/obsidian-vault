---
id: object_store
aliases:
  - "object_store crate"
  - "ObjectStore trait"
  - PutMode
tags:
  - rust
  - storage
  - data
type: zettel
status: seedling
area: data
project: ledge-rs
created: 2026-12-22
---
# object_store

**Up:** [[ledge-rs MOC]] · [[Data Engineering MOC]]

## What it is
The Rust crate that gives **one async API over S3, Azure Blob/ADLS, GCS, HTTP, local files and memory**, via the `ObjectStore` trait: the same code runs against any cloud or a test double by changing configuration[^docs]. Originally developed by InfluxData, donated to Apache Arrow; it now lives in `apache/arrow-rs-object-store`. Much of the Rust data ecosystem sits on it ([[Apache DataFusion]], delta-rs, and [[Polars]] for cloud I/O).

## What it provides
| Capability | API |
|---|---|
| get / ranged get / head | `get`, `get_range`, `head` |
| put (whole object) | `put`, `put_opts` |
| **conditional put** | `PutMode::Create` (if absent), `PutMode::Update(version)` (if unchanged), `PutMode::Overwrite` |
| streaming / multipart upload | `put_multipart` ([[Multipart Upload]]) |
| list (with delimiter) | `list`, `list_with_delimiter` |
| presigned URLs | `Signer` trait ([[Presigned URL]]) |

The docs call out exactly ledge-rs's use case: conditional puts "can be used to build Optimistic Concurrency Control based transactions", which "facilitates building metadata catalogs, such as Apache Iceberg or Delta Lake, directly on top of object storage, without relying on a separate DBMS"[^docs].

## In ledge-rs
- Every storage call in the core goes through `object_store`; backends are [[Cargo Features|cargo features]] (`s3`, `azure`).
- Create-only writes (commits, nodes) = `PutMode::Create`; branch-ref CAS = `PutMode::Update` with the ETag ([[Conditional Writes]]).
- Tests run on the in-memory store (`InMemory`), so protocol tests need no cloud.
- `LocalFileSystem` has no CAS, so ledge-rs wraps it as `LocalStore`: exclusive `flock` + compare ETag + atomic rename (single host only).
- Which backends support which `PutMode` was taken from this crate's source (Apache-2.0/MIT; outside the [[Clean-Room Design|clean-room]] wall, which only concerns lakeFS).

## Gotchas
- Not every backend implements every mode; `Update` support depends on the store (and on S3-compatible servers actually honoring `If-Match`).
- It doesn't list object *versions*, which is why ledge-rs's `fsck` can't yet detect history rewrites from bucket versioning alone.

## Related
- [[Object Storage]]
- [[Rust Traits]]: `ObjectStore` is a trait used as `Arc<dyn ObjectStore>`
- [[Rust Async and Tokio]]

## References
[^docs]: object_store, [crate documentation](https://docs.rs/object_store/latest/object_store/).
- GitHub, [apache/arrow-rs-object-store](https://github.com/apache/arrow-rs-object-store)
- object_store, [`PutMode`](https://docs.rs/object_store/latest/object_store/enum.PutMode.html)
