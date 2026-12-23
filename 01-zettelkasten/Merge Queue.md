---
id: "Merge Queue"
aliases:
  - "Merge train"
  - "Hot branch"
  - "Hot-branch contention"
  - "Group merge"
  - bors
tags:
  - version-control
  - concurrency
  - ci-cd
type: zettel
status: seedling
area: devops
project: ledge-rs
created: 2026-12-22
---
# Merge Queue

**Up:** [[ledge-rs MOC]] · [[CI-CD and GitOps MOC]]

## What it is
A **queue in front of a busy branch**: instead of everyone racing to merge into `main` at once, merges line up and are applied one after another (or in batches), each on top of the previous result. Two worlds use the idea:
- **Code**: GitHub's merge queue, GitLab merge trains, bors. They guarantee `main` is never broken by two PRs that were each fine alone, by testing each PR on top of the ones ahead of it[^gh].
- **Data / databases**: serializing writers on a hot key so they stop fighting over the same [[Compare-and-Swap]].

## The problem in ledge-rs: a hot branch
Every pipeline run ends with "merge into `main`", and each merge is a CAS on one object. With N runs finishing together, one wins, N−1 retry, then one more wins, N−2 retry… **O(N²) work**, unfair tail latency. Measured on one machine (local-disk store, 64 concurrent `run` clients): p50 44 ms but **p99 ≈ 11 s**, and a couple of `503 concurrent-update` failures[^load]. Correct (nothing lost) but slow at the tail. [[Exponential Backoff and Jitter|Backoff]] softens this; it doesn't remove it.

## The planned fix (v0.2, AR-06 / #135)[^ar]
Two tiers:
1. **Per-branch in-process FIFO queue**: merges into the same branch on the same pod wait in line instead of racing on S3. Contenders drop from *number of clients* to *number of replicas*.
2. **Group merge (commit chaining)**: when k merges are waiting, compute their merges one after another **in memory** (`c1 → c2 → … → ck`), write all the immutable nodes and commits in parallel, then advance `main` with **one CAS**. Same history as k separate merges, one contested write.
That's the same move as a GitHub merge queue batching PRs: amortize the expensive serialized step over many changes.

## Gotchas
- A queue per pod doesn't coordinate across pods; replicas still race each other (but far fewer racers).
- Batching changes failure semantics: if merge 3 of 5 conflicts, the others must still land, and the conflicting one must be reported to *its* caller.
- In code CI, batching means a failed batch has to be bisected to find the culprit PR.

## Related
- [[Three-Way Merge]]
- [[Compare-and-Swap]]
- [[Write-Audit-Publish]]: every run ends in a merge, which is what makes `main` hot
- [[GitHub Actions]]

## References
[^gh]: GitHub docs, [Managing a merge queue](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/configuring-pull-request-merges/managing-a-merge-queue).
[^load]: ledge-rs, [verification: load test on one machine (2026-12-19)](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/verification/2026-12-19-load-test-local.md).
[^ar]: ledge-rs, [architecture review 2026-12: AR-06 hot-branch merge contention](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/architecture-review-2026-12.md).
- ledge-rs, [design 0001: Known limitations](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/design/0001-core-data-model.md#known-limitations-and-open-questions)
- rust-lang, [bors](https://github.com/rust-lang/bors)
