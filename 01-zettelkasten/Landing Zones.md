---
id: "Landing Zones"
aliases:
  - "Landing zone"
  - "Cloud foundation"
  - "AWS Control Tower"
  - "Azure Landing Zones"
  - "Cloud Foundation Fabric"
tags:
  - cloud
  - security
type: zettel
status: seedling
area: cloud
project: ""
created: 2026-12-23
---
# Landing Zones

**Up:** [[Cloud Providers MOC]]

## What it is
The **pre-built foundation of a cloud environment** that workloads "land" in: account/subscription/project structure, identity, networking, logging, security guardrails and billing, set up once so every new team starts from a governed baseline. Google also calls it a *cloud foundation* (and notes it has nothing to do with availability zones)[^gcp].

Typical contents:
| Area | Examples |
|---|---|
| hierarchy | org → folders/OUs/management groups → accounts/subscriptions/projects ([[Cloud Resource Hierarchy]]) |
| identity | SSO, break-glass accounts, baseline roles ([[Cloud IAM]]) |
| guardrails | SCPs / Azure Policy / org policies: allowed regions, no public buckets, encryption required ([[Bucket Policies]]) |
| networking | hub-and-spoke or shared VPC, DNS, egress control ([[Cloud Networking]]) |
| logging & security | central audit logs, security tooling account/subscription |
| vending | a process (often [[Infrastructure as Code]]) to create new accounts/projects pre-configured |

## Answering the open question: the three offerings
| | AWS **Control Tower** | **Azure Landing Zones** | Google Cloud |
|---|---|---|---|
| What it is | a managed service orchestrating AWS Organizations, Service Catalog and IAM Identity Center; applies **controls** (guardrails) to detect/prevent drift[^ct] | a reference **architecture** from the Cloud Adoption Framework: a *platform* landing zone (shared governance, security, connectivity) + *workload* landing zones for teams[^az] | design guidance for landing zones, plus IaC blueprints such as **Cloud Foundation Fabric** (Terraform modules and FAST stages)[^fabric] |
| Delivery | console-driven service (+ Account Factory, AFT for Terraform) | portal accelerator, Bicep or Terraform modules | Terraform (Fabric), console setup checklist |
| Flavor | managed, opinionated, AWS-runs-it | architecture + IaC you own | IaC you own |
Rough take (opinion): Control Tower is the most "turnkey"; Azure and Google hand you a well-documented architecture and modules you deploy and own.

## Gotchas
- Retrofitting a landing zone onto years of ad-hoc accounts is far harder than starting with one; even small orgs benefit from a minimal one (separate prod account, central logs, SSO).
- Guardrails must leave an exception path (break-glass, policy exemptions), or teams route around them.
- The landing zone is a product too: version it, and give it owners ([[Platform Engineering vs SRE]]).

## Related
- [[Cloud Resource Hierarchy]]
- [[AWS vs Azure vs GCP]]
- [[Cloud IAM]]
- [[Terraform]]

## References
[^gcp]: Google Cloud, [Landing zone design in Google Cloud](https://docs.cloud.google.com/architecture/landing-zones).
[^ct]: AWS docs, [What is AWS Control Tower?](https://docs.aws.amazon.com/controltower/latest/userguide/what-is-control-tower.html).
[^az]: Microsoft Learn, [What is an Azure landing zone?](https://learn.microsoft.com/en-us/azure/cloud-adoption-framework/ready/landing-zone/).
[^fabric]: GitHub, [GoogleCloudPlatform/cloud-foundation-fabric](https://github.com/GoogleCloudPlatform/cloud-foundation-fabric).
