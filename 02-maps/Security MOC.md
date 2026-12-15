---
id: "Security MOC"
aliases:
  - "DevSecOps MOC"
tags:
  - moc
  - security
type: moc
status: budding
area: ""
project: ""
created: 2026-12-15
---
# Security MOC

**Up:** [[DevOps MOC]]

## Principles
- [[Zero Trust]]
- Least privilege → [[Kubernetes RBAC]]
- Defense in depth: WAF + network policy + auth + app validation

## Application layer
- [[OWASP Top 10]]
- [[WAF]]

## Transport & identity
- [[TLS]] / [[mTLS]]
- [[cert-manager]]

## Secrets
- [[Secrets Management]]
- Tools I use: [[Doppler]], [[pass]]
- [[ConfigMap and Secret]] (k8s Secrets are *not* encrypted by default!)

## Cluster
- [[Kubernetes RBAC]]
- [[Network Policy]]
- Pod Security Standards (*to write*)

## Cloud
- [[Cloud IAM]] · [[Workload Identity]] · [[Cloud Resource Hierarchy]]

## AI agents
- [[Agent Security]]: prompt injection, lethal trifecta, sandboxing

## Supply chain (to write)
- Image scanning (Trivy), signing (cosign), SBOMs

## References
- [OWASP](https://owasp.org/)
- [Kubernetes docs: Security](https://kubernetes.io/docs/concepts/security/)
- [SLSA supply-chain framework](https://slsa.dev/)
