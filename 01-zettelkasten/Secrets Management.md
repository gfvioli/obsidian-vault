---
id: "Secrets Management"
aliases:
  - Secrets
  - Vault
  - "Sealed Secrets"
  - SOPS
  - "External Secrets"
tags:
  - security
  - gitops
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-15
---
# Secrets Management

**Up:** [[Security MOC]]

## The problem
Apps need credentials; [[GitOps]] wants everything in Git; plain [[ConfigMap and Secret|k8s Secrets]] are only base64.

## Options
| Tool | Idea | Secret lives in |
|---|---|---|
| **Sealed Secrets** | encrypt with the cluster's public key, commit the `SealedSecret` | Git (encrypted) |
| **SOPS** (+ age/KMS) | encrypt values in YAML files; [[Flux CD]] supports it natively, ArgoCD via plugin | Git (encrypted) |
| **External Secrets Operator** | CRD that syncs from a real store into k8s Secrets | Vault, AWS/GCP/Azure secret managers, 1Password… |
| **HashiCorp Vault / OpenBao** | central store, dynamic short-lived creds, leasing | Vault |
| CSI Secrets Store driver | mount secrets as files directly | external store |

## Tools I use
- [[Doppler]]: SaaS secrets per project/env
- [[pass]]: GPG-encrypted local store

## Cloud secret stores
AWS Secrets Manager · Azure Key Vault · GCP Secret Manager, see [[Cloud Service Name Map]]; prefer [[Workload Identity]] over static keys.

## Principles
- Short-lived > long-lived (OIDC federation for [[GitHub Actions]] → cloud)
- Rotate, audit access, least privilege ([[Kubernetes RBAC]])
- Scan repos for leaks (gitleaks, trufflehog) in [[CI-CD]]

## Related
- [[Key Rotation]]
- [[ConfigMap and Secret]]
- [[GitOps]]
- [[Zero Trust]]

## References
- [Sealed Secrets](https://github.com/bitnami/sealed-secrets)
- [SOPS](https://getsops.io/)
- [External Secrets Operator](https://external-secrets.io/)
- [OpenBao](https://openbao.org/)
- [gitleaks](https://github.com/gitleaks/gitleaks)
