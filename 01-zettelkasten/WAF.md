---
id: WAF
aliases:
  - "Web Application Firewall"
  - ModSecurity
  - Coraza
tags:
  - security
  - networking
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-15
---
# WAF

**Up:** [[Security MOC]] · [[Networking MOC]]

## What it is
A **Web Application Firewall** inspects L7 [[HTTP]] traffic and blocks malicious requests (SQLi, XSS, path traversal, bad bots…) *before* they reach the app. Classic network firewalls only see L3/L4 (IPs and ports), see [[OSI Model]].

## How it decides
- **Rule sets / signatures**: e.g. the **OWASP Core Rule Set (CRS)**, mapped largely to the [[OWASP Top 10]]
- **Anomaly scoring**: each matched rule adds to a score; block above a threshold (CRS default)
- **Rate limiting & bot management**, geo/IP reputation
- **Positive security model**: allow only known-good (schema validation), which is stricter and harder to maintain

## Where it runs
| Placement | Examples |
|---|---|
| CDN / edge (SaaS) | Cloudflare, Akamai, Fastly |
| Cloud LB | AWS WAF (on ALB/CloudFront/API GW), Azure Front Door/App Gateway WAF, Google Cloud Armor |
| In-cluster / [[Reverse Proxy]] | ModSecurity or **Coraza** (Go, modern) with NGINX/Envoy/Traefik/Caddy |

## Rollout playbook
1. Start in **detection / log-only** mode
2. Review false positives and tune exclusions per path/param
3. Raise the paranoia level gradually
4. Switch to **blocking**, keep alerting & dashboards ([[Observability]])

## Gotchas
- A WAF is **defense in depth**, not a fix for vulnerable code.
- False positives on JSON APIs and large uploads are common.
- If [[TLS]] is terminated after the WAF, it can't inspect anything.

## Related
- [[OWASP Top 10]]
- [[Reverse Proxy]]
- [[Ingress]]
- [[Zero Trust]]

## References
- [OWASP Core Rule Set](https://coreruleset.org/)
- [OWASP Coraza WAF](https://www.coraza.io/)
- [Cloudflare: What is a WAF?](https://www.cloudflare.com/learning/ddos/glossary/web-application-firewall-waf/)
