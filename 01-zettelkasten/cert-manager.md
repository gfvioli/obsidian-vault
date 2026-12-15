---
id: cert-manager
aliases:
  - certmanager
  - "Let's Encrypt"
  - ACME
tags:
  - security
  - k8s
  - tools
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-15
---
# cert-manager

**Up:** [[Security MOC]] · [[Kubernetes MOC]]

## What it is
A Kubernetes operator ([[Operators and CRDs]]) that issues and renews [[TLS]] certificates automatically: Let's Encrypt (ACME), Vault, private CAs, self-signed.

## Key CRDs
- `Issuer` / `ClusterIssuer`: how to get certs
- `Certificate`: what you want (result stored in a Secret)
- Auto-created from an [[Ingress]] annotation or [[Gateway API]] listeners

## ACME challenges
- **HTTP-01**: proves control by serving a token on port 80 (needs public reachability; no wildcards)
- **DNS-01**: proves control via a [[DNS]] TXT record (supports wildcards and internal-only services; needs DNS API creds)

## Example
```yaml
apiVersion: cert-manager.io/v1
kind: ClusterIssuer
metadata: { name: letsencrypt }
spec:
  acme:
    server: https://acme-v02.api.letsencrypt.org/directory
    email: me@example.com
    privateKeySecretRef: { name: letsencrypt-account }
    solvers:
      - http01:
          ingress: { ingressClassName: nginx }
```

## Gotchas
- Test with the Let's Encrypt **staging** server first (rate limits!).
- Debug chain: `Certificate` → `CertificateRequest` → `Order` → `Challenge` (`kubectl describe` each).

## Related
- [[TLS]]
- [[Ingress]]
- [[App of Apps Pattern]] (deploy early with sync waves)

## References
- [cert-manager docs](https://cert-manager.io/docs/)
- [cert-manager: Troubleshooting](https://cert-manager.io/docs/troubleshooting/)
- [Let's Encrypt: Challenge types](https://letsencrypt.org/docs/challenge-types/)
- [Let's Encrypt: Staging environment](https://letsencrypt.org/docs/staging-environment/)
