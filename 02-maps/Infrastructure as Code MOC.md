---
id: "Infrastructure as Code MOC"
aliases:
  - "IaC MOC"
tags:
  - moc
  - iac
type: moc
status: budding
area: ""
project: ""
created: 2026-12-15
---
# Infrastructure as Code MOC

**Up:** [[DevOps MOC]]

## Concepts
- [[Infrastructure as Code]]
- [[Terraform State]]
- Declarative vs imperative: see [[Reconciliation Loop]]

## Cloud-native IaC
- CloudFormation/CDK · ARM/Bicep · Infrastructure Manager, compared in [[AWS vs Azure vs GCP]]

## Tools
- [[Terraform]] (and OpenTofu, the open-source fork)
- [[Ansible]]: config management
- Crossplane: IaC via Kubernetes [[Operators and CRDs]] (*to write*)
- Pulumi: IaC in real programming languages (*to write*)

## Provisioning vs configuration
| | Provisioning | Configuration |
|---|---|---|
| Question | *What exists?* (VPCs, VMs, clusters) | *What runs on it?* (packages, files) |
| Tool | [[Terraform]] | [[Ansible]] |

## Agent additions (2026-12-23)
- Your *to write* items: [[Crossplane]] (IaC via Kubernetes controllers) · [[Pulumi]] (IaC in Python/TS/Go)
- Org-level foundations: [[Landing Zones]]

## References
- [Terraform docs](https://developer.hashicorp.com/terraform/docs)
- [OpenTofu](https://opentofu.org/)
- [Crossplane](https://www.crossplane.io/)
- [Pulumi docs](https://www.pulumi.com/docs/)
