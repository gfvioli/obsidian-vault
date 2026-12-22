---
id: "Cryptographic Hash Function"
aliases:
  - Hash
  - Hashing
  - Digest
  - BLAKE3
  - SHA-256
tags:
  - cs
  - security
type: zettel
status: seedling
area: security
project: ledge-rs
created: 2026-12-22
---
# Cryptographic Hash Function

**Up:** [[ledge-rs MOC]] · [[Security MOC]]

## What it is
A function that turns **any amount of bytes into a short, fixed-size fingerprint** (a *digest*, e.g. 256 bits = 64 hex characters). Same input → same digest, always. Change one bit → a completely different digest. And it's practically impossible to go backwards or to find two inputs with the same digest.

```
BLAKE3("hello")  → ea8f163d…   (always)
BLAKE3("hellp")  → 026d2665…   (one letter changed, unrelated digest)
```

## The three properties that matter
| Property | Means | Why ledge-rs cares |
|---|---|---|
| **Deterministic** | same bytes, same digest, on any machine | two clients compute the same id independently |
| **Collision resistant** | can't find two different inputs with the same digest | an id names exactly one content |
| **Avalanche** | tiny change → unrelated digest | any tampering changes the id |

A non-cryptographic hash (like the one in a hash map) is fast but lets an attacker craft collisions; fine for buckets in memory, not for naming data.

## In ledge-rs
ledge-rs uses **BLAKE3** everywhere: an algorithm much faster than MD5, SHA-1, SHA-2 and SHA-3, with a 256-bit default output[^blake3].
- **Ids**: commit id = BLAKE3(commit JSON bytes); tree node id = BLAKE3(node bytes). See [[Content-Addressable Storage]].
- **Checksums** of file bytes, and a file's *identity* (checksum + size + type + metadata) used by diff and merge.
- **Chunk boundaries** of the [[Prolly Tree]]: a key ends a leaf if its (salted) hash is below a threshold. Hashes look random, so this gives "random but reproducible" cuts.
- **Spreading keys**: staging records are stored under a hash of the path, so keys are short and evenly spread.
- **MACs** (keyed hashes) for tamper evidence: see [[Hash Chain]].

## Example
```bash
b3sum file.parquet          # BLAKE3 (cargo install b3sum)
sha256sum file.parquet      # SHA-256, what container image digests use
docker inspect --format '{{.Id}}' alpine   # sha256:…: a content hash
```

## Gotchas
- A hash proves *integrity* (the bytes didn't change), not *authenticity* (who made them). Anyone can hash forged bytes. For "who", you need a [[Digital Signature]] or a MAC.
- S3 ETags look like hashes but aren't content hashes for multipart uploads, so ledge-rs never treats them as checksums.

## Related
- [[Content-Addressable Storage]]
- [[Merkle Tree]]
- [[TLS]]: hashes inside certificates and handshakes

## References
[^blake3]: BLAKE3 team, [BLAKE3 README](https://github.com/BLAKE3-team/BLAKE3).
- Wikipedia, [Cryptographic hash function](https://en.wikipedia.org/wiki/Cryptographic_hash_function)
- BLAKE3 team, [BLAKE3 specification (PDF)](https://github.com/BLAKE3-team/BLAKE3-specs/blob/master/blake3.pdf)
