---
id: "Session Cookies and CSRF"
aliases:
  - CSRF
  - "Cross-site request forgery"
  - SameSite
  - HttpOnly
  - "Session cookie"
tags:
  - security
  - networking
type: zettel
status: seedling
area: security
project: ledge-rs
created: 2026-12-22
---
# Session Cookies and CSRF

**Up:** [[Security MOC]] · [[ledge-rs MOC]]

## What it is
- A **session cookie** keeps a browser logged in: after login the server sets a cookie, and the browser sends it with every request to that site.
- **CSRF** (cross-site request forgery) abuses exactly that: a malicious page makes *your* browser send a request to a site you're logged into (a hidden form posting to `/merge`), and the cookie goes along automatically[^owasp].

## Cookie attributes that matter[^mdn]
| Attribute | Effect |
|---|---|
| `HttpOnly` | JavaScript can't read it (limits damage from XSS) |
| `Secure` | only sent over HTTPS |
| `SameSite=Strict` | not sent on any cross-site request, so forged requests from other sites arrive without the session |
| `SameSite=Lax` | sent on top-level navigation GETs only (the browser default) |
| `Path`, `Max-Age` | scope and lifetime |

## Defenses against CSRF
1. `SameSite` cookies (Strict/Lax).
2. **Anti-CSRF tokens**: a random value in each form that a forger can't know.
3. Don't change state on `GET`.
4. APIs that require an `Authorization` header (not cookies) aren't CSRF-able: browsers don't attach it automatically.

## In ledge-rs[^ui]
- `/ui/login` accepts an access key or an OIDC token; on success the server sets `ledge_session` = `b64(name).admin.expiry.MAC`, a **stateless, signed** cookie (keyed BLAKE3, key from `LEDGE_SESSION_KEY`), so no session store is needed.
- `HttpOnly`, `SameSite=Strict`, `Path=/ui`, `Secure` by default, 8 hours.
- The cookie is **not an API credential**: `/api/v1` still requires `Authorization`.
- The UI is **read-only**, so the only CSRF surface is login/logout, covered by `SameSite=Strict`. UI writes (merge buttons, pull requests) wait for proper CSRF tokens (v0.2).
- All replicas must share `LEDGE_SESSION_KEY` (from a Secret); otherwise sessions break across pods and on restart.

## Gotchas
- A signed cookie can't be revoked before expiry without server state; keep lifetimes short.
- `SameSite` doesn't protect against attacks from *same-site* subdomains.

## Related
- [[Server-Side Rendering]]
- [[OWASP Top 10]]
- [[OIDC]]
- [[Hash Chain]]: the same keyed-MAC idea

## References
[^owasp]: OWASP, [Cross-Site Request Forgery Prevention Cheat Sheet](https://cheatsheetseries.owasp.org/cheatsheets/Cross-Site_Request_Forgery_Prevention_Cheat_Sheet.html).
[^mdn]: MDN, [Set-Cookie](https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Headers/Set-Cookie).
[^ui]: ledge-rs, [design 0003: Web UI (sessions)](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/design/0003-web-ui.md) and [Deploying: Web UI](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/deploying.md).
