---
id: "Envelope Encryption"
aliases:
  - KMS
  - SSE-KMS
  - "Data key"
  - "Customer-managed key"
  - CMK
  - "Encryption at rest"
tags:
  - security
  - cloud
type: zettel
status: seedling
area: security
project: ledge-rs
created: 2026-12-22
---
# Envelope Encryption

**Up:** [[Security MOC]] · [[Cloud Providers MOC]]

## What it is
Encrypting data with a **per-object data key**, then encrypting that data key with a **long-lived master key** that never leaves a KMS (key management service, backed by HSMs). You store the encrypted data together with the *encrypted* data key: the "envelope"[^kms].

```
plaintext ──(data key)──► ciphertext            stored together
data key  ──(KMS key)───► encrypted data key ─┘
read: KMS.Decrypt(encrypted data key) → data key → decrypt ciphertext
```
Why: the big data never travels to the KMS (fast, cheap), and rotating or revoking the master key controls access to everything.

## On object storage
| | AWS S3 | Azure | GCP |
|---|---|---|---|
| provider-managed keys | SSE-S3 | Microsoft-managed keys | Google-managed |
| **customer-managed key** | **SSE-KMS** with a KMS key you control | customer-managed keys in Key Vault | CMEK in Cloud KMS |
S3 **Bucket Keys** cache a bucket-level key to cut KMS request costs by up to 99%[^bucketkey].

## The real point: a second, independent gate
With a customer-managed key, **reading an object needs two permissions**: `s3:GetObject` on the bucket **and** `kms:Decrypt` on the key. The **key policy** decides who can decrypt, independently of IAM on the bucket.

ledge-rs's storage guide uses exactly this[^ledge]. SSE-KMS with a key whose key policy allows only ledge's role (plus break-glass), and key administrators separate from bucket administrators. Someone who gains read access to the bucket still can't read the data. In a shared bucket (isolation level C), ledge sets **its own key per request** and a bucket-policy statement rejects writes to its prefix that name another key.

## Gotchas
- "Encrypted at rest" with provider-managed keys protects against stolen disks, **not** against someone with bucket permissions. The access-control value comes from customer-managed keys with a tight key policy.
- Deleting or disabling the key makes the data **unreadable forever**; protect `kms:ScheduleKeyDeletion` / `DisableKey` (ledge-rs's SCP denies them to everyone but break-glass).
- KMS calls cost money and have rate limits at high request rates (hence Bucket Keys).

## Related
- [[Bucket Policies]]
- [[Secrets Management]]: SOPS and others use KMS envelopes too
- [[ledge-rs Security Model]]
- [[TLS]]: encryption in transit, the other half

## References
[^kms]: AWS KMS docs, [Cryptography essentials: envelope encryption](https://docs.aws.amazon.com/kms/latest/developerguide/kms-cryptography.html).
[^bucketkey]: AWS, [Reducing the cost of SSE-KMS with Amazon S3 Bucket Keys](https://docs.aws.amazon.com/AmazonS3/latest/userguide/bucket-key.html).
[^ledge]: ledge-rs docs, [Securing the storage](https://guarapiche-labs.github.io/ledge-rs/latest/securing-storage/).
- Google Cloud, [Envelope encryption](https://docs.cloud.google.com/kms/docs/envelope-encryption)
