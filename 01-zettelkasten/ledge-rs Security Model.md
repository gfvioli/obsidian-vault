---
id: "ledge-rs Security Model"
aliases:
  - "ledge-rs storage protection"
  - "ledge-rs RBAC"
  - "ledge-rs roles"
  - "ledge fsck"
tags:
  - security
  - data
type: zettel
status: seedling
area: security
project: ledge-rs
created: 2026-12-22
---
# ledge-rs Security Model

**Up:** [[ledge-rs MOC]] · [[ledge-rs]] · [[Security MOC]]

## The core problem
ledge-rs enforces *who may do what* **through ledge**. But everything it stores is ordinary objects in a bucket. Anyone with raw write access to that bucket (a storage admin, a mis-scoped pipeline role, a leaked key) bypasses ledge entirely and can delete data, **write a valid but fake history** (content-addressing protects against *changes*, not against *new* forgeries), or make themselves admin[^protect].

## The principle: one identity talks to storage
People and pipelines authenticate **to ledge** ([[OIDC]], service principals). **Towards the bucket only ledge's own [[Workload Identity]] exists.** Consequence: cloud audit logs only ever show "ledge did it", so ledge must record *who* itself, and those records must be tamper-evident.

## Five layers
| Layer | Defends against | How |
|---|---|---|
| 1. **Isolation** | other identities touching the bucket | bucket policy with explicit Deny for everyone but ledge (+ break-glass), customer-managed KMS key, SCPs; isolation levels: dedicated account → bucket/container → prefix |
| 2. **Immutability** | even admins deleting | S3 Object Lock / Azure immutable storage on write-once prefixes (planned); versioning for mutable refs |
| 3. **Detection** | silent corruption | `ledge fsck`: re-hash commits and nodes, check every data object exists (optionally re-hash bytes), refs point at real commits |
| 4. **Attribution** | forged history / fake admins | [[Digital Signature|signed commits]] (Ed25519), MACs on principal and role-binding records, a MAC-chained [[Hash Chain|audit log]] |
| 5. **Recovery** | account compromise | cross-account replication, backup/restore runbook |

## Authorization (RBAC)
Four fixed, ordered roles (ADR 0008)[^rbac].
| Role | Can |
|---|---|
| `reader` | list, read, log, diff, web UI + SQL |
| `writer` | change **unprotected** branches: put, commit, merge into them; create branches/tags |
| `maintainer` | the same on **protected** branches (e.g. merge into `main`), reset --hard, delete tags |
| `admin` | repo settings, GC, delete repo; global admins manage principals and bindings |

- A **binding** = role + subject (user, OIDC group, service principal) + scope (`*` or a repo-name glob like `bronze-*`). Highest matching role wins; **no deny rules**.
- A repo you can't read answers **404**, not 403, so names don't leak.
- **Branch protection** (a core rule: protected branches accept merges only; `main` protected by default) is separate from RBAC (*who* may merge into it). Same split as GitHub branch protection vs repo permissions.
- Every route declares its action; a test fails if a route has none.

## Other hardening
- Request limits: failed-auth limits per IP, per-principal rate limits, body sizes; clients retry `429` after `Retry-After`.
- Access-key secrets stored as Argon2id hashes; the bootstrap admin comes from env vars.
- Supply chain: releases with SBOM and SLSA provenance, permissive-only dependencies (`cargo deny`), CodeQL.

## Gotchas
- Embedded clients (CLI/Python directly on the bucket) are governed by **bucket IAM only**, not RBAC. With the full model, only the server should have bucket access.
- Without the integrity secret the storage audit sink is off (loud warning + metric).
- `--auth none` = everyone is admin. Never in shared environments.

## Related
- [[Kubernetes RBAC]]: same role-binding shape
- [[Cloud IAM]]
- [[Zero Trust]]
- [[Secrets Management]]: signing key and integrity secret live outside the bucket
- [[Rate Limiting]] · [[Password Hashing]] · [[Immutable Storage]] · [[Software Supply Chain Security]]

## References
[^protect]: ledge-rs, [design 0004: Protecting the storage](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/design/0004-storage-protection.md) (Dec 2026).
[^rbac]: ledge-rs, [ADR 0008: Four fixed roles, bound at global or repository scope](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/adr/0008-rbac-roles-and-scopes.md).
- ledge-rs docs, [Securing the storage](https://guarapiche-labs.github.io/ledge-rs/latest/securing-storage/)
- ledge-rs, [design 0012: Audit log](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/design/0012-audit-log.md)
- AWS, [S3 Object Lock](https://docs.aws.amazon.com/AmazonS3/latest/userguide/object-lock.html)
