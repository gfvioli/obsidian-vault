---
id: OIDC
aliases:
  - "OpenID Connect"
  - "ID token"
  - JWT
  - JWKS
  - "Bearer token"
tags:
  - security
  - protocol
type: zettel
status: seedling
area: security
project: ledge-rs
created: 2026-12-22
---
# OIDC

**Up:** [[Security MOC]] · [[ledge-rs MOC]]

## What it is
**OpenID Connect**: a standard way for an app to learn **who a user (or workload) is** by trusting an identity provider (IdP: Entra ID, Google, Okta, Keycloak, GitHub Actions, a Kubernetes cluster). It's an identity layer on top of OAuth 2.0[^oidc]. The IdP hands out signed **ID tokens** (JWTs); the app checks the signature and reads the claims.

## The pieces
| Piece | What it is |
|---|---|
| **Issuer** | the IdP's URL (`https://accounts.example.com`) |
| **JWT** | `header.payload.signature`, base64url; payload = claims (`iss`, `sub`, `aud`, `exp`, `groups`…)[^jwt] |
| **JWKS** | the issuer's public keys, fetched from its discovery document; used to verify JWT signatures ([[Digital Signature]]) |
| **Audience (`aud`)** | which app the token is for; an app must reject tokens meant for others |
| **Bearer token** | sent as `Authorization: Bearer <jwt>`; whoever holds it *is* you until it expires |

## How a server validates a token
1. Signature verifies against the issuer's JWKS.
2. `iss` = the configured issuer, `aud` = my audience, not expired.
3. Map claims → a principal (user name, groups) → authorization ([[Kubernetes RBAC|RBAC]]).
No password ever reaches the app.

## Workload identity is OIDC too
[[Workload Identity]] (EKS IRSA, Azure Workload Identity, GitHub Actions → cloud) works because the platform is an OIDC issuer: Kubernetes signs **service-account tokens** that a cloud (or ledge-server) can verify.

## In ledge-rs
`ledge-server --auth on --oidc-issuer … --oidc-audience ledge`[^ledge].
- humans and pipelines send OIDC bearer tokens; group claims can be bound to roles;
- in-cluster pods can authenticate with their **Kubernetes service-account tokens**;
- alternatively **service principals** with access keys (HTTP Basic), managed by ledge itself (secrets stored as Argon2id hashes);
- planned: `ledge login` with the OIDC **device flow** for the CLI.

## Gotchas
- Never skip the `aud` check: a token for another app from the same IdP would otherwise work.
- `--auth none` in ledge-server = everyone is admin. Local experiments only.
- OAuth 2.0 alone is about *authorization to call an API*; OIDC adds *who is the user*.

## Related
- [[Cloud IAM]]
- [[Workload Identity]]
- [[Zero Trust]]
- [[ledge-rs Security Model]]

## References
[^oidc]: OpenID Foundation, [How OpenID Connect Works](https://openid.net/developers/how-connect-works/).
[^jwt]: IETF, [RFC 7519: JSON Web Token](https://www.rfc-editor.org/rfc/rfc7519).
[^ledge]: ledge-rs, [design 0002: The service](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/design/0002-service.md).
- OpenID Foundation, [OpenID Connect Core 1.0](https://openid.net/specs/openid-connect-core-1_0.html)
- Kubernetes docs, [Service account token volume projection](https://kubernetes.io/docs/tasks/configure-pod-container/configure-service-account/#serviceaccount-token-volume-projection)
