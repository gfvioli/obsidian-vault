---
id: "Presigned URL"
aliases:
  - "Pre-signed URL"
  - "Signed URL"
  - "SAS token"
tags:
  - cloud
  - storage
  - security
type: zettel
status: seedling
area: cloud
project: ledge-rs
created: 2026-12-22
---
# Presigned URL

**Up:** [[Cloud Providers MOC]] · [[ledge-rs MOC]]

## What it is
A URL that **carries its own temporary permission** to do one thing on one object (GET or PUT `bucket/key`) until it expires. Someone with credentials signs it; anyone holding the URL can use it, without credentials of their own[^s3].

| Cloud | Name |
|---|---|
| AWS S3 | presigned URL (SigV4 signature in the query string) |
| Azure Blob | SAS token (shared access signature) |
| GCS | signed URL |

With the AWS CLI the maximum expiry is 7 days[^s3]; real systems use minutes.

## Why it matters: who carries the bytes
A service in front of storage can either **proxy** bytes or **hand out URLs**:
| | Stream through the server | Presigned URLs | Direct (embedded) client |
|---|---|---|---|
| Data path | client → server → bucket | client → bucket; server only signs and records metadata | client → bucket |
| Server load | every byte | metadata only | none |
| Client needs | the server URL + a token | + network access to the bucket | **bucket credentials** |
| Who authorizes | server, per byte | server, per URL | bucket IAM only |

ledge-rs v1 streams through the server (constant memory, works from a laptop with no bucket access); presigned downloads, then uploads, are planned to offload heavy traffic[^ledge]. lakeFS's public docs describe its native clients working this way too.

## Example
```bash
aws s3 presign s3://my-bucket/lake/out.parquet --expires-in 900   # 15 minutes
curl -o out.parquet "<the printed URL>"
```

## Gotchas
- A presigned URL is a **bearer secret**: anything that logs URLs (proxies, browser history) leaks it until expiry.
- It's signed with the signer's identity, so it can't grant more than the signer has; ledge-rs keeps "only ledge's identity touches storage" because ledge signs only after its own authorization check ([[ledge-rs Security Model]]).
- Uploads > 5 GiB need [[Multipart Upload]] with one presigned URL per part.

## Related
- [[Object Storage]]
- [[Multipart Upload]]
- [[Cloud IAM]]

## References
[^s3]: AWS, [Sharing objects with presigned URLs](https://docs.aws.amazon.com/AmazonS3/latest/userguide/ShareObjectPreSignedURL.html).
[^ledge]: ledge-rs, [design 0002: Large objects: how bytes travel](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/design/0002-service.md#large-objects-how-bytes-travel).
- Microsoft Learn, [Grant limited access with shared access signatures (SAS)](https://learn.microsoft.com/en-us/azure/storage/common/storage-sas-overview)
- Google Cloud, [Signed URLs](https://docs.cloud.google.com/storage/docs/access-control/signed-urls)
