---
id: "Immutable Storage"
aliases:
  - WORM
  - "Object Lock"
  - "S3 Object Lock"
  - "Azure immutable storage"
  - "Bucket versioning"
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
# Immutable Storage

**Up:** [[Cloud Providers MOC]] · [[Security MOC]] · [[ledge-rs MOC]]

## What it is
**WORM** (write once, read many) storage: once written, an object version **can't be overwritten or deleted until a retention period expires**, not even by an administrator. It's the protection against ransomware, insiders and compromised admin accounts, which access control alone can't give.

## S3 Object Lock[^lock]
Requires **versioning**. Each object version can have:
| Protection | Who can remove it |
|---|---|
| **Compliance mode** retention | **nobody**, root included; the period can't be shortened |
| **Governance mode** retention | users with a special permission (`s3:BypassGovernanceRetention`) |
| **Legal hold** | until removed; no expiry |
Azure's equivalent is **immutable storage** for Blob (time-based retention or legal hold, at container or version level)[^azure].

## Versioning, the lighter cousin
**Versioning** keeps every previous version of a key when it's overwritten or deleted. It doesn't *prevent* deletion, but plus a lifecycle rule (keep noncurrent versions N days) it makes overwrites recoverable.

## In ledge-rs (planned, design 0004 layer 2)[^ledge]
ledge's layout fits WORM well because almost everything is written once:
| Prefix | Written | Lockable? |
|---|---|---|
| `data/…`, `_ledge/commits/…`, `_ledge/nodes/…`, tags | once | **yes** |
| branch refs, `repo.json` | replaced by CAS | no: use versioning + lifecycle |
| staging, GC bookkeeping, principals | overwritten / deleted | no |
- An attacker can move a branch ref, but the old ref version survives and the commits it pointed at are locked: recover with `reset --hard`.
- [[Mark-and-Sweep Garbage Collection|GC]] must become retention-aware (deleting a locked object fails; retry later).
- The audit log under `_ledge/audit/` is the prime candidate for lock: then batches can't even be deleted ([[Hash Chain]]).

## Gotchas
- Compliance mode is **really** irreversible: a mistake (wrong retention on the wrong bucket) is paid for until expiry.
- Default retention on a versioned bucket also locks every *old version* of mutable keys, which costs storage for busy prefixes. ledge's design weighs split buckets vs per-object retention headers.
- Plan Object Lock at bucket design time (it needs versioning, and changes retention economics for every prefix in the bucket).

## Related
- [[Object Storage]]
- [[ledge-rs Security Model]]
- [[Secrets Management]]: backups of keys belong somewhere immutable too

## References
[^lock]: AWS, [Locking objects with Object Lock](https://docs.aws.amazon.com/AmazonS3/latest/userguide/object-lock.html).
[^azure]: Microsoft Learn, [Store business-critical blob data with immutable storage](https://learn.microsoft.com/en-us/azure/storage/blobs/immutable-storage-overview).
[^ledge]: ledge-rs, [design 0004: Layer 2: immutability](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/design/0004-storage-protection.md).
- AWS, [Using versioning in S3 buckets](https://docs.aws.amazon.com/AmazonS3/latest/userguide/Versioning.html)
