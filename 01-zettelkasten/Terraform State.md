---
id: "Terraform State"
aliases:
  - tfstate
  - "state file"
  - "remote state"
tags:
  - iac
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-15
---
# Terraform State

**Up:** [[Terraform]] · [[Infrastructure as Code MOC]]

## What it is
A JSON file mapping your config's resources to real-world IDs. [[Terraform]] diffs **config vs state vs reality** to make a plan.

## Rules
- **Remote backend** (S3, GCS, azurerm, Terraform Cloud) + **locking** (S3 native lockfile / DynamoDB, GCS built-in)
- State can contain **secrets in plain text**, so encrypt it and restrict access
- Split state per environment/component to limit blast radius

## Commands
```bash
terraform state list
terraform state show aws_vpc.main
terraform import aws_s3_bucket.b my-bucket   # or an `import {}` block
terraform plan -refresh-only                 # detect drift
```

## Related
- [[Backup and Restore]]
- [[Object Storage]]: backends (S3, azurerm, gcs)
- [[Reconciliation Loop]]
- [[Secrets Management]]

## References
- [Terraform: State](https://developer.hashicorp.com/terraform/language/state)
- [Terraform: S3 backend](https://developer.hashicorp.com/terraform/language/backend/s3)
- [Terraform: import blocks](https://developer.hashicorp.com/terraform/language/import)
