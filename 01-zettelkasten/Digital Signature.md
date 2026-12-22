---
id: "Digital Signature"
aliases:
  - Signatures
  - Ed25519
  - "Signed commits"
  - "Public-key signature"
tags:
  - security
  - cs
type: zettel
status: seedling
area: security
project: ledge-rs
created: 2026-12-22
---
# Digital Signature

**Up:** [[ledge-rs MOC]] · [[Security MOC]]

## What it is
Proof that **a specific key holder** produced (or approved) some bytes. You sign with a **private key** that only you have; anyone can verify with the matching **public key**. A forger without the private key can't produce a valid signature, and changing even one byte breaks it.

| | [[Cryptographic Hash Function|Hash]] | MAC (see [[Hash Chain]]) | Digital signature |
|---|---|---|---|
| Detects changes | ✅ | ✅ | ✅ |
| Proves who | ❌ | only to holders of the shared secret | ✅ anyone with the public key |
| Verify offline, without secrets | ✅ | ❌ | ✅ |

## Ed25519
A modern signature scheme (EdDSA over Curve25519, RFC 8032)[^rfc], with 32-byte keys, 64-byte signatures, deterministic (no random nonce to get wrong), fast to verify. It's what `ssh-keygen -t ed25519` creates.

## Why ledge-rs signs commits
Commits are content-addressed, so nobody can *change* one unnoticed. But anyone with write access to the bucket can create a **new, perfectly valid** commit with any author name and point `main` at it ([[Merkle Tree|integrity ≠ authenticity]]). The server must vouch for the commits it creates with a secret the bucket never sees[^adr].

How (ADR 0009):
- The signature is **a field inside the commit** (`{"alg":"ed25519","key":…,"sig":…}`), so it's covered by the commit id; it can't be stripped without changing the id.
- Signed message = `ledge-commit-v1\n` + the commit JSON without the signature field. The prefix keeps the key from ever signing something else that looks the same.
- Private key: a PEM file mounted from a [[ConfigMap and Secret|Kubernetes Secret]] (`LEDGE_SIGNING_KEY_FILE`). Public keys: published at `GET /api/v1/signing-keys` for offline checks.
- Rule: once history is signed, **every later commit must be** (`commit-unsigned` error otherwise). A forged commit on top of signed history is detectable even without keys.

## Example
```bash
openssl genpkey -algorithm ed25519 -out ledge-signing.pem   # a key for ledge-server
ledge verify main                                           # check signatures along history
```

## Gotchas
- Trust comes from **configuration** (the trusted key list), never from the commit itself; the key id in a commit only selects among trusted keys.
- Rotating keys: keep old public keys trusted for old commits.
- Embedded clients (CLI/Python straight on the bucket) only sign if given the key; with signing on, writes are meant to go through the server.

## Related
- [[Cryptographic Hash Function]]
- [[TLS]]: certificates are signatures over public keys
- [[ledge-rs Security Model]]
- [[Secrets Management]]

## References
[^rfc]: IETF, [RFC 8032: Edwards-Curve Digital Signature Algorithm (EdDSA)](https://www.rfc-editor.org/rfc/rfc8032).
[^adr]: ledge-rs, [ADR 0009: Signed commits](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/adr/0009-signed-commits.md).
- Wikipedia, [Digital signature](https://en.wikipedia.org/wiki/Digital_signature)
- ed25519-dalek, [docs.rs](https://docs.rs/ed25519-dalek/latest/ed25519_dalek/)
