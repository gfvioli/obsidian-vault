---
id: "Canonical Serialization"
aliases:
  - "Deterministic encoding"
  - "Canonical JSON"
  - LEB128
  - Varint
  - "Golden fixture"
tags:
  - cs
  - data
type: zettel
status: seedling
area: data
project: ledge-rs
created: 2026-12-22
---
# Canonical Serialization

**Up:** [[ledge-rs MOC]]

## What it is
Encoding data so that **the same logical value always becomes exactly the same bytes**. That sounds automatic, but it isn't: JSON allows any key order and whitespace, floats have several spellings, maps iterate in random order, and libraries change defaults between versions.

It matters the moment you **hash or sign** serialized data: ids in [[Content-Addressable Storage]] and [[Digital Signature|signatures]] are over *bytes*, not over "the value".

## Where it bites
| If encoding isn't canonical… | Then |
|---|---|
| two writers serialize the same commit differently | same commit, two ids: dedup and equality break |
| a library upgrade reorders fields | re-serialized commits no longer match their ids or signatures |
| a verifier re-serializes before checking a signature | valid signatures fail, or extra fields hide outside the signed part |

## How ledge-rs does it
- **Commits**: JSON with a **fixed field order** (Rust struct declaration order), optional fields omitted when empty. The commit id is BLAKE3 of the **stored** bytes, and the signature covers `ledge-commit-v1\n` + the JSON without the `signature` field. `fsck` checks the stored bytes are exactly the canonical form, so nothing unsigned can hide in a commit[^adr9].
- **Tree nodes**: a small custom binary format: `"LDT1"` magic, a level byte, **LEB128 varints**, length-prefixed strings; same values → same bytes[^design].
- **Frozen**: since format v1, field names, order and encodings are an **immutable contract** (ADR 0010)[^adr10]. A **golden fixture** (a small real repository checked into the repo) is opened, read, verified and **re-encoded byte-for-byte** on every build; if it fails, the change needs `format = 2`, never a regenerated fixture ([[Golden File Testing]]).

## LEB128 varints in one minute
Encode an integer 7 bits per byte, low bits first; the high bit of each byte says "more bytes follow"[^leb]. Small numbers take 1 byte, and there's exactly one shortest encoding per number (if you forbid padding). Same trick as Protocol Buffers varints.
```
300 = 0b1_0010_1100 → [0xAC, 0x02]
```

## Gotchas
- Standards exist for canonical JSON (RFC 8785, JCS)[^jcs]; ledge-rs doesn't need one because it **stores** the exact bytes and verifies against them rather than re-deriving from arbitrary JSON.
- Floats and maps are the usual troublemakers: use ordered maps (`BTreeMap` in Rust) and avoid floats in hashed structures.

## Related
- [[Content-Addressable Storage]]
- [[Digital Signature]]
- [[ledge-rs Storage Layout]]
- [[Parquet]]: also uses varints in its metadata

## References
[^adr9]: ledge-rs, [ADR 0009: Signed commits](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/adr/0009-signed-commits.md).
[^design]: ledge-rs, [design 0001: Committed metadata](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/design/0001-core-data-model.md#committed-metadata-a-prolly-tree).
[^adr10]: ledge-rs, [ADR 0010: Storage format FORMAT = 1](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/adr/0010-storage-format-v1.md).
[^leb]: Wikipedia, [LEB128](https://en.wikipedia.org/wiki/LEB128).
[^jcs]: IETF, [RFC 8785: JSON Canonicalization Scheme](https://www.rfc-editor.org/rfc/rfc8785).
- Protocol Buffers, [Encoding: varints](https://protobuf.dev/programming-guides/encoding/#varints)
