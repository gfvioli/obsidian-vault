---
id: "Hash Chain"
aliases:
  - "Tamper-evident log"
  - MAC
  - HMAC
  - "Message authentication code"
tags:
  - security
  - cs
type: zettel
status: seedling
area: security
project: ledge-rs
created: 2026-12-22
---
# Hash Chain

**Up:** [[ledge-rs MOC]] · [[Security MOC]]

## What it is
A sequence of records where **each record includes the hash of the previous one**. Change, insert or remove a record in the middle and every later link stops matching. It makes an append-only log **tamper-evident** (you can't prevent edits, but you can detect them)[^chain]. A [[Merkle Tree]] squashed into a line; Git history is one too.

```
batch1 ← H(batch1) inside batch2 ← H(batch2) inside batch3 ← ...
```

## MAC: the missing piece
A plain hash chain can be **rebuilt** by an attacker: rewrite batch 2, recompute every later hash. The fix is a **MAC** (message authentication code): a hash keyed with a secret, e.g. HMAC[^hmac] or keyed BLAKE3. Without the secret you can't produce valid MACs, so you can't rebuild the chain.

| | Who can create | Who can verify |
|---|---|---|
| hash | anyone | anyone |
| MAC | holders of the secret | holders of the secret |
| [[Digital Signature]] | holder of the private key | anyone with the public key |

## In ledge-rs: the audit log
Storage only ever sees ledge's own identity, so cloud audit logs can say "ledge wrote `refs/branches/main`" but never *for whom*. ledge-rs keeps its own audit log (design 0012)[^audit].
- **Events**: `ref` (every branch/tag move: before, after, op, principal), `request` (every API call, reads included), `admin` (principals, keys, role bindings).
- **Two sinks**: JSON lines on stdout (your log pipeline), and batches **inside the lake** at `_ledge/audit/<date>/<replica>/<seq>.jsonl`.
- Each batch carries a **MAC** keyed by the integrity secret and the **hash of the previous batch** of the same replica → one hash chain per replica.
- A MAC-sealed manifest (`streams.json`, updated by [[Compare-and-Swap]]) records each replica's head, so deleting a whole replica's stream is detectable too.
- `ledge audit verify` checks chains and MACs; `fsck` can compare refs with the last audited move to spot refs moved outside ledge.
The same integrity secret MACs service-principal and role-binding records, so nobody can make themselves admin by writing a JSON file into the bucket.

## Gotchas
- Batching means a crash can lose up to one window (5 s by default) of audit events; ledge-rs discloses this and offers a synchronous mode.
- Tamper-*evident* isn't tamper-*proof*: making deletion impossible needs S3 Object Lock / immutable storage (planned).

## Related
- [[Cryptographic Hash Function]]
- [[Observability]]: the stdout sink is just another log stream
- [[ledge-rs Security Model]]

## References
[^chain]: Wikipedia, [Hash chain](https://en.wikipedia.org/wiki/Hash_chain).
[^hmac]: IETF, [RFC 2104: HMAC](https://www.rfc-editor.org/rfc/rfc2104).
[^audit]: ledge-rs, [design 0012: Audit log](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/design/0012-audit-log.md) (Dec 2026).
- Crosby & Wallach, [Efficient Data Structures for Tamper-Evident Logging (USENIX Security 2009)](https://www.usenix.org/legacy/event/sec09/tech/full_papers/crosby.pdf)
