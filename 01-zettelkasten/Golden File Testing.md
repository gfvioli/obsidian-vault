---
id: "Golden File Testing"
aliases:
  - "Golden tests"
  - "Snapshot testing"
  - "Golden fixture"
  - "Backward-compatibility tests"
tags:
  - testing
  - practices
type: zettel
status: seedling
area: tooling
project: ledge-rs
created: 2026-12-22
---
# Golden File Testing

**Up:** [[ledge-rs MOC]]

## What it is
A test that compares output against a **known-good file checked into the repo** (the *golden* file). If the output changes, the test fails and a human decides: bug, or intended change (then update the golden file). Also called snapshot testing (Jest snapshots, Rust's `insta`)[^insta].

## Two flavors
| Flavor | Golden file is… | Updating it means |
|---|---|---|
| **Snapshot** | expected *output* (rendered HTML, CLI text, an OpenAPI document) | "the new output is right", routine |
| **Compatibility fixture** | *data written by an old version* that new versions must still read | **you're breaking existing users**: almost never |

## ledge-rs's format-v1 fixture
`crates/ledge-rs-core/tests/fixtures/format-v1/` is a small real repository written by an early `FORMAT = 1` build: branches, a tag, a multi-level tree, a merge, signed commits with author and metadata, a non-ASCII path, a deletion, uncommitted changes[^adr]. Every build must:
- **behave** the same: open it and produce the same refs, listings, log and diff as `expected.json`, read the same bytes, report `fsck` clean, verify every signature;
- **encode** the same: re-encode every commit, tree node and `repo.json` to the **exact stored bytes**, and every id must equal the hash of those bytes ([[Canonical Serialization]]).

The rule is written into the code comment: if it fails, the change needs `format = 2` and an ADR, **not a regenerated fixture**. Regenerating requires an explicit env var (`LEDGE_REGEN_FORMAT_V1=1`) on an ignored test.

The OpenAPI snapshot (`docs/api/openapi.json`) is the snapshot flavor: API changes show up as a reviewable diff.

## Gotchas
- The danger of golden tests is the reflexive "update snapshots" button. Make updating the compatibility kind deliberately awkward.
- Golden files must be deterministic: no timestamps, random ids or map orders unless fixed (ledge-rs's fixture uses a fixed signing seed).

## Related
- [[Property-Based Testing]]: the other half of how ledge-rs tests its core
- [[Architecture Decision Record]]: a format change needs one
- [[CI-CD]]

## References
[^insta]: insta, [Snapshot testing for Rust](https://insta.rs/).
[^adr]: ledge-rs, [ADR 0010: Storage format FORMAT = 1](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/adr/0010-storage-format-v1.md) and [design 0001: Format stability](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/design/0001-core-data-model.md#format-stability).
- Martin Fowler, [Self-testing code](https://martinfowler.com/bliki/SelfTestingCode.html)
