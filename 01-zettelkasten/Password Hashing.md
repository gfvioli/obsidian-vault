---
id: "Password Hashing"
aliases:
  - Argon2
  - Argon2id
  - bcrypt
  - scrypt
  - "Key stretching"
tags:
  - security
type: zettel
status: seedling
area: security
project: ledge-rs
created: 2026-12-22
---
# Password Hashing

**Up:** [[Security MOC]] · [[ledge-rs MOC]]

## What it is
How to store secrets (passwords, API secrets) so that **a stolen database doesn't reveal them**. You store a *deliberately slow*, salted hash, and verify by hashing the submitted secret the same way and comparing.

Why not a normal [[Cryptographic Hash Function|hash]] like SHA-256 or BLAKE3? They're designed to be **fast**: billions per second on a GPU, so a leaked hash list can be brute-forced. Password hashes are designed to be **expensive** in time and memory.

| Algorithm | Notes |
|---|---|
| **Argon2id** | winner of the Password Hashing Competition, RFC 9106[^rfc]; memory-hard (GPUs and ASICs gain little) |
| scrypt | memory-hard, older |
| bcrypt | CPU-hard only, widely deployed, 72-byte input limit |
| PBKDF2 | iterated HMAC, required by some compliance regimes |

OWASP's current baseline: **Argon2id with at least 19 MiB of memory, 2 iterations, parallelism 1**[^owasp].

## Key points
- **Salt**: a random value per secret, stored alongside the hash, so identical passwords hash differently and precomputed tables are useless.
- The stored string is self-describing: `$argon2id$v=19$m=19456,t=2,p=1$<salt>$<hash>`.
- Compare in **constant time** (libraries do this).

## In ledge-rs
Service principals' access-key secrets are stored as **Argon2id** hashes under `_ledge-server/principals/` (and the records are MAC-sealed, see [[Hash Chain]]). The secret is shown **once** at creation.

The flip side: every failed login costs ~19 MiB and tens of ms of CPU, so an attacker can DoS the server by sending wrong secrets. ledge-rs counters with a per-IP failed-auth limit that runs **before** hashing, and a semaphore capping concurrent Argon2 runs at the CPU count ([[Rate Limiting]]). Argon2 runs on Tokio's blocking thread pool so it doesn't stall async request handling ([[Rust Async and Tokio]]).

## Gotchas
- High-entropy machine secrets (random 32-byte API keys) don't strictly need slow hashing, but using it is harmless and future-proof; the cost is the DoS surface above.
- Never log secrets, even on failure.

## Related
- [[Secrets Management]]
- [[OIDC]]: with OIDC, the app never sees a password at all
- [[Cryptographic Hash Function]]

## References
[^rfc]: IETF, [RFC 9106: Argon2 Memory-Hard Function](https://www.rfc-editor.org/rfc/rfc9106).
[^owasp]: OWASP, [Password Storage Cheat Sheet](https://cheatsheetseries.owasp.org/cheatsheets/Password_Storage_Cheat_Sheet.html).
- ledge-rs, [design 0014: Request limits (the Argon2 cost)](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/design/0014-request-limits.md)
