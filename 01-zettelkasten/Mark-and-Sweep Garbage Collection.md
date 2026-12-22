---
id: "Mark-and-Sweep Garbage Collection"
aliases:
  - "Garbage collection"
  - GC
  - "Mark and sweep"
  - "Grace period"
tags:
  - cs
  - storage
type: zettel
status: seedling
area: data
project: ledge-rs
created: 2026-12-22
---
# Mark-and-Sweep Garbage Collection

**Up:** [[ledge-rs MOC]]

## What it is
Deciding which stored things are **garbage** (nothing references them anymore) and deleting them. **Mark-and-sweep** does it in two passes: start from the *roots* and **mark** everything reachable, then **sweep** (delete) whatever wasn't marked[^gc]. Same algorithm as in language runtimes, applied to objects in a bucket.

## Why a versioned lake needs it
In [[Data Version Control]], "delete" never deletes bytes: it creates a commit where the path is gone, while older commits still point at the data. Bytes become garbage only when **no branch, tag or reachable commit** references them, e.g. after deleting a failed run's branch.

## How ledge-rs does it
`ledge gc [--grace 24h] [--delete]` (a dry run unless `--delete`)[^ledge].
1. **List candidates first**: data objects and staging tokens that exist *now*. Anything created later isn't a candidate at all.
2. **Mark from the roots**: every branch and tag → every reachable commit (full history is kept) → every leaf of every tree → every live data address; plus staged records of live staging tokens.
3. **If refs moved during marking, mark again from the new refs.** Marks only grow, so this is always safe.
4. **Sweep**: delete unmarked candidates older than the **grace period**.

## Why the ordering and the grace period
GC runs *while* pipelines are writing. The danger is deleting something a writer is about to reference:
- A client uploads bytes, then commits later. Between the two, the upload is unreferenced. **Grace** (default 24 h) must exceed that gap.
- Staging tokens get grace counted **from when they died**, not from when they were created (an old token can be alive on an idle branch).
- A metadata-only copy can make an old address referenced again; the copy re-validates its source after writing so GC can't miss it.

## Not collected yet
Tree nodes and commits. They're [[Content-Addressable Storage|content-addressed]]: a commit being built may reuse an old unreachable node **without rewriting it** (create-only finds it exists). Deleting that node concurrently would corrupt the new commit. Metadata is small (~166 B per entry), so this is deferred.

## Gotchas
- Never run "delete everything not referenced" with a naive script; it races with writers.
- External (zero-copy imported) objects are never candidates: GC only lists `data/`.

## Related
- [[Content-Addressable Storage]]
- [[ledge-rs Storage Layout]]
- [[Kubernetes]]: the Helm chart runs `ledge gc` as a CronJob

## References
[^gc]: Wikipedia, [Tracing garbage collection: naïve mark-and-sweep](https://en.wikipedia.org/wiki/Tracing_garbage_collection#Na%C3%AFve_mark-and-sweep).
[^ledge]: ledge-rs, [design 0001: Garbage collection](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/design/0001-core-data-model.md#garbage-collection) (Dec 2026).
- ledge-rs, [design 0006: Filesystem operations (copy vs GC)](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/design/0006-filesystem-operations.md)
