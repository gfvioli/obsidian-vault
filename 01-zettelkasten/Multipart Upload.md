---
id: "Multipart Upload"
aliases:
  - "S3 multipart"
  - "Block blobs"
  - "Streaming upload"
tags:
  - cloud
  - storage
type: zettel
status: seedling
area: cloud
project: ledge-rs
created: 2026-12-22
---
# Multipart Upload

**Up:** [[Cloud Providers MOC]] · [[ledge-rs MOC]]

## What it is
Uploading one large object **as many parts**, then asking the store to stitch them together. The object only appears when the upload is **completed**; until then nothing is visible. Lets you upload in parallel, retry a single failed part, and stream data of unknown size with constant memory.

```
CreateMultipartUpload → UploadPart ×N (any order, parallel) → CompleteMultipartUpload
                                                           ↘ AbortMultipartUpload (cleanup)
```

## S3 limits (current)
| Item | Limit |
|---|---|
| single PUT | up to 5 GiB |
| parts per upload | 10,000 |
| part size | 5 MiB to 5 GiB (last part can be smaller) |
| max object size | **48.8 TiB**[^limits] |
Azure's equivalent is block blobs (stage blocks, then commit a block list); GCS has XML-API multipart and resumable uploads.

## In ledge-rs
- Server uploads (`PUT …/objects/<path>`) **stream** into S3 multipart: no size limit, constant memory per request[^ledge].
- If the request stream fails midway, the core **aborts** the multipart upload, and the entry is only staged after a complete upload: no half-written files, nothing visible.
- `object_store` (the Rust crate ledge uses) provides the same streaming multipart API across S3, Azure and GCS.
- [[Conditional Writes]] work on `CompleteMultipartUpload` too.

## Gotchas
- **Abandoned uploads cost money**: parts of never-completed uploads are stored and billed until aborted. Add a lifecycle rule like "abort incomplete multipart uploads after 7 days".
- A multipart object's **ETag isn't an MD5 of the content** (it's derived from the parts), so never treat it as a checksum.
- Some older docs (including ledge-rs design 0002 at the time of writing) quote 5 TiB as the max object size; AWS's current quick-facts page says 48.8 TiB.

## Related
- [[Object Storage]]
- [[Presigned URL]]: presigned multipart = one URL per part
- [[Cryptographic Hash Function]]: why ledge computes its own BLAKE3 checksum

## References
[^limits]: AWS, [Amazon S3 multipart upload limits](https://docs.aws.amazon.com/AmazonS3/latest/userguide/qfacts.html).
[^ledge]: ledge-rs, [design 0002: Large objects](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/design/0002-service.md#large-objects-how-bytes-travel) and [design 0014: body limits](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/design/0014-request-limits.md).
- AWS, [Uploading and copying objects using multipart upload](https://docs.aws.amazon.com/AmazonS3/latest/userguide/mpuoverview.html)
- AWS, [Lifecycle: aborting incomplete multipart uploads](https://docs.aws.amazon.com/AmazonS3/latest/userguide/mpu-abort-incomplete-mpu-lifecycle-config.html)
