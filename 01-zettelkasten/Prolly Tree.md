---
id: "Prolly Tree"
aliases:
  - "Probabilistic B-tree"
  - "Content-defined chunking"
  - "History independence"
tags:
  - cs
  - data
type: zettel
status: seedling
area: data
project: ledge-rs
created: 2026-12-22
---
# Prolly Tree

**Up:** [[ledge-rs MOC]]

## What it is
A **probabilistic B-tree**: a [[B-Tree]]-like sorted map whose node boundaries are chosen by **hashing the keys**, and whose nodes are stored by hash ([[Content-Addressable Storage]]). Invented by the Noms project and used by Dolt[^dolt]. It's how ledge-rs stores "which files exist in this commit" (`path → entry`).

## How it's built (ledge-rs version)
1. Sort all entries by path.
2. Walk them in order. **A leaf ends right after any key whose salted hash falls below a threshold** (`u64::MAX / leaf_target`). With `leaf_target = 512`, about 1 key in 512 ends a leaf, so leaves average ~512 entries.
3. Hash each leaf → that's its id; store it at `_ledge/nodes/<id>`.
4. Build the next level from `(last key of each child, child id)`, cut the same way with a different salt. Repeat until one root remains[^ledge].

The root id is the commit's `tree`. Default parameters give ~85 KiB leaves and 2–3 levels for 1 million entries.

## The key property: history independence
Boundaries depend **only on the keys**, never on positions or edit order. So **the same set of entries always produces the same tree, byte for byte**, however it was built. ledge-rs checks this with a property test (incremental updates == full rebuild over random seeds).

That's what makes it a useful [[Merkle Tree]]:
- equal roots ⇔ equal contents,
- diff skips every leaf that both trees share (same id) and only merge-joins the rest,
- unchanged leaves are shared across commits and branches.

## Why not fixed-size chunks?
"Cut every 512 entries" is simpler, but inserting one key **shifts every later boundary**, so every later leaf changes. ledge-rs measured it on 1M entries: one random insert rewrote **3 nodes with the prolly tree vs 859 of ~1,950 leaves with fixed-size chunks**[^ledge]. With content-defined boundaries, an insert only touches its own leaf (rarely its neighbor) plus the path up to the root.

Same idea as content-defined chunking in deduplicating backup tools such as restic and borg: let *content* pick the cut points so edits stay local.

## Trade-offs
| Bigger leaves | Smaller leaves |
|---|---|
| fewer objects, fewer GETs per scan | cheaper small updates |
| more bytes rewritten per small change | more objects, more GETs |
`leaf_target`/`inner_target` are fixed per repository (in `repo.json`) since they change every node id.

## Gotchas
- Why not Git-style per-directory trees? A single huge flat directory (Hive partitions with thousands of files) becomes one giant tree object. A prolly tree over full paths doesn't care about directory shape.
- Changing the hashing or the node encoding changes every id, so it's frozen in ledge-rs storage format v1.

## Related
- [[B-Tree]]
- [[Merkle Tree]]
- [[ledge-rs Storage Layout]]
- [[Data Version Control]]: Dolt uses prolly trees for versioned SQL tables

## References
[^dolt]: DoltHub docs, [Prolly Trees](https://www.dolthub.com/docs/architecture/storage-engine/prolly-tree/).
[^ledge]: ledge-rs, [design 0001: Committed metadata: a prolly tree](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/design/0001-core-data-model.md#committed-metadata-a-prolly-tree) (Dec 2026).
- Noms, [Intro: Prolly Trees](https://github.com/attic-labs/noms/blob/master/doc/intro.md#prolly-trees-probabilistic-b-trees)
