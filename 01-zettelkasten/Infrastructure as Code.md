---
id: "Infrastructure as Code"
aliases:
  - IaC
tags:
  - iac
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-15
---
# Infrastructure as Code

**Up:** [[Infrastructure as Code MOC]]

## What it is
Defining infrastructure (networks, VMs, clusters, DNS, IAM) in versioned code instead of clicking in consoles.

## Why it matters
Reproducible environments, code review for infra, drift detection, disaster recovery, self-documentation.

## Flavors
- **Declarative** ([[Terraform]], CloudFormation, Crossplane): describe the end state
- **Imperative / procedural** (scripts, partly [[Ansible]]): describe the steps
- **Mutable vs immutable** infra: patch servers in place vs replace them (golden images, containers)

## Practices
- Remote, locked state, see [[Terraform State]]
- Modules for reuse; small blast radius per stack
- `plan` in PR, `apply` from [[CI-CD]] (Atlantis, Terraform Cloud, Spacelift)
- Policy as code (OPA/Conftest, Checkov, tfsec/Trivy)

## Related
- [[Reconciliation Loop]]
- [[GitOps]]

## References
- [Kief Morris: Infrastructure as Code (book site)](https://infrastructure-as-code.com/)
- [Atlantis (Terraform PR automation)](https://www.runatlantis.io/)
- [Checkov](https://www.checkov.io/)
- [Conftest (OPA)](https://www.conftest.dev/)
