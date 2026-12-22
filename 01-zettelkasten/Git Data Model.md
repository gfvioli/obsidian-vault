---
id: "Git Data Model"
aliases:
  - "Git internals"
  - "Git objects"
  - "Commit graph"
  - Refs
  - "Ref expressions"
tags:
  - version-control
  - cs
type: zettel
status: seedling
area: tooling
project: ledge-rs
created: 2026-12-22
---
# Git Data Model

**Up:** [[ledge-rs MOC]]

## What it is
Git doesn't store "changes". It stores **snapshots**: every commit points at a complete picture of the project, and files that didn't change are shared with earlier snapshots instead of being copied. Four kinds of things make up the whole model[^objects].

| Thing | What it is | Mutable? |
|---|---|---|
| **blob** | the bytes of one file | no |
| **tree** | a directory listing: name → blob or sub-tree | no |
| **commit** | a root tree + parent commit(s) + author, committer, time, message | no |
| **ref** | a *name* (branch, tag) that points at a commit | **yes**: the only moving part |

Every object is named by the hash of its contents ([[Content-Addressable Storage]]), so a commit id is a fingerprint of the whole snapshot *and* its history (the parents' ids are inside it). That's a [[Merkle Tree]].

## Key points
- **History is a graph (DAG).** Each commit points back at its parents. A normal commit has one parent; a merge commit has two. Nothing points forward.
- **A branch is just a movable pointer.** Creating a branch writes one tiny ref; nothing is copied. "Committing on a branch" = create a commit whose parent is the branch's current commit, then move the ref to it.
- **Tags** are refs that normally don't move (`v1.0`).
- **Staging area (index)**: Git's "uncommitted changes" live in a separate place until you commit. ledge-rs has the same idea, called staging (see [[ledge-rs Write and Commit Protocol]]).
- **Author vs committer**: the author wrote the change, the committer recorded it. ledge-rs keeps both, like Git.
- **Generation number**: how far a commit is from the root (1 + the largest parent generation). Git uses it in its commit-graph file to speed up ancestry queries[^commitgraph]; ledge-rs stores it in every commit to find merge bases quickly.

## Ref expressions (revision syntax)
Ways to name a commit relative to a ref[^revisions].

| Expression | Means |
|---|---|
| `main` | the commit `main` points at |
| `main~1` / `main~3` | the first parent / the first parent's first parent's first parent |
| `main^2` | the **second** parent (the merged-in side of a merge commit) |
| `a1b2c3d` | a unique prefix of a commit id |

ledge-rs supports `~N`, `^N`, branches, tags, full ids and prefixes of at least 4 hex digits.

## Example
```bash
git cat-file -p HEAD          # show the raw commit object: tree, parent(s), author, committer
git cat-file -p HEAD^{tree}   # the root tree: names → blob/tree ids
git log --oneline --graph     # the DAG
cat .git/refs/heads/main      # a branch is literally a file holding a commit id
```

## Gotchas
- "Git stores diffs" is a myth at the model level. (Its *packfiles* compress with deltas, but that's a storage optimization below the model.)
- A ref moving is the **only** dangerous operation: two people moving the same ref at the same time is the core concurrency problem. Git solves it with a lock file on local disk; ledge-rs solves it with [[Compare-and-Swap]] on object storage.

## Related
- [[Three-Way Merge]]: what happens when two branches meet again
- [[Data Version Control]]: the same model applied to a data lake
- [[Content-Addressable Storage]]
- [[Merkle Tree]]
- [[Jujutsu]]: another VCS on top of Git's object model

## References
[^objects]: Pro Git, [Git Internals: Git Objects](https://git-scm.com/book/en/v2/Git-Internals-Git-Objects).
[^revisions]: Git docs, [gitrevisions](https://git-scm.com/docs/gitrevisions).
[^commitgraph]: Git docs, [commit-graph format](https://git-scm.com/docs/commit-graph).
- Pro Git, [Git Branching: Branches in a Nutshell](https://git-scm.com/book/en/v2/Git-Branching-Branches-in-a-Nutshell)
- Pro Git, [Git Internals: Git References](https://git-scm.com/book/en/v2/Git-Internals-Git-References)
