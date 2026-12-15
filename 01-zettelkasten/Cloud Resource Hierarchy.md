---
id: "Cloud Resource Hierarchy"
aliases:
  - "Landing zone hierarchy"
  - "Accounts vs subscriptions vs projects"
tags:
  - cloud
type: zettel
status: seedling
area: cloud
project: ""
created: 2026-12-15
---
# Cloud Resource Hierarchy

**Up:** [[Cloud Providers MOC]]

```
AWS                         Azure                               GCP
Organization (root)         Microsoft Entra tenant              Organization (domain)
 └─ OUs (nested)             └─ Root management group            └─ Folders (nested)
     └─ Accounts                 └─ Management groups (≤6 levels)    └─ Projects
         └─ resources                └─ Subscriptions                    └─ resources
                                         └─ Resource groups
                                             └─ resources
```

## Mapping
| Role | AWS | Azure | GCP |
|---|---|---|---|
| Tenant root | Organization root + management account | Entra **tenant** (admin centralized here) | Organization resource |
| Policy grouping | OUs + SCPs | Management groups + Azure Policy / RBAC (inherited) | Folders + Org Policies / IAM (inherited) |
| Billing + quota + blast-radius unit | **Account** | **Subscription** | **Project** |
| Lifecycle grouping | (none; CloudFormation stacks, tags) | **Resource group** (deleting it deletes contents) | (project) |

## Practical rules
- Use **separate accounts / subscriptions / projects per environment** (dev/stg/prod), like separate [[Namespace]]s but with hard billing and IAM boundaries.
- Policies and permissions **inherit downward** in Azure (management group → subscription → RG) and GCP (org → folder → project)[^gcp-h][^az-acct].
- In [[Terraform]]: AWS provider = account + region (assume role per account); `azurerm` = subscription (+ resource group per resource); `google` = project.

## Related
- [[Cloud IAM]]
- [[AWS vs Azure vs GCP]]

## References
[^gcp-h]: Google Cloud, [Resource hierarchy](https://docs.cloud.google.com/resource-manager/docs/cloud-platform-resource-hierarchy).
[^az-acct]: Microsoft Learn, [Compare AWS and Azure accounts](https://learn.microsoft.com/en-us/azure/architecture/aws-professional/accounts).
- AWS, [What is AWS Organizations?](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_introduction.html)
- Microsoft Learn, [What are Azure management groups?](https://learn.microsoft.com/en-us/azure/governance/management-groups/overview)
