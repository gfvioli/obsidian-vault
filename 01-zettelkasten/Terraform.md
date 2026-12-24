---
id: Terraform
aliases:
  - OpenTofu
  - tf
  - HCL
tags:
  - iac
  - tools
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-15
---
# Terraform

**Up:** [[Infrastructure as Code MOC]]

## What it is
HashiCorp's declarative [[Infrastructure as Code]] tool using **HCL**. **Providers** talk to APIs (AWS, GCP, Cloudflare, Kubernetes, GitHub…). **OpenTofu** is the open-source fork (after the BSL license change)[^bsl], and is mostly drop-in.

## Workflow
```bash
terraform init       # download providers/modules, configure backend
terraform fmt && terraform validate
terraform plan -out tfplan
terraform apply tfplan
terraform destroy
```

## Building blocks
```hcl
terraform {
  required_providers { aws = { source = "hashicorp/aws", version = "~> 5.0" } }
  backend "s3" { bucket = "my-tf-state", key = "prod/network.tfstate", region = "eu-west-1" }
}

variable "env" { type = string }

resource "aws_vpc" "main" {
  cidr_block = "10.0.0.0/16"
  tags = { Name = "vpc-${var.env}" }
}

output "vpc_id" { value = aws_vpc.main.id }
```
`resource`, `data`, `variable`, `output`, `locals`, `module`, `for_each`/`count`.

## Gotchas
- Pin provider versions; commit `.terraform.lock.hcl`.
- `count` re-indexing destroys resources; prefer `for_each` with stable keys.
- Renaming a resource = destroy + create unless you use a `moved` block.

## Related
- [[Pulumi]] · [[Crossplane]]: alternatives · [[Landing Zones]]
- [[Terraform State]]
- [[Ansible]]
- [[CIDR and Subnetting]]

## References
[^bsl]: HashiCorp, [HashiCorp adopts Business Source License](https://www.hashicorp.com/en/blog/hashicorp-adopts-business-source-license); [OpenTofu manifesto](https://opentofu.org/manifesto/).
- [Terraform docs](https://developer.hashicorp.com/terraform/docs)
- [Terraform: moved blocks / refactoring](https://developer.hashicorp.com/terraform/language/modules/develop/refactoring)
- [OpenTofu docs](https://opentofu.org/docs/)
