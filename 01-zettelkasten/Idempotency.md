---
id: Idempotency
aliases:
  - Idempotent
  - "Idempotency key"
  - At-least-once
  - Exactly-once
tags:
  - cs
  - concurrency
  - networking
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-22
---
# Idempotency

**Up:** [[DevOps MOC]]

## What it is
An operation is **idempotent** if doing it twice has the same effect as doing it once. `x = 5` is idempotent; `x += 5` isn't. It's what makes **retries safe**, and in distributed systems you always retry eventually, because a timeout doesn't tell you whether the request was executed.

```
client ──request──► server (executes) ──response lost──✕
client: "did it happen?"  → retry. Safe only if the operation is idempotent.
```

## Where you meet it
| Place | Idempotent? |
|---|---|
| HTTP `GET`, `PUT`, `DELETE` | defined as idempotent (RFC 9110)[^rfc] |
| HTTP `POST` | not by default → use an **idempotency key** |
| `kubectl apply`, [[Terraform]], [[Ansible]] | designed to be (declare desired state) |
| [[Reconciliation Loop]] | idempotent by construction |
| message queues with at-least-once delivery | consumers must be idempotent |

## Making non-idempotent things safe
- **Idempotency keys**: the client sends a unique key; the server stores the first result under it and returns that result for repeats (Stripe's API is the textbook example)[^stripe].
- **Conditional writes**: "create only if absent", "update only if version is still V" ([[Conditional Writes]]): a retry of an already-applied write fails harmlessly.
- **Natural keys / content addressing**: writing the same content to the same hash-named key twice is a no-op ([[Content-Addressable Storage]]).
- **Declarative operations**: "ensure X exists" instead of "create X".

## Examples from ledge-rs (where it fits)
- Writing an already-committed staging record again changes nothing: its identity is equal, so the tree doesn't change.
- `delete_prefix` on an empty prefix deletes 0 paths, not an error: "idempotent, which suits pipelines".
- A zero-copy import retried after a ref conflict produces identical entries.
- `429` always means "not executed", so even a `POST` is safe to retry ([[Rate Limiting]]).

## Gotchas
- "Exactly-once" delivery is really at-least-once delivery + idempotent processing.
- Idempotent ≠ safe: `DELETE` is idempotent but certainly changes state.
- Store idempotency keys long enough to cover the client's retry window.

## Related
- [[Exponential Backoff and Jitter]]
- [[Reconciliation Loop]]
- [[REST API Design]]
- [[Infrastructure as Code]]

## References
[^rfc]: IETF, [RFC 9110 §9.2.2: Idempotent Methods](https://www.rfc-editor.org/rfc/rfc9110#name-idempotent-methods).
[^stripe]: Stripe docs, [Idempotent requests](https://docs.stripe.com/api/idempotent_requests).
- AWS Builders' Library, [Making retries safe with idempotent APIs](https://aws.amazon.com/builders-library/making-retries-safe-with-idempotent-APIs/)
