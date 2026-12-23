---
id: "Three-Way Merge"
aliases:
  - "Merge base"
  - "Merge conflict"
  - "Merge strategies"
  - Fast-forward
tags:
  - version-control
  - cs
type: zettel
status: seedling
area: tooling
project: ledge-rs
created: 2026-12-22
---
# Three-Way Merge

**Up:** [[ledge-rs MOC]]

## What it is
How two branches that diverged are combined. "Three-way" because you look at **three** versions: the two branch tips, plus their **merge base** (the most recent common ancestor). The base is what lets you tell "you changed this" apart from "I changed this"[^mergebase].

```
        base
       /    \
  dest (main)   source (run-42)
       \    /
       merge commit  (parents: [dest, source])
```

## The rules (per path)
Compare each side against the base:

| Base → dest | Base → source | Result |
|---|---|---|
| unchanged | changed | take source |
| changed | unchanged | take dest |
| changed the **same** way | changed the same way | keep (no conflict) |
| changed differently (incl. change vs delete) | | **conflict** |

Git does this per line inside a file. **ledge-rs does it per path**: a whole file is the unit, and "same way" means equal *identity* (checksum + size + content type + metadata, see [[ledge-rs Storage Layout]]). It doesn't merge the insides of a Parquet file.

## Key points
- **Two-way isn't enough**: with only `dest` and `source`, a file present on one side could be "added by source" or "deleted by dest". The base decides.
- **Finding the base**: walk the history of both tips backwards until you hit a commit reachable from both. ledge-rs uses a priority queue ordered by *generation number* ([[Git Data Model]]) so it stops at the first common ancestor without walking the full history.
- **Criss-cross merges** can have several "best" common ancestors. Git builds a virtual base by merging them (its `ort` strategy)[^ort]; ledge-rs picks one (a documented limitation).
- **Strategies**: `fail` (default: report conflicts), `source-wins`, `dest-wins`. Same vocabulary as lakeFS's `--strategy` flag.
- **Fast-forward**: if `dest` hasn't moved since the branch was created, Git can just move the ref. ledge-rs **always** creates a merge commit, so "a successful run appears on main as one commit".
- **Revert** is a three-way merge too: base = the bad commit, source = its parent, dest = the branch head. Applying "commit → parent" undoes it.

## Example
```bash
ledge merge run-42 main                    # exit code 3 on conflict, 4 if main is dirty
ledge merge run-42 main --strategy source-wins
git merge-base main feature                # the base Git would use
```

## Gotchas
- ledge-rs refuses to merge into a branch with uncommitted changes (`DestinationDirty`): merges only go into clean branches (a deliberate design decision).
- Concurrent merges into `main` race on moving one ref. ledge-rs retries with jittered backoff and recomputes the merge ([[Compare-and-Swap]]).

## Related
- [[Git Data Model]]
- [[Write-Audit-Publish]]: merge = publish
- [[ledge-rs Write and Commit Protocol]]
- [[Merge Queue]]: when many merges target one branch

## References
[^mergebase]: Git docs, [git-merge-base](https://git-scm.com/docs/git-merge-base).
[^ort]: Git docs, [merge strategies (`ort`)](https://git-scm.com/docs/merge-strategies).
- Pro Git, [Basic Branching and Merging](https://git-scm.com/book/en/v2/Git-Branching-Basic-Branching-and-Merging)
- lakeFS docs, [Versioning internals](https://docs.lakefs.io/concepts/internals/) (the per-path merge table ledge-rs follows)
- ledge-rs, [design 0001: Merge](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/design/0001-core-data-model.md#merge)
