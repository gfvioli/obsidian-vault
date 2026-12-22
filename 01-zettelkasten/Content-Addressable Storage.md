---
id: "Content-Addressable Storage"
aliases:
  - "CAS (storage)"
  - "Content addressing"
  - Content-addressed
tags:
  - cs
  - storage
type: zettel
status: seedling
area: data
project: ledge-rs
created: 2026-12-22
---
# Content-Addressable Storage

**Up:** [[ledge-rs MOC]]

## What it is
Storing things **under the hash of their contents** instead of under a name you choose. The key *is* the fingerprint: `id = hash(bytes)`, stored at `objects/<id>`. (Not to be confused with [[Compare-and-Swap]], which is also abbreviated CAS.)

## Why it's so useful
| Property | Consequence |
|---|---|
| Same content ↔ same key | **automatic deduplication**: identical subtrees across commits/branches are stored once |
| Content never changes under a key | **immutable** → cache forever, no invalidation |
| Two writers writing the same key write the same bytes | **concurrent writes are harmless** (create-only, "already exists" = success) |
| Reading back and re-hashing must give the key | **built-in integrity check** (`fsck` does exactly this) |

## Where you've seen it
- **Git**: every blob, tree and commit ([[Git Data Model]]).
- **Container images**: layers and manifests are addressed by `sha256:` digest ([[Container Image]]). Pinning `image@sha256:…` is pinning content.
- **ledge-rs**: commits (`_ledge/commits/<xx>/<id>`) and tree nodes (`_ledge/nodes/<id>`) with BLAKE3 ids ([[ledge-rs Storage Layout]]).

## ledge-rs nuance: data is *not* content-addressed
File bytes go to `data/<xx>/<ulid>`: a fresh, unique, random-ish key per upload (a ULID: time-ordered unique id[^ulid]), never deduplicated. Why not hash them too?
- The client would need to read the whole file before knowing where to write it.
- GC is simpler: an unreferenced old upload can (almost) never become referenced again (see [[Mark-and-Sweep Garbage Collection]]).
The *metadata* is content-addressed; the *bytes* are write-once at a unique address. Both are immutable.

## Gotchas
- Content-addressed objects are only safe to delete if **nothing references them**, and a new commit may reuse an old unreachable node at any moment. That's why ledge-rs doesn't garbage-collect tree nodes and commits yet.
- Mutable things (branch heads) can't be content-addressed: they need a stable name and an atomic update ([[Compare-and-Swap]]).

## Related
- [[Cryptographic Hash Function]]
- [[Merkle Tree]]
- [[Object Storage]]

## References
[^ulid]: ULID spec, [github.com/ulid/spec](https://github.com/ulid/spec).
- Wikipedia, [Content-addressable storage](https://en.wikipedia.org/wiki/Content-addressable_storage)
- Pro Git, [Git Internals: Git Objects](https://git-scm.com/book/en/v2/Git-Internals-Git-Objects)
- OCI, [Image spec: descriptors and digests](https://github.com/opencontainers/image-spec/blob/main/descriptor.md)
