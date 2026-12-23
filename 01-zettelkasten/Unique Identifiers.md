---
id: "Unique Identifiers"
aliases:
  - UUID
  - UUIDv4
  - UUIDv7
  - ULID
  - "Unique IDs"
tags:
  - cs
type: zettel
status: seedling
area: data
project: ledge-rs
created: 2026-12-22
---
# Unique Identifiers

**Up:** [[ledge-rs MOC]]

## What it is
Ways to mint an ID **without asking anyone** (no database sequence, no coordination) and still never collide. Three families matter:

| ID | Built from | Sortable by time? | Text form |
|---|---|---|---|
| **UUIDv4** | 122 random bits | no | 36 chars, `550e8400-e29b-41d4-…` |
| **UUIDv7** | 48-bit Unix ms timestamp + random bits (RFC 9562)[^rfc] | yes | 36 chars |
| **ULID** | 48-bit ms timestamp + 80 random bits = 128 bits[^ulid] | yes | **26 chars**, Crockford base32 (no I, L, O, U) |
| **content hash** | hash of the content ([[Content-Addressable Storage]]) | no | 64 hex chars for 256 bits |

## Random vs content-derived IDs
- A **random/time ID** names an *event* ("this upload"): two uploads of identical bytes get different IDs.
- A **content hash** names a *value*: identical content gets the same ID, which gives dedup and integrity checks for free.

## In ledge-rs
- **Data objects**: `data/<xx>/<ulid>`. Each upload gets a fresh ULID, so writes never overwrite each other, need no coordination, and an unreferenced old object is (almost) never referenced again, which keeps [[Mark-and-Sweep Garbage Collection|GC]] simple. Bytes are not content-addressed on purpose: the client would have to read the whole file before knowing where to write it.
- **Staging tokens**: also ULIDs (e.g. `01mafjdnf5439…`), so they're unique per branch state.
- **Commits and tree nodes**: BLAKE3 content hashes.

## Why time-ordered IDs are nice
They sort roughly by creation time (handy for listing and debugging) and index better in B-trees than random UUIDs, since new IDs land at the end instead of everywhere.

## Gotchas
- The timestamp in a ULID/UUIDv7 **leaks creation time**; don't use them where that's sensitive.
- Time-ordered keys can create S3 hot spots if they're the *prefix*; ledge-rs puts a 2-hex-digit shard in front: `data/<xx>/<ulid>` where `xx` = the first byte of BLAKE3(ulid), spreading uploads over 256 prefixes.
- Never use a time-ordered ID as a security token; the random part is smaller and the time part is guessable.

## Related
- [[Content-Addressable Storage]]
- [[Cryptographic Hash Function]]
- [[B-Tree]]

## References
[^rfc]: IETF, [RFC 9562: Universally Unique IDentifiers (UUIDs)](https://www.rfc-editor.org/rfc/rfc9562).
[^ulid]: ULID spec, [github.com/ulid/spec](https://github.com/ulid/spec).
- Wikipedia, [Universally unique identifier](https://en.wikipedia.org/wiki/Universally_unique_identifier)
