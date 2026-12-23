---
id: "Object Storage"
aliases:
  - S3
  - "Azure Blob Storage"
  - ADLS
  - "ADLS Gen2"
  - GCS
  - "Cloud Storage"
  - Buckets
tags:
  - cloud
  - data
  - storage
type: zettel
status: seedling
area: cloud
project: ""
created: 2026-12-15
---
# Object Storage

**Up:** [[Cloud Providers MOC]] · [[Data Engineering MOC]]

The storage layer under every [[Lakehouse]] ([[Delta Lake]], [[Parquet]]), backups, static sites and [[Terraform State]].

## Names & structure
| | AWS **S3** | Azure **Blob Storage / ADLS** | Google **Cloud Storage (GCS)** |
|---|---|---|---|
| Hierarchy | bucket → object key | **storage account** → **container** → blob | bucket → object |
| Globally unique | bucket name | storage account name | bucket name[^gcs] |
| Folders | prefixes only (flat) | real dirs if **hierarchical namespace** enabled (= ADLS)[^adls] | flat, or optional hierarchical namespace[^gcs] |
| Temporary access | presigned URL | **SAS token**[^az-sto] | signed URL |
| Network lockdown | bucket policy + VPC endpoint | storage firewall + private endpoint[^az-sto] | VPC Service Controls + PSC |
| Replication | CRR / SRR (configure) | **LRS / ZRS / GRS / GZRS** account setting[^az-sto] | regional / **dual-region / multi-region** buckets |
| Cold tiers | S3 IA, Glacier Instant/Flexible/Deep Archive | cool / cold / **archive** (offline, rehydrate)[^az-sto] | Nearline / Coldline / Archive |

## ADLS in one sentence
**Azure Data Lake Storage** (formerly "Gen2") isn't a separate service: it's Blob Storage with the **hierarchical namespace** switched on, giving directories, POSIX-like ACLs and **atomic directory renames**, which Spark/Delta jobs care about[^adls].

## URIs you'll type (Spark, [[Polars]], delta-rs, [[dagster-delta]])
| Cloud | URI |
|---|---|
| AWS | `s3://my-bucket/lake/orders/` |
| Azure (ADLS) | `abfss://container@account.dfs.core.windows.net/lake/orders/` (`az://container/path` in fsspec/object_store) |
| Azure (Blob, legacy) | `wasbs://container@account.blob.core.windows.net/...` |
| GCP | `gs://my-bucket/lake/orders/` |
| [[LakeFS]] in front | `s3://<repo>/<branch>/path` via the LakeFS S3 gateway |

```python
import polars as pl
pl.scan_delta("s3://bucket/orders", storage_options={"AWS_REGION": "eu-west-1"})
pl.scan_parquet("abfss://lake@myaccount.dfs.core.windows.net/orders/*.parquet")
pl.scan_parquet("gs://bucket/orders/*.parquet")
```

## Gotchas
- "Rename a folder" on S3/flat GCS = copy + delete of every object (slow, not atomic).
- Egress and request (API call) costs often exceed storage costs for chatty workloads.
- Enable versioning + lifecycle rules; block public access by default.
- Objects are replaced whole (no append/partial update); for safe concurrent updates use [[Conditional Writes]] (`If-Match` / `If-None-Match`), which is how [[ledge-rs]] stores branch refs without a database.

## Related
- [[AWS vs Azure vs GCP]]
- [[Conditional Writes]]
- [[Content-Addressable Storage]]
- [[Consistency Models]] · [[Multipart Upload]] · [[Presigned URL]] · [[Immutable Storage]] · [[object_store]]
- [[S3-Compatible Storage]]: RustFS, MinIO, Azurite
- [[Delta Lake]]

## References
[^gcs]: Google Cloud, [About Cloud Storage buckets](https://docs.cloud.google.com/storage/docs/buckets).
[^adls]: Microsoft Learn, [Introduction to Azure Data Lake Storage](https://learn.microsoft.com/en-us/azure/storage/blobs/data-lake-storage-introduction).
[^az-sto]: Microsoft Learn, [Compare storage on Azure and AWS](https://learn.microsoft.com/en-us/azure/architecture/aws-professional/storage).
- AWS, [What is Amazon S3?](https://docs.aws.amazon.com/AmazonS3/latest/userguide/Welcome.html) and [Bucket naming rules](https://docs.aws.amazon.com/AmazonS3/latest/userguide/bucketnamingrules.html)
- Microsoft Learn, [Azure Blob Storage introduction](https://learn.microsoft.com/en-us/azure/storage/blobs/storage-blobs-introduction)
- Polars docs, [Cloud storage](https://docs.pola.rs/user-guide/io/cloud-storage/)
