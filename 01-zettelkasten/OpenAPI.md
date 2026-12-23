---
id: OpenAPI
aliases:
  - "OpenAPI Specification"
  - OAS
  - Swagger
  - utoipa
  - "API contract"
tags:
  - protocol
  - networking
type: zettel
status: seedling
area: devops
project: ledge-rs
created: 2026-12-22
---
# OpenAPI

**Up:** [[ledge-rs MOC]] · [[Networking MOC]]

## What it is
A **machine-readable description of an HTTP API**: every path, method, parameter, request body, response and error schema, in one JSON/YAML document. It's language-neutral, so the same document drives docs, client generators, mock servers, validators and API gateways[^oas]. Formerly called Swagger (the tools kept that name: Swagger UI, Swagger Editor). Current major version: 3.1, which aligns schemas with [[JSON Schema]].

```yaml
paths:
  /repos/{repo}/branches:
    post:
      requestBody: { content: { application/json: { schema: { $ref: '#/components/schemas/CreateBranch' } } } }
      responses:
        '201': { description: created }
        '409': { content: { application/problem+json: { schema: { $ref: '#/components/schemas/Problem' } } } }
```

## Design-first vs code-first
| | Design-first | Code-first |
|---|---|---|
| Source of truth | a hand-written YAML spec | annotations/types in the server code |
| Good for | public APIs designed before coding, multiple implementations | keeping docs in sync with one implementation |
| Risk | the code drifts from the spec | the spec mirrors whatever the code does, even mistakes |

## In ledge-rs: code-first, with drift guards
- Generated from Rust types with **utoipa**, served unauthenticated at `GET /api/v1/openapi.json`[^ledge].
- **Can't drift**: a test deserializes *real* server responses into the documented types with `deny_unknown_fields`, so an undocumented field fails the build.
- **Changes are visible**: the document is compared with a committed snapshot (`docs/api/openapi.json`), so every API change shows up as a reviewable diff ([[Golden File Testing]]).
- Errors use one `Problem` schema (RFC 9457) with the error slugs as an enum ([[REST API Design]]).

A clean-room aside: ledge-rs's future lakeFS-compatible REST subset must be built from lakeFS's **prose** docs only. lakeFS's OpenAPI files and the pages generated from them are explicitly forbidden sources ([[Clean-Room Design]]).

## Example
```bash
curl -s localhost:8080/api/v1/openapi.json | jq '.paths | keys | length'
npx @openapitools/openapi-generator-cli generate -i openapi.json -g python -o client/   # generate a client
```

## Gotchas
- Generated clients are only as good as the spec: name your schemas and operation ids, or you get `InlineResponse2001`.
- 3.0 → 3.1 changed schema semantics (nullable, examples); check what your tooling supports.

## Related
- [[REST API Design]]
- [[HTTP]]
- [[JSON Schema]]

## References
[^oas]: OpenAPI Initiative, [What is OpenAPI?](https://openapis.org/what-is-openapi/).
[^ledge]: ledge-rs, [design 0002: HTTP API](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/design/0002-service.md) and [`crates/ledge-rs-server/src/openapi.rs`](https://github.com/guarapiche-labs/ledge-rs/blob/main/crates/ledge-rs-server/src/openapi.rs).
- OpenAPI Initiative, [OpenAPI Specification v3.1.0](https://spec.openapis.org/oas/v3.1.0.html)
- utoipa, [docs.rs](https://docs.rs/utoipa/latest/utoipa/)
