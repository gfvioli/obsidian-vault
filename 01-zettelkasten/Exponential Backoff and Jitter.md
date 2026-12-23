---
id: "Exponential Backoff and Jitter"
aliases:
  - Backoff
  - Jitter
  - "Retry with backoff"
  - "Thundering herd"
  - Livelock
tags:
  - cs
  - concurrency
  - networking
type: zettel
status: seedling
area: devops
project: ledge-rs
created: 2026-12-22
---
# Exponential Backoff and Jitter

**Up:** [[ledge-rs MOC]] · [[DevOps MOC]]

## What it is
How to **retry** after a conflict or a temporary failure without making things worse:
- **Exponential backoff**: wait longer after each failed attempt (5 ms, 10 ms, 20 ms, 40 ms… up to a cap).
- **Jitter**: randomize each wait, so clients that failed together don't retry together.

```
sleep = random_between(0, min(cap, base * 2^attempt))     # "full jitter"
```
AWS's analysis found that jittered backoff (e.g. "full jitter") completes contended work with far fewer calls than un-jittered backoff[^aws].

## Why both parts matter
| Without… | What happens |
|---|---|
| backoff | clients hammer an overloaded service: a **retry storm** |
| jitter | everyone backs off by the same amounts and collides again in lockstep: a **thundering herd** |
| a cap / max attempts | one unlucky client waits forever |

**Livelock** is the cousin: everyone keeps working and retrying, but each attempt invalidates the others, so nobody finishes. Backoff reduces it; changing the protocol (ledge-rs's commit *rebase*) removes it.

## In ledge-rs
- **Merges into a hot branch**: when the [[Compare-and-Swap]] on `main` fails, wait a jittered exponential backoff from **5 ms to 500 ms, up to 64 attempts**, and recompute. 32 simultaneous merges into `main` all landed (163 retries in total)[^design].
- **`commit_changes`** (batch commits) retries the same way.
- **HTTP 429** from the server: clients retry up to 3 times, waiting the server's `Retry-After` (capped at 30 s) **plus jitter** ([[Rate Limiting]])[^limits].

## Example
```python
import random, time
for attempt in range(64):
    if try_cas():
        break
    time.sleep(random.uniform(0, min(0.5, 0.005 * 2**attempt)))
else:
    raise TimeoutError("gave up")
```

## Gotchas
- Only retry **idempotent** operations, or ones known not to have executed (a 429 means "not executed", so retrying a POST is safe).
- Retries multiply across layers (client × SDK × proxy). Retry in one place.

## Related
- [[Idempotency]]: what makes retries safe
- [[Compare-and-Swap]]
- [[Rate Limiting]]
- [[Reconciliation Loop]]: controllers requeue with backoff too
- [[Load Balancer]]
- [[Merge Queue]]: the structural fix when backoff isn't enough

## References
[^aws]: AWS Architecture Blog, [Exponential Backoff And Jitter](https://aws.amazon.com/blogs/architecture/exponential-backoff-and-jitter/) (Marc Brooker, 2015).
[^design]: ledge-rs, [design 0001: Merge](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/design/0001-core-data-model.md#merge).
[^limits]: ledge-rs, [design 0014: Request limits](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/design/0014-request-limits.md).
- Google SRE book, [Handling Overload](https://sre.google/sre-book/handling-overload/)
