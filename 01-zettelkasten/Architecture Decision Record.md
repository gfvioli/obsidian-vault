---
id: "Architecture Decision Record"
aliases:
  - ADR
  - ADRs
  - "Design note"
  - "Design doc"
tags:
  - practices
type: zettel
status: seedling
area: tooling
project: ledge-rs
created: 2026-12-22
---
# Architecture Decision Record

**Up:** [[ledge-rs MOC]] · [[DevOps MOC]]

## What it is
A short document that records **one significant decision**: the context at the time, what was decided, the alternatives, and the consequences. Popularized by Michael Nygard in 2011[^nygard]. They're numbered, kept in the repo, and **not edited after acceptance**: if the decision changes, a new ADR supersedes the old one. Together they're the project's "why" history.

## Template (Nygard style)
```markdown
# 0004: Refs and metadata in object storage via conditional writes
- Status: Proposed | Accepted | Superseded by NNNN | Rejected
## Context      (forces at play, at the time)
## Decision     (what we do)
## Alternatives considered
## Consequences (what becomes easier / harder)
```

## ADRs vs design notes (as ledge-rs uses them)
| | ADR (`docs/adr/`) | Design note (`docs/design/`) |
|---|---|---|
| Describes | **one decision as it was made** | **how a topic works now** |
| Edited later? | never (amend or supersede) | yes, kept current |
| Example | 0004: no database, conditional writes | 0001: core data model and protocols |
ledge-rs design notes also carry a mandatory **Sources** section: the [[Clean-Room Design|clean-room]] evidence trail[^ledge].

## How to read a repo with ADRs (newbie tip)
1. Read the ADR **index** table: titles alone tell you the big constraints.
2. Read the few that shape everything (for ledge-rs: 0004 storage, 0010 format freeze, 0002 clean room).
3. Then read design notes for mechanics, code last.

## Gotchas
- An ADR that's edited after the fact loses its value as a record. ledge-rs automates status changes (a workflow marks ADRs accepted on approval) and uses amendments for clarifications.
- Too many trivial ADRs = noise. Record decisions that are hard to reverse.

## Related
- [[Infrastructure as Code]]: decisions about infra deserve ADRs too
- [[AGENTS.md Format]]: another "context for future readers (and agents)" document
- [[ledge-rs]]

## References
[^nygard]: Michael Nygard, [Documenting Architecture Decisions](https://cognitect.com/blog/2011/11/15/documenting-architecture-decisions) (Nov 2011).
[^ledge]: ledge-rs, [ADR index](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/adr/README.md) and [design notes index](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/design/README.md).
- [adr.github.io](https://adr.github.io/)
