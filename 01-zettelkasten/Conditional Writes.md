---
id: "Conditional Writes"
aliases:
  - "Conditional requests"
  - If-Match
  - If-None-Match
  - ETag
  - Put-if-absent
tags:
  - cloud
  - storage
  - concurrency
type: zettel
status: seedling
area: cloud
project: ledge-rs
created: 2026-12-22
---
# Conditional Writes

**Up:** [[ledge-rs MOC]] · [[Cloud Providers MOC]]

## What it is
HTTP headers that make a write **succeed only if a condition about the current object holds**. They turn [[Object Storage]] into something you can build atomic updates on, with no database. Standard HTTP (RFC 9110 "conditional requests")[^rfc], implemented by S3, Azure Blob and GCS.

An **ETag** is an opaque version tag the store returns for each object version: it changes whenever the object changes.

| Header | Means | On failure |
|---|---|---|
| `If-None-Match: *` | **create only**: write only if the key doesn't exist ("put-if-absent") | `412 Precondition Failed` |
| `If-Match: "<etag>"` | **replace only if unchanged** since I read it: [[Compare-and-Swap]] | `412` (or 404 if the key is gone) |

Per AWS: with concurrent conditional writes to the same key, the first to finish wins and the others get 412; a 409 can occur with a concurrent delete and is retryable[^s3].

## Example
```bash
# create-only
aws s3api put-object --bucket b --key refs/main --body s.json --if-none-match '*'
# compare-and-swap
etag=$(aws s3api head-object --bucket b --key refs/main --query ETag --output text)
aws s3api put-object --bucket b --key refs/main --body s2.json --if-match "$etag"
```
In Rust, the `object_store` crate exposes these as `PutMode::Create` and `PutMode::Update`.

## Support across stores
| Store | Create-only | CAS |
|---|---|---|
| AWS S3 | `If-None-Match: *` | `If-Match` (ETag)[^s3] |
| Azure Blob / ADLS | `If-None-Match: *` | `If-Match` (ETag)[^azure] |
| GCS | precondition `ifGenerationMatch=0` | `ifGenerationMatch=<generation>` |
| Local disk (ledge-rs `LocalStore`) | — | emulated with an exclusive `flock` + atomic rename (single host only) |

## In ledge-rs
This is the decision that removed the database (ADR 0004)[^adr].
- immutable things (commits, tree nodes, `repo.json`, tags) → **create-only**;
- branch refs → **CAS** with `If-Match`; a 412/409 means "someone moved the branch: re-read, re-plan, retry".
lakeFS keeps the same metadata in a key-value database (PostgreSQL, DynamoDB…); ledge-rs keeps it in the bucket next to the data.

## Gotchas
- Not every "S3-compatible" store implements these headers correctly. ledge-rs verified them on RustFS (32 concurrent writers → exactly one winner in every trial) and Azurite.
- Older tools assumed S3 had **no** mutual exclusion; Delta Lake's docs still say multi-cluster S3 writes need extra coordination[^delta]. Check what your engine actually uses.
- ETags are version tags, not content hashes (multipart uploads).

## Related
- [[Compare-and-Swap]]
- [[Consistency Models]]: conditional writes assume one agreed current version
- [[object_store]]: `PutMode::Create` / `PutMode::Update`
- [[Object Storage]]
- [[HTTP]]
- [[Delta Lake]]: its transaction log needs put-if-absent too

## References
[^rfc]: IETF, [RFC 9110 §13: Conditional Requests](https://www.rfc-editor.org/rfc/rfc9110#name-conditional-requests).
[^s3]: AWS, [How to prevent object overwrites with conditional writes](https://docs.aws.amazon.com/AmazonS3/latest/userguide/conditional-writes.html).
[^azure]: Microsoft Learn, [Specifying conditional headers for Blob service operations](https://learn.microsoft.com/en-us/rest/api/storageservices/specifying-conditional-headers-for-blob-service-operations).
[^adr]: ledge-rs, [ADR 0004: Refs and metadata in object storage via conditional writes](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/adr/0004-metadata-in-object-storage.md).
[^delta]: Delta Lake docs, [Storage configuration](https://docs.delta.io/delta-storage/).
- Google Cloud, [Request preconditions](https://docs.cloud.google.com/storage/docs/request-preconditions) (generation-match `0` = create only)
- MDN, [ETag](https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Headers/ETag)
