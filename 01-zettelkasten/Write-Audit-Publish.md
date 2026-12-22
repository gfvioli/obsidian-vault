---
id: Write-Audit-Publish
aliases:
  - WAP
  - "Branch per run"
  - "Run branch"
tags:
  - data
  - version-control
type: zettel
status: seedling
area: data
project: ledge-rs
created: 2026-12-22
---
# Write-Audit-Publish

**Up:** [[ledge-rs MOC]] · [[Data Engineering MOC]]

## What it is
A data-quality pattern: **write** a pipeline's output somewhere consumers can't see it, **audit** it (tests, checks, human review), and only then **publish** it atomically. Popularized by a 2017 Netflix talk[^wap]. With [[Data Version Control]], "somewhere invisible" is a branch and "publish" is a merge.

## The ledge-rs version: one branch per run
```mermaid
flowchart LR
    A[Run starts] --> B[Create branch run-42] --> C[Write outputs] --> D[Commit] --> E{Checks pass?}
    E -- yes --> F[Merge into main] --> G[main updated, as one commit]
    E -- no --> H[main unchanged; branch kept for debugging]
```
This is ledge-rs's milestone-1 "done when" list[^scope].
- a failed run leaves `main` unchanged;
- a successful run appears on `main` only after the merge, **as one commit**;
- concurrent runs don't interfere, and conflicting merges are reported, not overwritten.

## Example
```python
import ledgers

repo = ledgers.Repository.local("./lake", create=True)
repo.create_branch("run-42")
repo.commit_files("run-42", {"out/part-0.parquet": data}, "run 42 outputs")  # write
# audit: diff vs main, row diffs, data-quality checks...
repo.merge("run-42", "main")                                                  # publish
```

## Why it matters
- **Atomic publishing**: consumers never see half a run (5 of 12 files written when the job crashed).
- **Many tables at once**: one merge publishes every table the run touched.
- **Debuggable failures**: the failed branch is still there, with exactly what the run wrote.
- Same shape as a code pull request: branch → CI → review → merge. Compare [[CI-CD]].

## Gotchas
- `main` in ledge-rs is **protected** by default: it accepts merges only, so even a one-off load goes through a branch.
- Use the batch commit path (`commit_files` / `commit_changes`) for runs: it skips staging and is far cheaper for many files (see [[ledge-rs Write and Commit Protocol]]).
- Orchestrator integration (a [[Dagster]] IO manager, rivers) is planned outside the core repo.

## Related
- [[Three-Way Merge]]
- [[Data Version Control]]
- [[Lakehouse]]: medallion layers (bronze/silver/gold) are what the ledge-rs demo versions
- [[dagster-delta]]

## References
[^wap]: lakeFS blog, [Data Engineering Patterns: Write-Audit-Publish (WAP)](https://lakefs.io/blog/data-engineering-patterns-write-audit-publish/) (updated Aug 2025).
[^scope]: ledge-rs, [docs/scope.md: First milestone](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/scope.md).
- Apache Iceberg docs, [Branching and Tagging (audit branch)](https://iceberg.apache.org/docs/latest/branching/)
- ledge-rs, [Quick start (demo notebook)](https://guarapiche-labs.github.io/ledge-rs/latest/quickstart/)
