---
id: Crossplane
aliases:
  - "Composite Resource"
  - XRD
  - Composition
  - "Managed Resource"
tags:
  - iac
  - k8s
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-23
---
# Crossplane

**Up:** [[Infrastructure as Code MOC]]

## What it is
Infrastructure as Code **through the Kubernetes API**: cloud resources (buckets, databases, VPCs) become Kubernetes objects, and Crossplane's controllers reconcile them against the cloud continuously. Its own description today: "a control plane framework for platform engineering"[^docs]. CNCF project, Apache-2.0[^gh]; now on its v2 line.

## Key concepts
| Concept | Meaning |
|---|---|
| **Provider** | a package of controllers for one API (AWS, Azure, GCP, Helm, …) |
| **Managed resource (MR)** | one cloud resource as a CR, e.g. an S3 `Bucket` |
| **Composite resource (XR)** | your own higher-level API, e.g. `Database` = instance + subnet group + secret |
| **XRD** (composite resource definition) | the schema of that API (like a CRD) |
| **Composition** | how an XR expands into managed resources, implemented as a pipeline of **functions** |
This is the platform-engineering angle: a platform team publishes `kind: Database` with three fields, and app teams `kubectl apply` it without knowing the 12 cloud resources behind it ([[Platform Engineering vs SRE]]).

## Crossplane vs Terraform
| | [[Terraform]] | Crossplane |
|---|---|---|
| Model | plan/apply when you run it | **continuous [[Reconciliation Loop]]**: drift is corrected automatically |
| State | a state file ([[Terraform State]]) | the Kubernetes API (etcd) |
| Interface | HCL, CLI | Kubernetes YAML, [[GitOps]] via [[ArgoCD]]/[[Flux CD]] |
| Abstractions | modules | XRDs + Compositions (a real API with RBAC) |
| Needs | a runner (CI) | a Kubernetes cluster to host it |

## Gotchas
- Your infrastructure now depends on a cluster's health (a "management cluster"); protect it like production.
- Continuous reconciliation means **manual console changes get reverted**: good for drift, surprising for people.
- Provider coverage and maturity vary; check the provider for the services you need.
- Deleting a managed resource object deletes the cloud resource (unless the deletion policy says otherwise).

## Related
- [[Operators and CRDs]]: Crossplane is a family of operators
- [[Infrastructure as Code]]
- [[Pulumi]]
- [[Terraform]]

## References
[^docs]: Crossplane docs, [Welcome](https://docs.crossplane.io/latest/) and [What's Crossplane?](https://docs.crossplane.io/latest/whats-crossplane/).
[^gh]: GitHub, [crossplane/crossplane](https://github.com/crossplane/crossplane).
- Crossplane docs, [Compositions](https://docs.crossplane.io/latest/composition/compositions/)
