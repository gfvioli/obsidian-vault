---
id: "Cloud IAM"
aliases:
  - IAM
  - "Azure RBAC"
  - "Managed identity"
  - "Service account"
tags:
  - cloud
  - security
type: zettel
status: seedling
area: cloud
project: ""
created: 2026-12-15
---
# Cloud IAM

**Up:** [[Cloud Providers MOC]] · [[Security MOC]]

All three answer *who can do what on which resource*, but the grammar differs.

| | AWS IAM | Azure RBAC (+ Entra ID) | GCP IAM |
|---|---|---|---|
| Statement shape | JSON policy: `Effect`, `Action`, `Resource`, `Condition` | **role assignment** = principal + role definition + **scope** | **allow policy** binding: role → members, attached to a resource |
| Where attached | identity-based *and* resource-based (bucket policies, KMS key policies…) | scopes: management group / subscription / resource group / resource | org / folder / project / resource, inherited downward |
| Evaluation | explicit **Deny** wins; SCPs and permission boundaries cap | additive (+ deny assignments, limited); Azure Policy for guardrails | additive allow + separate **deny policies** |
| Human users | IAM Identity Center (SSO) | **Microsoft Entra ID** users/groups | Google accounts / Cloud Identity groups |
| Machine identities | **IAM roles** (temporary STS credentials) | **Managed identities** (system- or user-assigned) + service principals | **Service accounts** |
| Built-in roles | AWS managed policies | Owner / Contributor / Reader + service roles | Basic (Owner/Editor/Viewer, avoid) + predefined + custom |

## Same idea as Kubernetes
[[Kubernetes RBAC]] uses Role + RoleBinding + ServiceAccount. Azure RBAC (role + assignment + managed identity) is the closest in shape; GCP's bindings on resources are close too.

## Best practices (all clouds)
- No long-lived keys: use [[Workload Identity]] for pods and OIDC federation for CI ([[GitHub Actions]])
- Least privilege, groups not users, review with access analyzers (IAM Access Analyzer / Entra access reviews / GCP IAM Recommender)
- Guardrails at the top of the [[Cloud Resource Hierarchy]]

## Related
- [[Bucket Policies]]: explicit deny and SCPs in practice · [[Envelope Encryption]]: KMS key policies
- [[Zero Trust]]
- [[Secrets Management]]

## References
- AWS, [What is IAM?](https://docs.aws.amazon.com/IAM/latest/UserGuide/introduction.html) and [Policy evaluation logic](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_evaluation-logic.html)
- Microsoft Learn, [What is Azure RBAC?](https://learn.microsoft.com/en-us/azure/role-based-access-control/overview) and [Managed identities](https://learn.microsoft.com/en-us/entra/identity/managed-identities-azure-resources/overview)
- Google Cloud, [IAM overview](https://docs.cloud.google.com/iam/docs/overview) and [Service accounts](https://docs.cloud.google.com/iam/docs/service-account-overview)
- Microsoft Learn, [Compare AWS and Azure accounts](https://learn.microsoft.com/en-us/azure/architecture/aws-professional/accounts) (SCPs vs Azure Policy)
