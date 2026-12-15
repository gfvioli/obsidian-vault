---
id: "Workload Identity"
aliases:
  - IRSA
  - "EKS Pod Identity"
  - "Entra Workload ID"
  - "Workload Identity Federation"
  - "OIDC federation"
tags:
  - cloud
  - security
  - k8s
type: zettel
status: seedling
area: cloud
project: ""
created: 2026-12-15
---
# Workload Identity

**Up:** [[Cloud Providers MOC]] · [[Security MOC]]

## The problem
A [[Pod]] or a CI job needs to call cloud APIs (read S3, write to Key Vault, query BigQuery). The bad way is a long-lived access key in a Secret. The good way is **federation**: the workload proves who it is with a short-lived **OIDC token** (from Kubernetes or GitHub), and the cloud exchanges it for temporary cloud credentials.

## Per provider
| Source | AWS | Azure | GCP |
|---|---|---|---|
| Kubernetes pods | **EKS Pod Identity** (newer) or **IRSA** (IAM Roles for Service Accounts) | **Microsoft Entra Workload ID** (AKS) | **Workload Identity Federation for GKE** |
| CI (GitHub Actions) | OIDC provider + IAM role | federated credential on an app/managed identity | Workload Identity Federation pool |
| Outside the cloud (on-prem, other clouds) | IAM Roles Anywhere (X.509) | workload identity federation | Workload Identity Federation |
Every flavor maps a **k8s ServiceAccount** (or a CI identity) to a **cloud identity** ([[Cloud IAM]]).

## GitHub Actions example (AWS)
```yaml
permissions:
  id-token: write
  contents: read
steps:
  - uses: aws-actions/configure-aws-credentials@v4
    with:
      role-to-assume: arn:aws:iam::123456789012:role/gha-deploy
      aws-region: eu-west-1
```
No `AWS_SECRET_ACCESS_KEY` anywhere, see [[Secrets Management]].

## Related
- [[Kubernetes RBAC]]
- [[GitHub Actions]]
- [[Zero Trust]]

## References
- AWS, [EKS Pod Identity](https://docs.aws.amazon.com/eks/latest/userguide/pod-identities.html) and [IAM roles for service accounts](https://docs.aws.amazon.com/eks/latest/userguide/iam-roles-for-service-accounts.html)
- Microsoft Learn, [Use Microsoft Entra Workload ID with AKS](https://learn.microsoft.com/en-us/azure/aks/workload-identity-overview)
- Google Cloud, [About Workload Identity Federation for GKE](https://docs.cloud.google.com/kubernetes-engine/docs/concepts/workload-identity)
- GitHub Docs, [About security hardening with OpenID Connect](https://docs.github.com/en/actions/concepts/security/openid-connect)
- Google Cloud comparison table, "Workload Identity Federation" row: [service comparison](https://docs.cloud.google.com/docs/get-started/aws-azure-gcp-service-comparison)
