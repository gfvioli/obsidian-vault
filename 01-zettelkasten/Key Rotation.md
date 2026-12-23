---
id: "Key Rotation"
aliases:
  - "Secret rotation"
  - "Credential rotation"
  - Cryptoperiod
tags:
  - security
type: zettel
status: seedling
area: security
project: ""
created: 2026-12-22
---
# Key Rotation

**Up:** [[Security MOC]]

## What it is
Replacing keys, secrets and credentials **on a schedule and on demand** (after a leak, when someone leaves), without downtime. Every key should have a defined lifetime: NIST calls it the **cryptoperiod**[^nist]. Short-lived credentials (OIDC tokens, [[Workload Identity]]) are the ultimate rotation: they expire on their own.

## The pattern: overlap, then retire
You can't switch every reader and writer at the same instant, so rotation is a **window where old and new both work**:
1. **Add** the new key as accepted (verifiers/decryptors trust old + new).
2. **Switch** signers/encryptors to the new key.
3. **Re-wrap / re-sign** stored material if needed (or let it age out).
4. **Retire** the old key once nothing depends on it.

| Kind | Old key needed after rotation? |
|---|---|
| encryption key | yes, to **decrypt** old data (unless re-encrypted); KMS keeps old versions |
| signing key | yes, to **verify** old signatures: keep the old *public* key trusted |
| MAC / HMAC secret | yes, during the overlap, then re-seal |
| API secret / password | no, once clients have switched |

## Example: how ledge-rs designs for it
- **Commit signing**: signatures carry a key id; `LEDGE_TRUSTED_KEYS_FILE` keeps old public keys trusted so old commits keep verifying after the server's key changes ([[Digital Signature]]).
- **Integrity MACs**: `LEDGE_INTEGRITY_KEY` + `LEDGE_INTEGRITY_KEY_PREVIOUS`; on startup, records sealed with the previous key are **resealed** with the new one, and `ledge audit verify` accepts both during the rotation ([[Hash Chain]]).
- **Access keys**: secrets shown once and stored hashed ([[Password Hashing]]); rotate by creating a new key, switching clients, deleting the old one.
- **Session cookie key**: rotating it just signs everyone out of the UI.

## Gotchas
- Untested rotation = no rotation. Automate it so it isn't scary.
- Long-lived static cloud keys in CI are the classic leak; replace them with OIDC federation (trusted publishing, workload identity).
- Rotating a key doesn't revoke what was already exfiltrated with it; that's why encryption keys plus access control both matter ([[Envelope Encryption]]).

## Related
- [[Secrets Management]]
- [[Envelope Encryption]]
- [[Digital Signature]]
- [[OIDC]]

## References
[^nist]: NIST, [SP 800-57 Part 1 Rev. 5: Recommendation for Key Management](https://csrc.nist.gov/pubs/sp/800/57/pt1/r5/final).
- AWS KMS docs, [Rotating AWS KMS keys](https://docs.aws.amazon.com/kms/latest/developerguide/rotate-keys.html)
- ledge-rs, [Deploying: record integrity and signed commits](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/deploying.md)
