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

## Agent additions (2026-12-22)
- Identity: [[OIDC]] (ID tokens, JWKS, audience)
- Integrity & provenance: [[Cryptographic Hash Function]] → [[Digital Signature]] (Ed25519) · [[Hash Chain]] (MACs, tamper-evident logs)
- A worked example of all of it: [[ledge-rs Security Model]]
- Protecting a service: [[Rate Limiting]] · [[Password Hashing]] (Argon2id)
- Supply chain: [[Software Supply Chain Security]] (SBOM, SLSA provenance, trusted publishing)
- Storage that even admins can't erase: [[Immutable Storage]]
- Web apps: [[Session Cookies and CSRF]] · recovery: [[Backup and Restore]]
- Cloud data protection: [[Bucket Policies]] (explicit deny, SCPs) · [[Envelope Encryption]] (KMS)
- Operations: [[Key Rotation]] (overlap, then retire)
- Your *to write* items: [[Pod Security Standards]] · [[Image Scanning and Signing]] (Trivy, cosign, keyless)

## References
- [OWASP](https://owasp.org/)
- [Kubernetes docs: Security](https://kubernetes.io/docs/concepts/security/)
- [SLSA supply-chain framework](https://slsa.dev/)
