---
id: "Image Scanning and Signing"
aliases:
  - Trivy
  - Grype
  - cosign
  - "Container image scanning"
  - "Image signing"
  - "Keyless signing"
tags:
  - security
  - containers
  - ci-cd
type: zettel
status: seedling
area: security
project: ""
created: 2026-12-22
---
# Image Scanning and Signing

**Up:** [[Security MOC]] · [[CI-CD and GitOps MOC]]

## What it is
Two complementary checks on [[Container Image|container images]]:
- **Scanning** answers *"what known problems are inside?"*: OS and language packages matched against vulnerability databases (CVEs), plus misconfigurations and leaked secrets.
- **Signing** answers *"did this image really come from us, unmodified?"*: a cryptographic signature over the image **digest**, checked before deploy.
Both are part of [[Software Supply Chain Security]].

## Scanning
| Tool | Notes |
|---|---|
| **Trivy** (Aqua) | vulnerabilities, misconfigurations, secrets, SBOMs; scans images, filesystems, repos, Kubernetes, IaC[^trivy] |
| Grype (Anchore) | vulnerability scanner, pairs with Syft for SBOMs |
| registry scanners | GHCR/ECR/ACR/Artifact Registry built-ins |
```bash
trivy image --severity HIGH,CRITICAL ghcr.io/org/app:1.2.3
trivy image --format cyclonedx -o sbom.json ghcr.io/org/app:1.2.3   # SBOM
trivy sbom sbom.json                                                  # scan an existing SBOM
```
Run it in CI (fail on new criticals) **and** continuously on deployed images (new CVEs appear for old images).

## Signing with Sigstore cosign
- **Keyless** signing: the signer authenticates with [[OIDC]] (e.g. a [[GitHub Actions]] workflow identity); Fulcio issues a short-lived certificate binding an ephemeral key to that identity; the signature is logged in **Rekor**, a transparency log[^keyless]. No long-lived signing key to leak or rotate.
- Verify by **identity**, not key: "signed by workflow `release.yml` in repo X".
```bash
cosign sign ghcr.io/org/app@sha256:…            # keyless in CI
cosign verify ghcr.io/org/app@sha256:… \
  --certificate-identity-regexp 'https://github.com/org/app/.github/workflows/release.yml@.*' \
  --certificate-oidc-issuer https://token.actions.githubusercontent.com
```
- Enforce at admission with a policy engine (Sigstore policy-controller, Kyverno `verifyImages`).
- GitHub's artifact attestations (`gh attestation verify`) use the same Sigstore machinery; that's how ledge-rs's images are verified.

## Gotchas
- **Sign and deploy by digest** (`@sha256:…`), never by tag: tags move.
- Scanners report a lot of unfixable or irrelevant CVEs; triage with VEX statements or allowlists, and prefer minimal images ([[Distroless Images]]) to shrink the noise.
- A signature proves origin, not safety; you still scan.

## Related
- [[Software Supply Chain Security]]
- [[Container Image]]
- [[Pod Security Standards]]
- [[Digital Signature]]

## References
[^trivy]: GitHub, [aquasecurity/trivy](https://github.com/aquasecurity/trivy).
[^keyless]: Sigstore docs, [Keyless signing overview](https://docs.sigstore.dev/cosign/signing/overview/).
- Sigstore docs, [Verifying signatures](https://docs.sigstore.dev/cosign/verifying/verify/)
- Kyverno docs, [Verify Images](https://kyverno.io/docs/policy-types/cluster-policy/verify-images/overview/)
