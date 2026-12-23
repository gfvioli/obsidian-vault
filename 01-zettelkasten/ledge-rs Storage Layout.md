---
id: "ledge-rs Storage Layout"
aliases:
  - "ledge-rs data model"
  - "_ledge prefix"
  - "ledge-rs entry identity"
  - "FORMAT = 1"
tags:
  - data
  - version-control
  - storage
type: zettel
status: seedling
area: data
project: ledge-rs
created: 2026-12-22
---
# ledge-rs Storage Layout

**Up:** [[ledge-rs MOC]] · [[ledge-rs]]

## What it is
Everything a ledge-rs repository knows lives **as plain objects under one bucket prefix**, next to the data. No database. Understanding this table is understanding most of ledge-rs[^design].

| Key | What | Written with | Mutable? |
|---|---|---|---|
| `_ledge/repo.json` | settings: format, default branch, tree parameters, protected branches | create (written **last** at repo creation) | rarely (CAS) |
| `_ledge/refs/branches/<name>` | `BranchState`: head commit + staging tokens + `seq` | **[[Compare-and-Swap]] only** | **yes** |
| `_ledge/refs/tags/<name>` | `TagState` | create | no |
| `_ledge/commits/<xx>/<id>` | `Commit` JSON, `id = BLAKE3(bytes)` | create | no |
| `_ledge/nodes/<id>` | a [[Prolly Tree]] node (binary), `id = BLAKE3(bytes)` | create | no |
| `_ledge/staging/<token>/<h(path)>` | one uncommitted change per path | overwrite | private to one token |
| `data/<xx>/<ulid>` | the file bytes | write once at a unique key | no |

**Only branch refs are mutable and shared.** Everything else is immutable ([[Content-Addressable Storage|content-addressed]] or uniquely keyed) and safe to cache forever, or private to one staging token. `<xx>` is a 2-hex-digit shard (commits: the id's first byte; data: the first byte of BLAKE3 of the ULID), which spreads keys over 256 prefixes (S3 scales request rates per prefix; a commit-id prefix lookup lists ~1/256 of commits).

## The objects, from the bottom up
- **Entry** (what a path points at): physical `address`, `size`, BLAKE3 `checksum`, `content_type`, `mtime`, user `metadata`.
- **Identity** of an entry = BLAKE3(checksum, size, content_type, metadata). **Address and mtime are excluded** on purpose: re-uploading the same bytes isn't a change, and two branches writing identical bytes to a path "changed it the same way" (no merge conflict). Diff and [[Three-Way Merge|merge]] compare identities.
- **Tree**: a [[Prolly Tree]] of `path → Entry`; its root id identifies the full file listing.
- **Commit**: `parents` (merge: `[dest, source]`), `tree`, `generation`, `message`, `committer`, optional `author`, `time`, `metadata`, optional `signature` ([[Digital Signature]]). Its id is the BLAKE3 of its JSON ([[Git Data Model]]).
- **Branch** = head commit + uncommitted changes: `{commit, staging, sealed[], seq}`. Creating a branch writes **one** small object (zero-copy).

## Directories are just prefixes
There are no directory objects: a directory is any prefix ending in `/` that some path starts with. So no empty directories (as on S3 and in Git), and `cp`/`mv` are **metadata-only** (new entries pointing at the same `data/` address): copying 1 GB takes milliseconds.

## Multi-repo layout (server / catalog)
The server has one storage root (`s3://bucket/ledge`); repository `<name>` lives at `<root>/repos/<name>/`. **The catalog *is* the layout**: listing repositories = listing that prefix. Server state (principals, role bindings) lives in `_ledge-server/`; the audit log in `_ledge/audit/`.

## Format v1 is frozen
From v0.1.0 everything durable above (`repo.json`, commits, nodes, refs, `data/`) is a **frozen contract** (`FORMAT = 1`, ADR 0010)[^adr]. A golden repository fixture is re-read and re-encoded byte-for-byte on every build; a change that breaks it needs `format = 2` and a new ADR, never a regenerated fixture. Staging and GC bookkeeping stay free to evolve.

## Example
A real run (local disk, ids shortened):
```bash
ledge --repo ./lake init
ledge --repo ./lake branch run-42
ledge --repo ./lake put run-42 a.txt out/a.txt
ledge --repo ./lake commit run-42 -m "run 42"
ledge --repo ./lake merge run-42 main
find ./lake -type f | sort
# lake/data/68/01mafjdnfjz4vbt3d4g83rgq2x          ← the bytes of a.txt
# lake/_ledge/commits/63/636882f4…                  ← "run 42"
# lake/_ledge/commits/68/682b04cd…                  ← "Repository created"
# lake/_ledge/commits/a1/a15df8fa…                  ← the merge commit
# lake/_ledge/nodes/190a29a3…  lake/_ledge/nodes/7ce9073b…   ← tree nodes
# lake/_ledge/refs/branches/main  lake/_ledge/refs/branches/run-42
# lake/_ledge/repo.json
# lake/_ledge/staging/01mafjdn…/0e1a2758…          ← a sealed staging record (GC cleans it later)
# lake/.ledge-cas.lock                              ← LocalStore's flock for CAS on local disk

cat lake/_ledge/refs/branches/main
# {"commit":"a15df8fa…","staging":"01mafjdnf5439…","seq":1}
cat lake/_ledge/commits/a1/a15df8fa…
# {"format":1,"parents":["682b04cd…","636882f4…"],"tree":"7ce9073b…","generation":3,
#  "message":"Merge run-42 into main","committer":"ledge-cli","time_ms":…}
cat lake/_ledge/repo.json
# {"format":1,"default_branch":"main","tree":{"leaf_target":512,"inner_target":128},
#  "created_ms":…,"protected_branches":["main"]}
```
Note the merge commit's parents: `[main's old head, run-42's head]`, and `generation` 3 = 1 + max(1, 2).

## Gotchas
- Repository creation writes `repo.json` **last**, so a crash leaves unreachable objects, never a half-visible repo.
- Anyone with raw write access to the bucket can bypass all of this: see [[ledge-rs Security Model]].

## Related
- [[ledge-rs Write and Commit Protocol]]: how these objects get written safely
- [[Object Storage]]
- [[Canonical Serialization]] and [[Golden File Testing]]: how format v1 stays frozen
- [[Unique Identifiers]]: ULIDs for data and staging tokens
- [[Mark-and-Sweep Garbage Collection]]: what can be deleted, and when

## References
[^design]: ledge-rs, [design 0001: Core data model and protocols](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/design/0001-core-data-model.md).
[^adr]: ledge-rs, [ADR 0010: Storage format FORMAT = 1](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/adr/0010-storage-format-v1.md).
- ledge-rs, [design 0006: Filesystem operations](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/design/0006-filesystem-operations.md)
- lakeFS docs, [Versioning internals](https://docs.lakefs.io/concepts/internals/) (the model ledge-rs reinterprets)
