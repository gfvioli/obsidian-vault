---
id: B-Tree
aliases:
  - "B+ tree"
  - Btree
tags:
  - cs
  - data
type: zettel
status: seedling
area: data
project: ledge-rs
created: 2026-12-22
---
# B-Tree

**Up:** [[ledge-rs MOC]]

## What it is
The classic data structure for a **big sorted map stored in blocks** (on disk, or in object storage). Keys are kept sorted in **leaf nodes**; **inner nodes** hold separator keys and pointers to children, so finding a key means descending from the root through a few nodes[^btree]. Almost every database index and filesystem uses one.

```
                [  m  ]                ← inner node: "keys < m go left"
              /         \
   [a c f h]               [m p t x]   ← leaves: sorted keys (+ values)
```

## Why it's shaped like this
- Each node is **big** (holds hundreds of keys), so the tree is **shallow**: a few levels cover millions of keys. Each level is one block read (a disk seek, or one GET from S3), so fewer levels = fewer round trips.
- Keys are **sorted**, so range scans ("everything under `out/2026/`") are a descent plus reading consecutive leaves.

| Operation | Cost |
|---|---|
| lookup | ~depth node reads (log of n, base = node size) |
| range scan | descend once, then read leaves in order |
| insert/delete | rewrite the leaf (and split/merge nodes if they get too full/empty) |

(A **B+ tree** keeps all values in the leaves and only separators above; that's the variant people usually mean, and the one prolly trees resemble.)

## The limitation that matters for ledge-rs
Splits and merges depend on **the order of operations**. Insert the same keys in a different order and you can get a different tree shape. So two B-trees with the same contents can have different nodes, and:
- you can't compare them by root hash,
- you can't share nodes between versions reliably,
- diffing means scanning both.

The [[Prolly Tree]] fixes exactly this by deciding node boundaries from the keys themselves.

## Related
- [[Prolly Tree]]
- [[Merkle Tree]]
- [[Parquet]]: a different trade-off (columnar file, not a mutable index)

## References
[^btree]: Wikipedia, [B-tree](https://en.wikipedia.org/wiki/B-tree).
- DoltHub docs, [Prolly Trees: B-tree review](https://www.dolthub.com/docs/architecture/storage-engine/prolly-tree/)
- Wikipedia, [B+ tree](https://en.wikipedia.org/wiki/B%2B_tree)
