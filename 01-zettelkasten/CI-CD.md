---
id: CI-CD
aliases:
  - CI/CD
  - "Continuous Integration"
  - "Continuous Delivery"
  - "Continuous Deployment"
tags:
  - ci-cd
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-15
---
# CI-CD

**Up:** [[CI-CD and GitOps MOC]]

## What it is
- **Continuous Integration**: every push is built and tested automatically; merge small and often.
- **Continuous Delivery**: every green build is *releasable*; prod deploy is a button press.
- **Continuous Deployment**: every green build goes to prod automatically.

## A typical pipeline
1. Lint + unit tests
2. Build [[Container Image]] (tag with git SHA)
3. Security scans (SAST, dependency scan, image scan with Trivy)
4. Push to registry
5. Deploy: either **push** (pipeline runs `kubectl`/`helm`) or **pull** ([[GitOps]]: update the config repo and let [[ArgoCD]] sync)

## Push vs pull deployments
| Push (CI deploys) | Pull ([[GitOps]]) |
|---|---|
| CI needs cluster credentials | cluster pulls from Git, no creds leave |
| no drift detection | continuous [[Reconciliation Loop]] |

## Related
- [[DORA Metrics]]
- [[GitHub Actions]]
- [[GitOps]]

## References
- [Martin Fowler: Continuous Integration](https://martinfowler.com/articles/continuousIntegration.html)
- [Martin Fowler: Continuous Delivery](https://martinfowler.com/bliki/ContinuousDelivery.html)
- [DORA research](https://dora.dev/)
- [Trivy (scanner)](https://trivy.dev/)
