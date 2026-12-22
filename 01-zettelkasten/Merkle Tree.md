---
id: "Merkle Tree"
aliases:
  - "Hash tree"
  - "Merkle DAG"
tags:
  - cs
  - security
type: zettel
status: seedling
area: data
project: ledge-rs
created: 2026-12-22
---
# Merkle Tree

**Up:** [[ledge-rs MOC]]

## What it is
A tree where **every node is identified by the hash of its contents, and a parent's contents include its children's hashes**. So the root hash is a fingerprint of *everything* below it[^merkle].

```
             root = H(H_A + H_B)
            /                   \
     H_A = H(leaf1+leaf2)   H_B = H(leaf3+leaf4)
       /      \               /      \
    leaf1   leaf2          leaf3   leaf4
```
Change `leaf3` → `H_B` changes → `root` changes. `H_A` and its whole subtree stay identical and can be **reused**.

## The two superpowers
1. **Equal roots ⇒ equal trees.** Comparing two 1-million-file snapshots starts with comparing two hashes.
2. **Fast diff**: walk both trees from the top and **skip any subtree whose hash is the same** on both sides. Cost is proportional to the *difference*, not the size.

Plus: a change only rewrites the path from the changed leaf to the root, so a new commit costs ~depth nodes, and everything else is shared ([[Content-Addressable Storage]]).

## Where you've seen it
- **Git**: commit → tree → sub-trees → blobs ([[Git Data Model]]). Even history is a Merkle DAG: a commit contains its parents' ids.
- Bitcoin blocks, Certificate Transparency logs, IPFS, ZFS/Btrfs checksums.
- **ledge-rs**: the committed file listing of each commit is a Merkle tree of path → entry, specifically a [[Prolly Tree]].

## Gotchas
- A Merkle tree only gives these benefits if **the same content always produces the same tree shape**. A normal [[B-Tree]] doesn't guarantee that (shape depends on insertion order), which is why ledge-rs uses a prolly tree.
- Integrity ≠ authenticity: an attacker can build a perfectly valid new Merkle tree. Signing the root ([[Digital Signature]]) fixes that.

## Related
- [[Cryptographic Hash Function]]
- [[Prolly Tree]]
- [[Hash Chain]]: a Merkle structure degenerated to a line

## References
[^merkle]: Wikipedia, [Merkle tree](https://en.wikipedia.org/wiki/Merkle_tree).
- Pro Git, [Git Internals: Git Objects](https://git-scm.com/book/en/v2/Git-Internals-Git-Objects)
- RFC 9162, [Certificate Transparency 2.0 (Merkle tree hashes)](https://www.rfc-editor.org/rfc/rfc9162)
