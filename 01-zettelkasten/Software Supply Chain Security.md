---
id: "Software Supply Chain Security"
aliases:
  - "Supply chain security"
  - SBOM
  - SLSA
  - "Build provenance"
  - "Trusted publishing"
  - Sigstore
tags:
  - security
  - ci-cd
type: zettel
status: seedling
area: security
project: ledge-rs
created: 2026-12-22
---
# Software Supply Chain Security

**Up:** [[Security MOC]] · [[CI-CD and GitOps MOC]] · [[ledge-rs MOC]]

## What it is
Making sure the software you run is **what its authors built, from the source they published, with the dependencies they declared**. Attacks target the chain rather than the code: a poisoned dependency, a compromised CI runner, a stolen registry token, a typosquatted package.

## The building blocks
| Piece | Answers | Examples |
|---|---|---|
| **SBOM** (software bill of materials) | *what's inside?* every package and version | SPDX, CycloneDX; scan with Trivy/Grype |
| **Provenance** | *how was it built?* from which commit, by which workflow | SLSA provenance, GitHub artifact attestations |
| **Signing / attestation** | *is this statement authentic?* | Sigstore (cosign, keyless via [[OIDC]]) |
| **Trusted publishing** | *who may publish?* without long-lived tokens | PyPI and crates.io accept a CI job's OIDC token |
| **Dependency policy** | *should this dependency be here?* | `cargo deny` (licenses, advisories, sources), Dependabot |
| **Pin by digest** | *will it change under me?* | `image@sha256:…` ([[Content-Addressable Storage]]) |

**SLSA** ("salsa") grades build integrity in levels: Build L1 provenance exists, L2 hosted build platform, L3 hardened builds[^slsa].

## How ledge-rs ships (v0.1 pipeline)[^verify]
- Container image `ghcr.io/guarapiche-labs/ledge-rs`: multi-arch, distroless, with **SBOM (SPDX) and SLSA provenance** attached, plus a **GitHub attestation** you can check:
  ```bash
  gh attestation verify oci://ghcr.io/guarapiche-labs/ledge-rs:0.1.0 --owner guarapiche-labs
  ```
- PyPI and crates.io via **trusted publishing**: no API token stored in the repo; PyPI stores a signed attestation per file (PEP 740).
- `cargo deny check` in CI: permissive licenses only, no yanked crates, only known registries ([[Open Source Licensing]]).
- CodeQL and secret scanning; workflow tools pinned with [[mise]].
- Releases cut by release-please from [[Conventional Commits]].
The same thinking applies to the data: `ledge verify` checks signed commits ([[Digital Signature]]).

## Gotchas
- An SBOM nobody scans is paperwork. Wire it into vulnerability scanning.
- Pin GitHub Actions by commit SHA, not by a movable tag, for third-party actions.
- Provenance proves *where* something was built, not that the source was benign.

## Related
- [[Image Scanning and Signing]]: Trivy and cosign in practice
- [[GitHub Actions]]
- [[Container Image]]
- [[Secrets Management]]
- [[CI-CD]]

## References
[^slsa]: SLSA, [Security levels (v1.0)](https://slsa.dev/spec/v1.0/levels).
[^verify]: ledge-rs, [Verifying releases](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/verifying-releases.md) and [Releasing](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/releasing.md).
- GitHub docs, [Using artifact attestations](https://docs.github.com/en/actions/how-tos/secure-your-work/use-artifact-attestations/use-artifact-attestations)
- PyPI docs, [Trusted publishers](https://docs.pypi.org/trusted-publishers/)
- Sigstore, [Overview](https://docs.sigstore.dev/about/overview/)
