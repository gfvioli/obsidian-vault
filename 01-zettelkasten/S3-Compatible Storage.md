---
id: "S3-Compatible Storage"
aliases:
  - RustFS
  - MinIO
  - Azurite
  - SeaweedFS
  - "Local S3"
  - "Storage emulators"
tags:
  - cloud
  - storage
  - testing
type: zettel
status: seedling
area: cloud
project: ledge-rs
created: 2026-12-22
---
# S3-Compatible Storage

**Up:** [[Cloud Providers MOC]] · [[ledge-rs MOC]]

## What it is
Servers that speak the **S3 API** without being AWS, so S3 clients work against them by changing the endpoint. Used for on-prem lakes, and for **local development and CI** (no cloud account, no cost, no network). Emulators do the same for other clouds.

| Server | Emulates | License | Notes |
|---|---|---|---|
| **RustFS** | S3 | Apache-2.0[^rustfs] | Rust; ledge-rs's test and demo store |
| MinIO | S3 | AGPL-3.0 | was the default choice; community repo now **archived**[^minio] |
| SeaweedFS | S3 (+ filer) | Apache-2.0 | ledge-rs's fallback if RustFS falls short |
| Ceph RGW | S3 | mixed (mostly LGPL) | production-grade, heavy |
| **Azurite** | Azure Blob/Queue/Table | MIT[^azurite] | official emulator |
| LocalStack | many AWS services | check current terms | broad AWS emulation |

## Why ledge-rs switched from MinIO to RustFS (ADR 0005)
As of 2026-12-17, the `minio/minio` repository was archived, its README said the community edition is "distributed as source code only", and the binary download returned `410 Gone`. RustFS (permissive, actively released) passed the [[Conditional Writes]] checks ledge depends on, which keeps the demo stack permissive end to end[^adr].

## "Compatible" is a spectrum: verify what you rely on
ledge-rs verified each store at the HTTP level before trusting it[^az].
| Check | RustFS | Azurite |
|---|---|---|
| create-only on existing key | 412 | **409** `BlobAlreadyExists` |
| CAS with stale ETag | 412 | 412 |
| CAS on missing key | 404 | **412** |
| 32 concurrent CAS writers | 1 winner, every trial | 1 winner, every trial |
Different status codes, same guarantees; [[object_store]] maps them, and ledge's code treats both as "conflict". Still open: a real Azure account (Azurite doesn't emulate the ADLS hierarchical namespace).

## Example
```bash
npx azurite@3.38.0 azurite-blob --skipApiVersionCheck     # Azure Blob emulator, as in ledge's verification
# then point clients at it: az://…  (or s3://… with AWS_ENDPOINT_URL=http://localhost:9000 for RustFS)
```

## Gotchas
- Edge cases differ (status codes, multipart rules, listing order, consistency). Run a conformance check against the real cloud before relying on a feature in production; ledge-rs plans one for its S3 gateway.
- Licenses matter for what you redistribute: an AGPL server in a demo stack is a different story from Apache-2.0 ([[Open Source Licensing]]).

## Related
- [[Object Storage]]
- [[Consistency Models]]
- [[Docker]]: how these usually run locally

## References
[^rustfs]: GitHub, [rustfs/rustfs](https://github.com/rustfs/rustfs).
[^minio]: GitHub, [minio/minio](https://github.com/minio/minio) (archived).
[^azurite]: GitHub, [Azure/Azurite](https://github.com/Azure/Azurite).
[^adr]: ledge-rs, [ADR 0005: RustFS instead of MinIO](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/adr/0005-test-object-store.md).
[^az]: ledge-rs, [verification: Azure conditional writes](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/verification/2026-12-18-azure-conditional-writes.md) and [conditional writes on RustFS](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/verification/2026-12-17-conditional-writes.md).
- Microsoft Learn, [Use the Azurite emulator for local Azure Storage development](https://learn.microsoft.com/en-us/azure/storage/common/storage-use-azurite)
