---
id: "OWASP Top 10"
aliases:
  - OWASP
tags:
  - security
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-15
---
# OWASP Top 10

**Up:** [[Security MOC]]

## What it is
A periodically updated awareness list of the most critical web app security risks, from the Open Worldwide Application Security Project.

## 2021 list[^owasp] (verify against the latest edition)
1. **Broken Access Control**: users acting outside their permissions
2. **Cryptographic Failures**: weak/missing encryption, see [[TLS]]
3. **Injection**: SQLi, command injection, XSS
4. **Insecure Design**
5. **Security Misconfiguration**: default creds, verbose errors, open buckets
6. **Vulnerable & Outdated Components**: unpatched deps/images
7. **Identification & Authentication Failures**
8. **Software & Data Integrity Failures**: unsigned updates, CI/CD supply chain
9. **Security Logging & Monitoring Failures**, see [[Observability]]
10. **SSRF** (Server-Side Request Forgery): e.g. hitting cloud metadata `169.254.169.254`

## DevOps angle
- [[WAF]] mitigates parts of #3, #10; scanning in [[CI-CD]] covers #6, #8; [[Secrets Management]] covers #2/#5.

## Related
- [[Session Cookies and CSRF]] · [[Server-Side Rendering]] (escape by default)
- [[WAF]]

## References
[^owasp]: OWASP, [Top 10](https://top10.owasp.org/).
- [OWASP Top 10](https://top10.owasp.org/)
- [OWASP Top 10 for LLM Applications](https://genai.owasp.org/llm-top-10/)
