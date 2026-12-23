---
id: "REST API Design"
aliases:
  - REST
  - "HTTP API design"
  - "Problem Details"
  - "RFC 9457"
  - "Cursor pagination"
  - "Range requests"
tags:
  - networking
  - protocol
type: zettel
status: seedling
area: devops
project: ledge-rs
created: 2026-12-22
---
# REST API Design

**Up:** [[Networking MOC]] · [[ledge-rs MOC]]

## What it is
The conventions that make an [[HTTP]] API predictable: **resources** named by URLs, **methods** with known semantics, meaningful **status codes**, and consistent errors and pagination. (Strict REST has more theory; in practice "REST API" means "resource-oriented JSON over HTTP".)

## The core conventions
| Concern | Convention |
|---|---|
| Resources | nouns, nested by ownership: `/repos/{repo}/branches/{branch}` |
| Methods | `GET` read (safe), `PUT` replace (idempotent), `DELETE` (idempotent), `POST` create / actions (not idempotent) |
| Status | `201` created, `204` no content, `404` missing, `409` conflict, `422` invalid input, `429` slow down, `503` retry later |
| Errors | one machine-readable format: RFC 9457 **Problem Details** (`application/problem+json`)[^problem] |
| Big lists | **cursor pagination**: `?after=<last key>&limit=100`, response carries `next` |
| Big objects | stream the body; support **Range** requests |

## Problem Details (RFC 9457)
```json
{ "type": "https://…/errors#merge-conflict", "title": "merge-conflict", "status": 409,
  "detail": "merge conflict on 1 path(s): f", "paths": ["f"] }
```
Clients branch on a **stable** field (ledge-rs: the `title` slug), never on the human `detail` text. Extra members (`paths`) carry specifics.

## Cursor vs offset pagination
`?offset=1000` gets slower and skips/duplicates items when the list changes between pages. `?after=<key>` resumes from a position in a sorted order: cheap on a sorted index (a [[B-Tree]] / [[Prolly Tree]] seek) and stable under concurrent inserts.

## Range requests
`Range: bytes=1000-1999` → `206 Partial Content`; beyond the end → `416` with `Content-Range: bytes */<size>`[^range]. **`If-Range: <etag>`** says "give me the range only if the object is still this version, otherwise the whole thing": essential when reading Parquet footers and row groups in pieces ([[fsspec]]).

## How ledge-rs applies it[^ledge]
- **Git vocabulary, REST shape**: each endpoint is named after the git operation it performs (`git branch` → `POST /repos/{repo}/branches`, `git log` → `GET /repos/{repo}/refs/{ref}/log?limit=&after=`, `git cat-file` → `GET …/refs/{ref}/objects/{*path}`). It's not git's wire protocol.
- Ref expressions in URLs are URL-encoded (`main~2`).
- A missing repo and one you can't read both return **404**, so names don't leak.
- Every error slug is documented with "what to do" (`docs/errors.md`), and `429`/`503` carry `Retry-After`.
- Described by an [[OpenAPI]] document.

## Gotchas
- `POST` retries can duplicate work; make actions idempotent where possible, or say which errors mean "not executed" (ledge: 429 always does).
- Don't put secrets or tokens in URLs (they end up in logs).

## Related
- [[HTTP]]
- [[OpenAPI]]
- [[Rate Limiting]]
- [[Reverse Proxy]]

## References
[^problem]: IETF, [RFC 9457: Problem Details for HTTP APIs](https://www.rfc-editor.org/rfc/rfc9457).
[^range]: IETF, [RFC 9110 §14: Range Requests](https://www.rfc-editor.org/rfc/rfc9110#name-range-requests).
[^ledge]: ledge-rs, [design 0002: HTTP API](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/design/0002-service.md) and [API errors](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/errors.md).
- Google, [API Improvement Proposals (AIP)](https://google.aip.dev/)
- GitHub, [REST API docs: pagination](https://docs.github.com/en/rest/using-the-rest-api/using-pagination-in-the-rest-api)
