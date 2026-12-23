---
id: "Consistency Models"
aliases:
  - "Strong consistency"
  - "Eventual consistency"
  - "Read-after-write consistency"
  - "S3 strong consistency"
tags:
  - cs
  - storage
  - concurrency
type: zettel
status: seedling
area: cloud
project: ledge-rs
created: 2026-12-22
---
# Consistency Models

**Up:** [[ledge-rs MOC]] · [[Cloud Providers MOC]]

## What it is
A **consistency model** is the promise a storage system makes about **what a read can return after a write**, especially when several clients and replicas are involved. It's the fine print that decides whether a clever protocol is correct or silently loses data[^wiki].

| Model | Promise | Feels like |
|---|---|---|
| **Strong** (linearizable) | once a write is acknowledged, every later read sees it (or something newer) | one single copy of the data |
| **Read-after-write** | *your* new object is visible to *your* next read | strong, for new keys |
| **Eventual** | if writes stop, replicas converge… eventually | DNS propagation |

## Object storage today
- **AWS S3** is strongly consistent for GET, PUT, LIST and DELETE of objects, in all regions: after a successful write, a read or LIST reflects it[^s3]. (Bucket *configuration* changes are still eventually consistent[^s3guide].)
- GCS documents strongly consistent object reads, writes and listings (with exceptions for cached public objects and access changes)[^gcs]. Check each store you add (ledge-rs verified Azure behavior on Azurite).
- Older S3 (and some "S3-compatible" stores) had eventual LIST: you could write a key and not see it in a listing for a while. Many data tools still carry workarounds from that era.

## Why ledge-rs depends on it
The [[ledge-rs Write and Commit Protocol|staging write protocol]] is only correct because LIST is strong: a writer writes its staging record, then re-reads the branch and sees its token is still current. Any commit that seals that token **afterwards** will LIST the token's records and is guaranteed to see the new one. With eventual LIST, an acknowledged write could be skipped by the commit and lost.

Likewise, [[Conditional Writes]] only make sense if "the current ETag" is a single, agreed-upon value: that's strong consistency on one key.

## Gotchas
- "S3-compatible" says nothing about consistency or conditional writes: verify (ledge-rs tests RustFS and Azurite explicitly).
- Strong consistency per key doesn't give you **multi-key transactions**. Updating two objects atomically still needs a design like "one mutable pointer + immutable everything else" ([[ledge-rs Storage Layout]]).
- Caches in front of a store (CDNs, client caches) can reintroduce staleness. ledge-rs only caches **immutable** objects for exactly this reason.

## Related
- [[Object Storage]]
- [[Compare-and-Swap]]
- [[DNS]]: the classic eventually consistent system

## References
[^wiki]: Wikipedia, [Consistency model](https://en.wikipedia.org/wiki/Consistency_model).
[^s3]: AWS, [Amazon S3 Strong Consistency](https://aws.amazon.com/s3/consistency/).
[^s3guide]: AWS, [What is Amazon S3? (Amazon S3 data consistency model)](https://docs.aws.amazon.com/AmazonS3/latest/userguide/Welcome.html).
[^gcs]: Google Cloud, [Cloud Storage consistency](https://docs.cloud.google.com/storage/docs/consistency).
- Jepsen, [Consistency models](https://jepsen.io/consistency)
