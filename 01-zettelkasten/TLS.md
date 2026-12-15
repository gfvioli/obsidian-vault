---
id: TLS
aliases:
  - SSL
  - "HTTPS certificates"
  - "TLS handshake"
tags:
  - networking
  - security
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-15
---
# TLS

**Up:** [[Networking MOC]] · [[Security MOC]]

## What it is
Transport Layer Security: encryption + integrity + server authentication on top of TCP. (SSL is the deprecated predecessor; use TLS 1.2+, ideally 1.3.)

## Certificates in one paragraph
A cert binds a public key to names (SANs), signed by a **CA**. Clients trust a chain: leaf → intermediate(s) → root (in the trust store). **SNI** lets one IP serve many certs.

## Where to terminate TLS
| Option | Notes |
|---|---|
| At the [[Load Balancer]] / [[Ingress]] | simplest; traffic inside is plain unless re-encrypted |
| Passthrough to the pod | end-to-end, but no L7 routing/[[WAF]] at the edge |
| Re-encrypt / [[mTLS]] internally | [[Service Mesh]] does this transparently |

## Commands
```bash
openssl s_client -connect example.com:443 -servername example.com </dev/null | openssl x509 -noout -dates -subject -ext subjectAltName
curl -vI https://example.com
```

## Gotchas
- Missing intermediate cert works in browsers but breaks `curl`/apps.
- Expired certs are the classic outage → automate with [[cert-manager]] and alert on expiry.

## Related
- [[mTLS]]
- [[cert-manager]]
- [[HTTP]]

## References
- [RFC 8446: TLS 1.3](https://www.rfc-editor.org/info/rfc8446/)
- [Cloudflare: What is TLS?](https://www.cloudflare.com/learning/ssl/transport-layer-security-tls/)
- [The Illustrated TLS 1.3 Connection](https://tls13.xargs.org/)
