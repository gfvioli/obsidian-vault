---
id: "Backup and Restore"
aliases:
  - Backups
  - "Disaster recovery"
  - DR
  - RPO
  - RTO
  - "Consistent snapshot"
tags:
  - cloud
  - storage
  - security
type: zettel
status: seedling
area: devops
project: ledge-rs
created: 2026-12-22
---
# Backup and Restore

**Up:** [[Cloud Providers MOC]] · [[ledge-rs MOC]]

## What it is
Keeping copies so you can **recover from mistakes, corruption, and losing a whole account or region**, and having *practiced* the recovery. Two numbers frame every plan:
- **RPO** (recovery point objective): how much data you can afford to lose (time since the last good copy).
- **RTO** (recovery time objective): how long recovery may take.

## Two strategies for object storage
| | Continuous protection | Periodic snapshots |
|---|---|---|
| How | bucket **versioning** + noncurrent-version lifecycle; **cross-account replication** (ideally with [[Immutable Storage|Object Lock]]) | copy the bucket on a schedule (`aws s3 sync`, rclone, azcopy) |
| Covers | overwrites, deletes, account loss | everything, plus an offline copy |
| RPO | ~0 | the schedule |

## The hard part: a consistent copy of a live system
Copying objects one by one while writers run can capture a state that never existed. ledge-rs's layout makes this tractable: almost everything is **write-once**, and the only moving parts are a few small pointers (refs)[^ledge]. Its rules:
1. **Copy the refs first, then everything else.** Anything reachable from a copied ref is immutable and only ever added, so it's still there a moment later.
2. **Don't let [[Mark-and-Sweep Garbage Collection|GC]] run during the copy** (suspend the CronJob), since a ref moved backwards mid-copy could make needed objects collectable.
3. **Back up the secrets separately**: signing key, integrity secret, bootstrap admin key live in Kubernetes Secrets, deliberately outside the bucket. Restored principal records only verify with the **same integrity secret**.

## Restore recipes (ledge-rs)
- **Branch moved/deleted by mistake**: the commits still exist; find the old head (another ref, CI logs, or the previous *version* of the ref object) and `ledge reset --hard main <commit>`.
- **Repository deleted**: remove delete markers (versioning) or copy `repos/<repo>/` back. No restart: repos are found by listing.
- **Account lost**: point the Helm `storage` value at the replica and roll out.
- **Always finish with `ledge fsck`** (exit code 7 on problems).

## Gotchas
- "A backup that has never been restored is a hope": restore into a scratch bucket quarterly and run `fsck`.
- Replication with **delete-marker replication on** replicates your mistakes too.
- Backups inside the same account share its blast radius.

## Related
- [[Immutable Storage]]
- [[Object Storage]]
- [[Terraform State]]: same "versioned bucket" protection
- [[ledge-rs Security Model]]: layer 5, recovery

## References
[^ledge]: ledge-rs, [Backing up and restoring ledge](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/backup-restore.md).
- AWS, [Replicating objects within and across Regions](https://docs.aws.amazon.com/AmazonS3/latest/userguide/replication.html)
- AWS, [Using versioning in S3 buckets](https://docs.aws.amazon.com/AmazonS3/latest/userguide/Versioning.html)
- Google SRE book, [Data Integrity: What You Read Is What You Wrote](https://sre.google/sre-book/data-integrity/)
