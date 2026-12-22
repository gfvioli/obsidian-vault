---
id: "Clean-Room Design"
aliases:
  - "Clean room"
  - "Clean-room wall"
  - "Chinese wall technique"
tags:
  - legal
  - security
type: zettel
status: seedling
area: tooling
project: ledge-rs
created: 2026-12-22
---
# Clean-Room Design

**Up:** [[ledge-rs MOC]]

## What it is
Re-implementing something **from its specification or behavior only**, by people who never saw the original's code. Its value is as evidence of **independent creation**, the classic defense against copyright infringement[^wiki]. The textbook case: Phoenix Technologies' clean-room IBM PC BIOS (1984), which let clone makers ship IBM-compatible PCs.

Classic setup: one team reads the original and writes a *spec*; a separate team, walled off, implements from the spec.

## Why ledge-rs needs one
- lakeFS moved from Apache-2.0 to the **Business Source License 1.1** starting with 1.87.0 (see [[Open Source Licensing]])[^lakefs].
- The lakeFS README says Treeverse considers sharing its source with an AI agent a license violation.
- ledge-rs is written mostly **by AI agents**, and an agent can't "unsee" what entered its context.
So the rule is absolute: **no lakeFS source, from any version, ever enters an agent's context**[^wall].

## The rules (CLEAN_ROOM.md)
| Allowed | Forbidden |
|---|---|
| public prose docs (docs.lakefs.io, lakefs.io) | source code of any version, any form (clones, GitHub blob/diff views, archives, Go module caches) |
| README and LICENSE files | client SDK packages (and installing them) |
| issue / PR *conversations*, release notes | PR *diffs*, OpenAPI spec files and pages generated from them |
| third-party integrations that bundle no Treeverse code | running any lakeFS release, of any version |

Plus: every design note lists the public pages its behavior came from (a "Sources" section and a checkbox "I did not consult lakeFS source"), and "lakeFS-compatible" is used only as a description, never as branding.

## Enforced by tooling, not just policy
One rule engine (`tools/clean-room/wall.py`) with adapters in five places: the [[pi]] extension, [[Claude Code]] hooks, Antigravity hooks, git hooks, and CI. It blocks tool calls that would reach lakeFS source, redacts tool output that *is* source, and refuses pasted source. A "wall lock" prevents agents from weakening the wall without Gian's signed override.

## Gotchas
- Older lakeFS releases are Apache-2.0, so copying them would probably be legal; ledge-rs forbids it anyway, because the point is demonstrably independent work.
- Ideas, algorithms and behavior aren't protected by copyright; *code* is. That's why reading the prose docs is fine.
- Not legal advice: the project itself says the policy should get a lawyer's review.

## Related
- [[Open Source Licensing]]
- [[Agent Security]]: the wall is a guardrail on what agents may read
- [[Agent Harness]]: where the wall's hooks plug in
- [[LakeFS]]

## References
[^wiki]: Wikipedia, [Clean-room design](https://en.wikipedia.org/wiki/Clean-room_design).
[^lakefs]: treeverse/lakeFS, [license change pull request #10536 (conversation)](https://github.com/treeverse/lakeFS/pull/10536).
[^wall]: ledge-rs, [CLEAN_ROOM.md](https://github.com/guarapiche-labs/ledge-rs/blob/main/CLEAN_ROOM.md) and [ADR 0002](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/adr/0002-clean-room-wall.md).
- ledge-rs, [design 0015: The wall lock](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/design/0015-wall-lock.md)
