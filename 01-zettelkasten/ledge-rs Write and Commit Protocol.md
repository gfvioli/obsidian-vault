---
id: "ledge-rs Write and Commit Protocol"
aliases:
  - "ledge-rs staging"
  - "Staging token"
  - Sealing
  - commit_changes
tags:
  - data
  - version-control
  - concurrency
type: zettel
status: seedling
area: data
project: ledge-rs
created: 2026-12-22
---
# ledge-rs Write and Commit Protocol

**Up:** [[ledge-rs MOC]] · [[ledge-rs]]

## What it is
How ledge-rs writes files, commits them and merges branches **correctly while many clients work at once**, using only an object store with [[Conditional Writes]]. The hard part: a database would give you transactions; a bucket gives you one atomic primitive ([[Compare-and-Swap]] on one object). This note follows a file from `put` to `main`[^design].

## 1. Staging tokens: where uncommitted changes live
A branch's state is `{commit, staging: T, sealed: [...], seq}`. Each uncommitted write is one object at `_ledge/staging/T/<hash(path)>` holding `{path, entry | null}` (`null` = delete). One object per path means the store's own last-writer-wins *is* the per-path semantics: no coordination between writers.

## 2. Writing a file (`put`): 4 steps
1. Upload bytes to a fresh `data/…` key (**data first**, so a record never points at missing bytes).
2. GET the branch ref, note the current token `T`.
3. PUT the staging record under `T`.
4. **Validate**: GET the ref again. If `T` is still current, acknowledge; otherwise retry from 2.

Why step 4? A commit may have **sealed** `T` between steps 2 and 3, and the record could land in a token nobody will read again: a silently lost write. Measured: without step 4, **161 acknowledged writes lost in 65 of 100 randomized runs**; with it, **0 of 128,000**.

## 3. Committing: seal → build → publish → rebase
1. **Seal** (CAS on the ref): the current token moves to `sealed`, a fresh token becomes current. New writes go to the new token.
2. **Build**: read the sealed tokens' records, apply them to the head tree (only changed leaves are rewritten, see [[Prolly Tree]]), write tree nodes and the commit (create-only).
3. **Publish** (CAS on the ref): head = new commit, remove our tokens from `sealed`.
4. **Rebase on conflict**: if the CAS fails, someone else committed. Re-read, keep only our tokens still sealed, rebuild on the new head, publish again.

Why rebase instead of failing? With 3 committers running continuously, fail-fast **livelocked** (1 commit per run, since every seal invalidated the others); rebase gave **19–27 commits per run**, 0 errors, 0 lost writes.

## 4. The fast path for pipelines: `commit_changes`
A pipeline run knows its whole output up front, so it can **skip staging**: upload all data, apply every entry to the head tree, CAS the ref once (retry with backoff). For 20,000 files: **0.05 s and 40 requests vs 3.27 s and 20,061 requests** through staging. This is what [[Write-Audit-Publish]] runs should use (`commit_files` in Python).

## 5. Merging
- Find the merge base (generation-ordered walk), apply the [[Three-Way Merge]] rules per path, write a merge commit with parents `[dest, source]`.
- Publish with CAS; on conflict, jittered exponential backoff (5 ms → 500 ms, up to 64 attempts) and recompute. On RustFS, 32 simultaneous merges into `main` all landed (163 retries total, slowest 1.6 s).
- Refused if the destination has uncommitted changes, or if it's protected and the caller lacks the role.

## Example
```python
repo.put("run-42", "a.csv", b"...")          # staged (4-step protocol)
repo.commit("run-42", "msg")                 # seal → build → publish
repo.commit_files("run-42", {"b.csv": b"..."}, "msg")   # batch: no staging
repo.merge("run-42", "main")
```

## Gotchas
- Staged commits cost one GET per staged path: fine for thousands of files, slow for hundreds of thousands (staging compaction is on the roadmap).
- `reset` of everything swaps in a fresh token: a commit racing with it finds its tokens gone and commits nothing (reset wins).
- Every step's "why" was **measured**, not assumed: the experiments live in `crates/ledge-rs-core/examples/` and `docs/verification/`.

## Related
- [[ledge-rs Storage Layout]]
- [[Compare-and-Swap]]
- [[Consistency Models]]: the validate step relies on strongly consistent LIST
- [[Property-Based Testing]]: how the lost-write bug was found
- [[Git Data Model]]: Git's index ≈ ledge's staging token
- [[Reconciliation Loop]]: the same read → compute → conditional write → retry rhythm

## References
[^design]: ledge-rs, [design 0001: Staging, Commit, Merge](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/design/0001-core-data-model.md#staging-uncommitted-writes) (all numbers from its E3, E5, E7 experiments, Dec 2026).
- ledge-rs, [verification: core prototype findings](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/verification/2026-12-17-core-prototype.md)
- lakeFS docs, [Versioning internals: staging tokens and optimistic locking](https://docs.lakefs.io/concepts/internals/)
