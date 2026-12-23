---
id: "Bucket Policies"
aliases:
  - "S3 bucket policy"
  - "Resource-based policy"
  - "Explicit deny"
  - "IAM policy evaluation"
  - SCP
  - "Service control policy"
tags:
  - security
  - cloud
type: zettel
status: seedling
area: security
project: ledge-rs
created: 2026-12-22
---
# Bucket Policies

**Up:** [[Security MOC]] · [[Cloud Providers MOC]]

## What it is
A **resource-based policy** attached to an S3 bucket: JSON that says which principals may do what on the bucket and its objects. Together with identity-based policies (attached to users/roles), permission boundaries and SCPs, it feeds AWS's **policy evaluation**[^eval].

1. Anything not explicitly allowed is **denied** (implicit deny).
2. An allow in an identity policy *or* the bucket policy grants (same account).
3. An **explicit Deny anywhere overrides every Allow**.
4. **SCPs** (service control policies, from AWS Organizations) cap what anyone in a member account can do, root included; the organization's management account itself isn't subject to them.

## The pattern: "deny everyone except…"
Allows are additive and hard to audit (any admin with `s3:*` can read the bucket). Turn it around with an explicit Deny that exempts only the principals you want[^ledge].
```json
{
  "Sid": "LedgeOnly",
  "Effect": "Deny",
  "Principal": "*",
  "Action": ["s3:GetObject*", "s3:PutObject*", "s3:DeleteObject*", "s3:ListBucket*", "s3:RestoreObject"],
  "Resource": ["arn:aws:s3:::LEDGE_BUCKET", "arn:aws:s3:::LEDGE_BUCKET/*"],
  "Condition": {"ArnNotEquals": {"aws:PrincipalArn": [
    "arn:aws:iam::ACCOUNT:role/ledge-server",
    "arn:aws:iam::ACCOUNT:role/ledge-breakglass"]}}
}
```
Now even an account admin with `s3:*` is denied data access. Remaining hole: whoever can **edit the bucket policy**. Close it with an SCP denying `s3:PutBucketPolicy`, `s3:DeleteBucketPolicy`, Object Lock and lifecycle changes, and KMS key-policy changes, to everyone but break-glass.

This is layer 1 ("isolation") of [[ledge-rs Security Model]]: only ledge's [[Workload Identity]] touches the data plane, so ledge's RBAC *is* the access control.

## Azure equivalent
No bucket policies: data-plane RBAC role assignments scoped to the **container**, shared-key access disabled, and Azure Policy / deny assignments as guardrails. Same idea: one identity with data access.

## Gotchas
- Match roles with `aws:PrincipalArn` (as above), which matches every session of the role.
- Test the deny with an admin role before relying on it, and keep a break-glass role, or you can lock yourself out.
- In a shared bucket, a prefix-scoped deny still lets other readers **list** object names elsewhere.

## Related
- [[Cloud IAM]]: the identity side and cross-cloud comparison
- [[Envelope Encryption]]: KMS key policies, the second gate
- [[Zero Trust]]
- [[Object Storage]]

## References
[^eval]: AWS IAM docs, [Policy evaluation logic](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_evaluation-logic.html).
[^ledge]: ledge-rs, [design 0004: Protecting the storage](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/design/0004-storage-protection.md) and [Securing the storage](https://guarapiche-labs.github.io/ledge-rs/latest/securing-storage/).
- AWS Organizations, [Service control policies (SCPs)](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_scps.html)
- AWS, [Bucket policy examples](https://docs.aws.amazon.com/AmazonS3/latest/userguide/example-bucket-policies.html)
