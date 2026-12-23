---
id: HTTP
aliases:
  - HTTPS
  - HTTP/2
  - HTTP/3
  - "status codes"
tags:
  - networking
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-15
---
# HTTP

**Up:** [[Networking MOC]]

## What it is
The L7 request/response protocol of the web. HTTPS = HTTP over [[TLS]].

## Versions
- **1.1**: text, one request at a time per connection (keep-alive)
- **2**: binary, multiplexed streams over one TCP connection (gRPC uses it)
- **3**: over QUIC ([[TCP vs UDP|UDP]]), no TCP head-of-line blocking

## Status codes cheat
| Code | Meaning | DevOps reading |
|---|---|---|
| 2xx | OK | |
| 301/302/307/308 | redirect | loops? check `X-Forwarded-Proto` behind a [[Reverse Proxy]] |
| 401 / 403 | not authenticated / not allowed | 403 from a [[WAF]] rule? |
| 404 | not found | wrong Ingress path/host |
| 429 | rate limited | |
| 502 | bad gateway | proxy can't talk to upstream (pod down, wrong port) |
| 503 | unavailable | no healthy endpoints (readiness probes failing) |
| 504 | gateway timeout | upstream too slow |

```bash
curl -sv https://example.com -o /dev/null
curl -H 'Host: app.example.com' http://<lb-ip>/   # test Ingress routing before DNS exists
```

## Related
- [[REST API Design]] · [[OpenAPI]] · [[Session Cookies and CSRF]]
- [[TLS]]
- [[Load Balancer]]
- [[Ingress]]

## References
- [MDN: HTTP](https://developer.mozilla.org/en-US/docs/Web/HTTP)
- [MDN: HTTP status codes](https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Status)
- [RFC 9110: HTTP Semantics](https://www.rfc-editor.org/info/rfc9110/)
