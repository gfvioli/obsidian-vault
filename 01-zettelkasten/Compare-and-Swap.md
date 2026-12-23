---
id: Compare-and-Swap
aliases:
  - CAS
  - Compare-and-set
  - "Optimistic concurrency control"
  - "Optimistic locking"
  - "ABA problem"
tags:
  - cs
  - concurrency
type: zettel
status: seedling
area: data
project: ledge-rs
created: 2026-12-22
---
# Compare-and-Swap

**Up:** [[ledge-rs MOC]]

## What it is
An atomic "**update X to B, but only if X is still A**". If someone changed X in the meantime, the update fails and you find out. It's the smallest building block for safe concurrent updates without locks[^cas].

## The problem it solves: lost updates
Two merges into `main`, both reading `main = c1`:
```
merge 1: read main=c1 → build c2 → write main=c2
merge 2: read main=c1 → build c3 → write main=c3     ← c2 silently lost
```
With CAS, merge 2's write says "set main=c3 **if main is still c1**". It's not, so it fails, re-reads (`c2`), recomputes the merge on top of `c2`, and tries again.

## Optimistic concurrency control
The loop around CAS is called **optimistic** concurrency: don't lock, assume no conflict, detect it at write time, retry.
```
loop:
    current = read(ref)
    new = compute(current)
    if cas(ref, expected=current, new): done
    else: sleep(backoff with jitter); continue
```
vs **pessimistic** locking (take a lock first). Locks need lease expiry and clock assumptions when a holder crashes; CAS needs neither, which is why ledge-rs chose it.

## Where you've seen it
| Place | The "version" being compared |
|---|---|
| [[Kubernetes]] API | `metadata.resourceVersion`; a stale update gets **409 Conflict**[^k8s] |
| [[Terraform State]] on S3 | `use_lockfile = true` uses an S3 lock file instead of DynamoDB[^tf] |
| HTTP / object storage | the **ETag**, via `If-Match` ([[Conditional Writes]]) |
| CPUs | `cmpxchg` instructions behind atomics and lock-free data structures |

## In ledge-rs
**Branch refs are the only mutable shared objects, and they're only ever written with CAS.** Commit, merge, reset, revert, branch protection settings: all are "read ref → compute → CAS the ref". Everything else is immutable.

## Gotchas
- **ABA problem**: the value goes A → B → A while you weren't looking, and your CAS wrongly succeeds. ledge-rs avoids it with a `seq` counter in every branch state, so no two states are byte-identical (and their ETags differ).
- **Livelock**: if every retry invalidates the others, nobody makes progress. ledge-rs measured this: fail-fast commits with 3 concurrent committers → 1 commit per run; with rebase-and-retry → 19–27 commits per run[^ledge].
- **Hot spots**: N writers on one ref cost O(N²) retries in the worst case. Fine for tens of concurrent merges; beyond that you need a queue.
- **Jitter** the backoff, or retries collide in lockstep.

## Related
- [[Conditional Writes]]: CAS over HTTP on object storage
- [[Exponential Backoff and Jitter]]: how to retry after losing
- [[Reconciliation Loop]]: controllers retry on 409 the same way
- [[ledge-rs Write and Commit Protocol]]

## References
[^cas]: Wikipedia, [Compare-and-swap](https://en.wikipedia.org/wiki/Compare-and-swap).
[^k8s]: Kubernetes docs, [API concepts: resource versions](https://kubernetes.io/docs/reference/using-api/api-concepts/#resource-versions).
[^tf]: HashiCorp, [Terraform S3 backend: state locking](https://developer.hashicorp.com/terraform/language/backend/s3).
[^ledge]: ledge-rs, [design 0001: Commit](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/design/0001-core-data-model.md#commit) (Dec 2026).
- Wikipedia, [Optimistic concurrency control](https://en.wikipedia.org/wiki/Optimistic_concurrency_control)
- Wikipedia, [ABA problem](https://en.wikipedia.org/wiki/ABA_problem)
