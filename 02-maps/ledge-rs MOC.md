---
id: "ledge-rs MOC"
aliases:
  - "ledge MOC"
  - "Data versioning MOC"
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
# ledge-rs MOC

**Up:** [[Home]] · [[Data Engineering MOC]]

Everything needed to understand [[ledge-rs]] (Git-style version control for data lakes, in Rust) **from zero**. The concepts come from four different worlds: version control, data engineering, distributed systems / CS, and security. ledge-rs is where they meet.

- **New to all of it?** Read the guide: **[[ledge-rs From the Ground Up]]**. It tells the story in order and links here for depth.
- **Looking something up?** Use the table and sections below.

## Where does X fit?
| Concept | World | One line | Analogy to what I know |
|---|---|---|---|
| [[Object Storage]] | cloud | flat key → bytes store (S3, ADLS, GCS) | where [[Terraform State]] lives |
| [[Parquet]] / [[Apache Arrow]] | data | files on disk / tables in memory | the things ledge versions / diffs |
| [[Git Data Model]] | version control | snapshots, commits, refs, a DAG | `git log --graph` |
| [[Three-Way Merge]] | version control | combine branches using their common ancestor | a PR merge |
| [[Data Version Control]] | data | Git ideas over a data lake, zero-copy | [[LakeFS]], Delta time travel |
| [[Write-Audit-Publish]] | data | write to a branch, check, merge to publish | a PR with CI, for data |
| [[Cryptographic Hash Function]] | CS | bytes → fixed fingerprint (BLAKE3) | `sha256:` image digests |
| [[Content-Addressable Storage]] | CS | store things under their hash | [[Container Image]] layers |
| [[Merkle Tree]] | CS | tree of hashes: equal roots = equal trees | Git trees |
| [[B-Tree]] | CS | sorted map in big blocks | a database index |
| [[Prolly Tree]] | CS | B-tree with hash-chosen boundaries → history-independent | Dolt's storage |
| [[Compare-and-Swap]] | distributed systems | "update only if still A" | k8s `resourceVersion` → 409 |
| [[Conditional Writes]] | cloud | CAS over HTTP (`If-Match`, `If-None-Match`) | Terraform S3 `use_lockfile` |
| [[Mark-and-Sweep Garbage Collection]] | CS | delete what nothing reachable references | `docker image prune`, but safe under concurrency |
| [[Digital Signature]] | security | prove who produced the bytes (Ed25519) | signed Git commits, TLS certs |
| [[Hash Chain]] | security | each record includes the previous hash (+ MAC) | Git history, CT logs |
| [[OIDC]] | security | who is calling, via signed tokens | [[Workload Identity]] |
| [[PyO3]] | tooling | Rust → Python extension modules | how [[Polars]] ships |
| [[fsspec]] | tooling | one Python file API for many backends | `s3://` in pandas |
| [[Clean-Room Design]] | legal | reimplement from docs, never from code | — |
| [[Open Source Licensing]] | legal | permissive vs copyleft vs source-available; DCO vs CLA | — |
| [[Architecture Decision Record]] | practice | one decision, its context, frozen | — |
| [[Consistency Models]] | distributed systems | what a read may return after a write | DNS = eventual |
| [[Exponential Backoff and Jitter]] | distributed systems | retry slower and at random times | controller requeue |
| [[Canonical Serialization]] | CS | same value → same bytes (needed to hash/sign) | — |
| [[Unique Identifiers]] | CS | UUID, ULID, content hashes | — |
| [[Multipart Upload]] / [[Presigned URL]] | cloud | big uploads in parts / temporary signed access | S3 console uploads, SAS tokens |
| [[Immutable Storage]] | cloud / security | WORM: S3 Object Lock, Azure immutability | backup vaults |
| [[object_store]] | tooling | one Rust API over S3/Azure/GCS/local | fsspec, for Rust |
| [[Row-Level Diff]] | data | which rows changed between versions | `git diff`, for tables |
| [[Apache Iceberg]] / [[DuckDB]] / [[Apache DataFusion]] | data | table format / embedded OLAP / Rust SQL engine | [[Delta Lake]] / SQLite / [[Polars]] |
| [[Rate Limiting]] / [[Password Hashing]] | security | 429 + token buckets / Argon2id | API gateway limits |
| [[Software Supply Chain Security]] / [[Conventional Commits]] | practice | SBOM, provenance, trusted publishing / release automation | image digests, changelogs |
| [[Rust Traits]] / [[Rust Async and Tokio]] / [[Cargo Features]] | Rust | interfaces / async I/O / compile-time switches | Python Protocols / asyncio / extras |
| [[Merge Queue]] | version control | line up merges into a hot branch | GitHub merge queue |
| [[Hive Partitioning]] | data | `column=value/` directories | Spark/Polars partition pruning |
| [[Apache Hudi]] | data | upsert-heavy table format (CoW vs MoR) | [[Delta Lake]] |
| [[S3-Compatible Storage]] | cloud | RustFS, MinIO, Azurite: local/CI stores | LocalStack |
| [[Distroless Images]] | containers | images with only the app (no shell) | `FROM scratch`, almost |
| [[marimo]] | tooling | reactive notebooks stored as `.py` | Jupyter, Git-friendly |
| [[REST API Design]] / [[OpenAPI]] | networking | resources, problem+json, cursors, Range / a machine-readable API contract | GitHub's REST API |
| [[Server-Side Rendering]] / [[Session Cookies and CSRF]] | web | HTML built on the server, no JS / logged-in browsers and forged requests | classic web apps |
| [[JSON Schema]] | config | validate structure of JSON/YAML (Helm values) | CRD schemas |
| [[Prometheus Alerting]] | observability | PromQL rules → Alertmanager | kube-prometheus-stack |
| [[Backup and Restore]] | operations | RPO/RTO, consistent copies of a live lake | Velero, for buckets |
| [[Change Data Capture]] | data | stream of row changes from a DB | Debezium, Delta CDF |
| [[Horizontal Pod Autoscaler]] / [[PodDisruptionBudget]] | k8s | scale replicas on a metric / keep N pods during drains | the ledge chart's `autoscaling` / `podDisruptionBudget` |
| [[SLOs and Error Budgets]] | observability | reliability targets and burn-rate alerts | SRE book |
| [[Bucket Policies]] / [[Envelope Encryption]] | security | explicit-deny resource policies, SCPs / KMS data keys, a second gate | [[Cloud IAM]] |
| [[Arrow C Data Interface]] | data | zero-copy Arrow between libraries (PyCapsule) | Polars ↔ pyarrow |
| [[Delta Lake Transaction Log]] | data | `_delta_log/N.json` add/remove actions, put-if-absent commits | ledge's commit + CAS |
| [[Property-Based Testing]] / [[Golden File Testing]] | practice | random inputs vs a property / compare against a frozen file | Hypothesis / snapshot tests |

## Learning path (prerequisites first)
1. **The problem**: [[Object Storage]] → [[Lakehouse]] → [[Parquet]]
2. **Version control**: [[Git Data Model]] → [[Three-Way Merge]]
3. **Versioning data**: [[Data Version Control]] → [[Write-Audit-Publish]] → [[LakeFS]]
4. **Naming by content**: [[Cryptographic Hash Function]] → [[Content-Addressable Storage]] → [[Merkle Tree]]
5. **Big sorted maps**: [[B-Tree]] → [[Prolly Tree]]
6. **Atomicity without a database**: [[Compare-and-Swap]] → [[Conditional Writes]]
7. **ledge-rs itself**: [[ledge-rs Storage Layout]] → [[ledge-rs Write and Commit Protocol]] → [[Mark-and-Sweep Garbage Collection]]
8. **Serving it safely**: [[ledge-rs Architecture]] → [[OIDC]] → [[Kubernetes RBAC]] → [[Digital Signature]] → [[Hash Chain]] → [[ledge-rs Security Model]]
9. **Using it from code**: [[PyO3]] → [[fsspec]] → [[Apache Arrow]]
10. **Why the project looks like this**: [[Open Source Licensing]] → [[Clean-Room Design]] → [[Architecture Decision Record]]

## Going deeper (second pass)
After the learning path, these fill in the details the core notes gloss over:
- **Storage mechanics**: [[Consistency Models]] (why LIST must be strong) · [[Multipart Upload]] · [[Presigned URL]] · [[Immutable Storage]] · [[object_store]]
- **Correctness under concurrency**: [[Exponential Backoff and Jitter]] · [[Canonical Serialization]] · [[Unique Identifiers]]
- **Testing it**: [[Property-Based Testing]] · [[Golden File Testing]]
- **Serving it**: [[Rate Limiting]] · [[Password Hashing]]
- **Data around it**: [[Row-Level Diff]] · [[Apache DataFusion]] · [[DuckDB]] · [[Apache Iceberg]]
- **Reading the Rust code**: [[Rust Traits]] · [[Rust Async and Tokio]] · [[Cargo Features]] · [[Rust Toolchain]]
- **Shipping it**: [[Conventional Commits]] · [[Software Supply Chain Security]] · [[Distroless Images]]
- **Scaling it**: [[Merge Queue]] (hot-branch merges, v0.2) · [[Hive Partitioning]] (huge flat directories)
- **Running it locally**: [[S3-Compatible Storage]] (RustFS, Azurite) · [[marimo]] (the demo notebook)
- **More table formats**: [[Apache Hudi]] · [[Change Data Capture]]
- **The HTTP surface**: [[REST API Design]] · [[OpenAPI]] · [[Server-Side Rendering]] · [[Session Cookies and CSRF]]
- **Operating it**: [[JSON Schema]] (Helm values) · [[Prometheus Alerting]] · [[SLOs and Error Budgets]] · [[Backup and Restore]] · [[Horizontal Pod Autoscaler]] · [[PodDisruptionBudget]]
- **Locking the bucket down**: [[Bucket Policies]] · [[Envelope Encryption]] · [[Key Rotation]]
- **General ops notes with a ledge-rs example inside**: [[Kubernetes Probes]] · [[Graceful Shutdown]] · [[Structured Logging]] · [[Idempotency]] · [[Git Hooks]] · [[Topology Spread Constraints]]
- **Inside the formats**: [[Delta Lake Transaction Log]] · [[Arrow C Data Interface]]

## ledge-rs itself
- [[ledge-rs]]: the project note (status, roadmap, dev loop)
- [[ledge-rs Architecture]]: crates, front doors, stateless server
- [[ledge-rs Storage Layout]]: what's in the bucket, entry identity, format v1
- [[ledge-rs Write and Commit Protocol]]: staging tokens, seal/build/publish, `commit_changes`, merge retries
- [[ledge-rs Security Model]]: one storage identity, 5 layers, RBAC

## Neighbors elsewhere in the vault
- Platform: [[Kubernetes]], [[Helm]], [[Workload Identity]], [[Prometheus]], [[Grafana]]
- Data stack: [[Delta Lake]], [[Polars]], [[Dagster]], [[dagster-delta]]
- Tooling: [[Rust Toolchain]], [[uv]], [[mise]], [[GitHub Actions]]
- Agents (ledge-rs is mostly agent-written): [[pi]], [[Claude Code]], [[Agent Security]]

## Open questions
- [ ] How do Delta Lake and Iceberg commits interact with a ledge merge (two layers of versioning)?
- [ ] When is the S3 gateway worth its cost vs `ledge://` + embedded clients?
- [ ] How would a Dagster IO manager map runs → branches (one branch per run vs per asset)?

## References
- ledge-rs, [README](https://github.com/guarapiche-labs/ledge-rs#readme) and [documentation site](https://guarapiche-labs.github.io/ledge-rs/)
- ledge-rs, [design 0001: Core data model and protocols](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/design/0001-core-data-model.md)
- lakeFS docs, [Versioning internals](https://docs.lakefs.io/concepts/internals/)
- DoltHub docs, [Prolly Trees](https://www.dolthub.com/docs/architecture/storage-engine/prolly-tree/)
