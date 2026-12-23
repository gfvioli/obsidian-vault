---
id: "Rate Limiting"
aliases:
  - "Token bucket"
  - GCRA
  - "HTTP 429"
  - Retry-After
  - "Request limits"
tags:
  - security
  - networking
type: zettel
status: seedling
area: security
project: ledge-rs
created: 2026-12-22
---
# Rate Limiting

**Up:** [[Security MOC]] · [[ledge-rs MOC]]

## What it is
Capping **how much work one client can make a server do**, so a buggy or malicious caller can't starve everyone else (or exhaust memory). Over the limit, the server answers **`429 Too Many Requests`**, usually with a **`Retry-After`** header saying when to try again[^429].

## The token bucket
The standard algorithm: each client has a bucket of tokens that refills at a steady **rate** up to a maximum **burst**. A request takes a token; an empty bucket means 429.
- `rate` = sustained requests per second; `burst` = how many can arrive at once.
- **GCRA** (generic cell rate algorithm) is an equivalent formulation that stores just one timestamp per key ("theoretical arrival time"), so it's cheap in memory.

## In ledge-rs (design 0014)[^ledge]
| Limit | Keyed by | Default | Why |
|---|---|---|---|
| failed authentications | client IP | 30/min, burst 30 | a wrong secret costs an Argon2 run (~19 MiB, tens of ms): bad credentials are a cheap DoS ([[Password Hashing]]) |
| requests | authenticated principal | 200/s, burst 1,000 | one runaway pipeline can't monopolize a replica; generous enough for Parquet range reads |
| concurrent Argon2 runs | process | #CPUs (min 2) | caps memory whatever the traffic |
| JSON body | — | 2 MiB → `413` | explicit instead of a framework default |
| object upload | — | unlimited (opt-in cap) | it's a data lake |

Design details worth copying:
- Failed-auth limiting happens **before** the expensive hashing; successful auth is free.
- State is **per replica, in memory** (no shared store), so N replicas = up to N × the rate. Documented, not hidden.
- The key map is capped (100,000 keys) so spraying IPs can't exhaust memory.
- 429s use RFC 9457 `problem+json` errors; clients retry with [[Exponential Backoff and Jitter|jitter]].
- Metrics (`ledge_http_rate_limited_total`) carry no principal label, to avoid high cardinality in [[Prometheus]].

## Gotchas
- Behind a proxy, the "client IP" is the proxy unless you trust `X-Forwarded-For` **from known proxies only**.
- Rate limits per replica don't compose into a global quota; that needs shared state (Redis, a gateway).
- A [[WAF]] or API gateway can do coarse limiting in front; app-level limits know the principal.

## Related
- [[Exponential Backoff and Jitter]]
- [[Reverse Proxy]]
- [[ledge-rs Security Model]]

## References
[^429]: IETF, [RFC 6585 §4: 429 Too Many Requests](https://www.rfc-editor.org/rfc/rfc6585#section-4).
[^ledge]: ledge-rs, [design 0014: Request limits](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/design/0014-request-limits.md) (Dec 2026).
- Wikipedia, [Token bucket](https://en.wikipedia.org/wiki/Token_bucket)
- Wikipedia, [Generic cell rate algorithm](https://en.wikipedia.org/wiki/Generic_cell_rate_algorithm)
- IETF, [RFC 9457: Problem Details for HTTP APIs](https://www.rfc-editor.org/rfc/rfc9457)
