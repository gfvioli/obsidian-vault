---
id: "ledge-rs From the Ground Up"
aliases:
  - "ledge-rs guide"
  - "ledge-rs for beginners"
  - "Learn ledge-rs"
tags:
  - moc
  - data
  - version-control
type: moc
status: seedling
area: data
project: ledge-rs
created: 2026-12-22
---
# ledge-rs From the Ground Up

**Up:** [[ledge-rs MOC]]

A guided path for someone who knows **nothing** about version control internals, data lakes or distributed systems, ending with "I can read `docs/design/0001-core-data-model.md` and follow it". Each chapter gives the short version and links to a note with the depth. Read in order; each chapter only uses ideas from earlier ones. **Check yourself** questions end each chapter (answers are in the linked notes).

> One running example all the way through: a nightly pipeline, **run 42**, writes `customers.parquet` and `orders.parquet` into a data lake.

---

## Chapter 0: The problem
Companies keep analytics data as files (often [[Parquet]]) in **[[Object Storage]]**: S3, Azure Blob/ADLS, GCS. A bucket is a giant flat map from a *key* (`lake/customers.parquet`) to bytes. Cheap, infinitely large, and dumb: no transactions, no history, no undo. Layers of such data (bronze → silver → gold) make up a [[Lakehouse]].

Now run 42 crashes after writing `customers.parquet` but before `orders.parquet`. Consumers now see new customers with old orders: an **inconsistent lake**. Or run 42 succeeds but has a bug: yesterday's good data is overwritten, and there's no way back.

What we want is what programmers have had for decades with code: work in isolation, review, publish everything at once, go back in time. That's **version control**.

**Check yourself:** Why can't you "rename a folder" atomically on S3? What does a consumer see if a job dies halfway through writing 12 files?

## Chapter 1: Version control in ten minutes
Read [[Git Data Model]]. The key ideas:
- A **commit** is a complete **snapshot** (plus a pointer to its parent commit(s), author, message), not a diff.
- History is a **graph** of commits pointing backwards.
- A **branch** is just a *named pointer* to a commit. Making one copies nothing.
- The **only** thing that ever changes is where a branch points. Everything else is write-once.
- Uncommitted work lives in a **staging area** until committed.

Then [[Three-Way Merge]]: to combine two branches, compare each side with their **merge base** (last common ancestor). Changed on one side → take it. Changed the same way on both → fine. Changed differently → **conflict**.

*Going deeper:* [[Unique Identifiers]] (commit ids vs random ids).

**Check yourself:** Why does a merge need *three* versions, not two? What does `main~2` mean? Why is "moving a branch" the only dangerous operation?

## Chapter 2: Version control for data
Read [[Data Version Control]]. You can't `git clone` 50 TB, and you can't copy data per branch. So: **zero-copy branching**: a branch is metadata pointing at the same physical files; only new writes create new files. ledge-rs versions *files under paths* in a bucket prefix, so many tables change in one atomic commit, whatever their format.

Then [[Write-Audit-Publish]], the reason ledge-rs exists:
```
create branch run-42 → write outputs → commit → checks pass? → merge into main
                                                   └ no → main untouched, branch kept for debugging
```
Consumers only read `main`. A merge makes all of run 42's files appear **at once**, as **one** commit. A failed run never touches `main`.

ledge-rs reimplements the ideas of [[LakeFS]], from its public docs only (why: Chapter 9).

*Going deeper:* [[Apache Iceberg]], [[Delta Lake]] (and its [[Delta Lake Transaction Log|transaction log]]) and [[Apache Hudi]] (table formats that sit *inside* a ledge repo), [[Hive Partitioning]] (how lakes lay out files), [[Row-Level Diff]] (the "audit" step), [[marimo]] (the demo notebook).

**Check yourself:** What does zero-copy branching require of data files? (Hint: they must never change in place.) Why is a merge "publishing"?

## Chapter 3: Naming things by their content
Three ideas that build on each other:
1. **[[Cryptographic Hash Function]]**: any bytes → a short fingerprint (ledge-rs uses BLAKE3). Same input, same fingerprint; any change, unrelated fingerprint.
2. **[[Content-Addressable Storage]]**: store each object *under its own hash*. Identical content is stored once, objects never change (cache forever), and concurrent writers of the same object can't hurt each other.
3. **[[Merkle Tree]]**: a tree where each parent contains its children's hashes. The root hash fingerprints *everything*. Two snapshots with equal roots are equal; diffing skips every subtree whose hash matches; a change only rewrites the path from the leaf to the root.

In ledge-rs, commits and tree nodes are content-addressed (`_ledge/commits/…/<blake3>`). File bytes go to a unique, write-once key instead (`data/<xx>/<ulid>`).

*Going deeper:* [[Canonical Serialization]] (why "the same value" must mean "the same bytes").

**Check yourself:** If a commit id is the hash of the commit, and the commit contains its parent's id, what happens to the id of every later commit if someone edits an old one?

## Chapter 4: Storing a million file paths per commit
Each commit needs a map `path → entry` (where the bytes are, size, checksum…) for possibly millions of paths. Rewriting a million-line list for every commit would be absurd.
- A **[[B-Tree]]** stores a big sorted map in large blocks: a few levels deep, so lookups need a few reads. But its shape depends on the *order* of inserts, so equal contents can produce different trees, which breaks Merkle-style comparison.
- A **[[Prolly Tree]]** fixes that: a key ends a block when *its hash* is below a threshold. Boundaries depend only on the keys, so **the same contents always produce the same tree** (history independence). One insert rewrites ~3 nodes instead of hundreds.

**Check yourself:** Why do fixed-size blocks ("cut every 512 keys") break when you insert one key at the start? Why does history independence matter for diff?

## Chapter 5: Atomic updates without a database
Most systems keep "where does `main` point?" in a database with transactions. ledge-rs keeps it **in the bucket**, so there's nothing else to run. That needs one primitive:
- **[[Compare-and-Swap]]**: "set `main` to `c3` **only if** it's still `c2`". If two merges race, one wins; the other is told, re-reads, recomputes, retries (optimistic concurrency). Same as Kubernetes' `resourceVersion` → `409 Conflict`.
- **[[Conditional Writes]]**: object stores offer exactly this over HTTP. `If-None-Match: *` = create only if absent. `If-Match: <etag>` = replace only if unchanged. S3, Azure and GCS all support it.

*Going deeper:* [[Consistency Models]] (the guarantee all of this rests on), [[Exponential Backoff and Jitter]] (how losers retry), [[Merge Queue]] (when too many merges target `main`), [[S3-Compatible Storage]] (testing it locally), [[object_store]] (the Rust API for it).

**Check yourself:** What is the "lost update" problem? What's the ABA problem, and how does a `seq` counter in each branch state prevent it?

## Chapter 6: Putting it together: what's in the bucket
Read [[ledge-rs Storage Layout]]. You now know every piece:

| In the bucket | Concept |
|---|---|
| `_ledge/refs/branches/main` | the branch pointer: the **only** shared mutable object, updated by CAS |
| `_ledge/commits/<xx>/<id>` | commits, content-addressed |
| `_ledge/nodes/<id>` | prolly-tree nodes, content-addressed |
| `_ledge/staging/<token>/…` | uncommitted changes |
| `data/<xx>/<ulid>` | the actual file bytes, write-once |

Then follow run 42 through [[ledge-rs Write and Commit Protocol]]:
1. `create_branch("run-42")`: one small write.
2. Upload `customers.parquet` and `orders.parquet` to fresh `data/` keys.
3. `commit_files(...)`: add both entries to the tree in one go and CAS the branch to the new commit (the batch fast path, no staging).
4. Checks run (diffs, row diffs, tests).
5. `merge("run-42", "main")`: find the base, apply per-path merge rules, write a merge commit with parents `[main, run-42]`, CAS `main`. If another merge got there first, retry.

If run 42 dies at step 2, `main` never changed. That's the whole promise.

*Going deeper:* [[Multipart Upload]] (big files), [[Property-Based Testing]] (how the lost-write bug was found), [[Golden File Testing]] (how the format stays frozen).

**Check yourself:** Why does a `put` re-read the branch *after* writing its staging record? Why does a commit "rebase" instead of failing when it loses the CAS race?

## Chapter 7: Cleaning up
Deleting a file in a commit doesn't delete bytes: old commits still point at them. When a branch is deleted, its unique data becomes garbage. [[Mark-and-Sweep Garbage Collection]]: list candidates, **mark** everything reachable from every branch and tag, **sweep** the rest after a grace period. The subtle part is doing this *while pipelines keep writing*, which is why the order of steps and the grace period matter.

**Check yourself:** Why must GC list candidates *before* reading the refs? Why aren't tree nodes collected yet?

## Chapter 8: Serving many users safely
Read [[ledge-rs Architecture]]: one Rust core library, and front doors on top (CLI `ledge`, `ledge-server` over HTTP, Python `ledgers`, a Rust client, a web UI). The server is **stateless** (everything is in the bucket), so on [[Kubernetes]] you just add replicas.

Then the security story, in [[ledge-rs Security Model]]:
- **Who are you?** [[OIDC]] tokens (or access keys for service principals).
- **What may you do?** Four roles (reader, writer, maintainer, admin), like [[Kubernetes RBAC]]. `main` is protected: merges only, by maintainers.
- **The catch:** anyone with raw bucket access bypasses ledge. So only ledge's identity may touch the bucket, and ledge makes its own records trustworthy: [[Digital Signature|signed commits]] (forgeries are detectable) and a MAC-chained [[Hash Chain|audit log]] (who moved which branch).

*Going deeper:* [[Rate Limiting]], [[Password Hashing]], [[Immutable Storage]], [[Presigned URL]], [[REST API Design]] and [[OpenAPI]] (the HTTP API), [[Server-Side Rendering]] and [[Session Cookies and CSRF]] (the web UI), [[Prometheus Alerting]], [[SLOs and Error Budgets]] and [[Backup and Restore]] (operating it), [[JSON Schema]], [[Horizontal Pod Autoscaler]] and [[PodDisruptionBudget]] (the Helm chart), [[Bucket Policies]] and [[Envelope Encryption]] (locking the bucket down).

**Check yourself:** Content-addressing already detects *changed* commits; what attack do signatures stop that hashes can't? Why does an unreadable repo return 404 instead of 403?

## Chapter 9: Using it from code
- **Python**: the `ledgers` package is the Rust core compiled into a Python extension with [[PyO3]]. Same code as the CLI, so same behavior.
- **`ledge://` paths**: an [[fsspec]] filesystem, so `pd.read_parquet("ledge://silver/main~1/customers.parquet")` reads yesterday's version.
- **Row diffs**: tables are read into [[Apache Arrow]] and compared row by row: "which customers were added or removed by run 42?"

*Going deeper:* [[Rust Traits]], [[Rust Async and Tokio]], [[Cargo Features]] (to read the Rust code), [[Apache DataFusion]] and [[DuckDB]] (SQL over versioned files), [[Arrow C Data Interface]] (how row diffs reach Polars without copies).

**Check yourself:** Why is reading "a branch" through `ledge://` pinned to one commit while a file is open?

## Chapter 10: Why the project looks the way it does
- [[Open Source Licensing]]: lakeFS moved from Apache-2.0 to the source-available BSL; ledge-rs is `MIT OR Apache-2.0` with a never-relicense pledge and a DCO (not a CLA), so nobody can do the same to it.
- [[Clean-Room Design]]: ledge-rs is written from lakeFS's *public prose docs* only, never its code, and since it's mostly written by AI agents, a tool-enforced "wall" keeps lakeFS source out of every agent's context.
- [[Architecture Decision Record|ADRs and design notes]]: every important choice is written down with its context, alternatives and evidence. Most numbers in this guide come from measured experiments in `docs/verification/`.

- *Going deeper:* [[Conventional Commits]], [[Software Supply Chain Security]] and [[Distroless Images]] (how releases are built, cut and verified).

## Graduation
You're ready for the real thing. In order:
1. `docs/quickstart.md`: run the demo notebook and the web UI (15 min).
2. `docs/adr/README.md`: skim the decision titles.
3. `docs/design/0001-core-data-model.md`: the whole core, now readable.
4. `crates/ledge-rs-core/src/`: `model.rs`, `tree.rs`, `repo.rs`, `store.rs`.

## Glossary
| Term | Meaning |
|---|---|
| ref | a name pointing at a commit (branch or tag) |
| ref expression | `main`, `v1`, `a1b2c3d`, `main~1`, `main^2` |
| entry | what a path points at: address, size, checksum, type, metadata |
| identity | hash of checksum + size + type + metadata; what diff and merge compare |
| staging token | the bucket prefix holding a branch's uncommitted changes |
| seal | freeze the current staging token so a commit can read it |
| CAS | compare-and-swap; also "content-addressable storage" (context!) |
| ETag | version tag of an object, used by `If-Match` |
| generation | 1 + max parent generation; speeds up merge-base search |
| grace period | how long GC waits before deleting unreferenced data |
| protected branch | accepts merges only (`main` by default) |
| principal | an authenticated identity (user or service) |

## References
- ledge-rs, [README](https://github.com/guarapiche-labs/ledge-rs#readme)
- ledge-rs, [Quick start](https://guarapiche-labs.github.io/ledge-rs/latest/quickstart/)
- ledge-rs, [design 0001: Core data model and protocols](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/design/0001-core-data-model.md)
- Pro Git, [Git Internals](https://git-scm.com/book/en/v2/Git-Internals-Plumbing-and-Porcelain)
- DoltHub docs, [Prolly Trees](https://www.dolthub.com/docs/architecture/storage-engine/prolly-tree/)
