---
id: "CI-CD and GitOps MOC"
aliases:
  - "CI/CD MOC"
  - "GitOps MOC"
tags:
  - moc
  - ci-cd
  - gitops
type: moc
status: budding
area: ""
project: ""
created: 2026-12-15
---
# CI-CD and GitOps MOC

**Up:** [[DevOps MOC]]

## Concepts
- [[CI-CD]]: continuous integration / delivery / deployment
- [[GitOps]]: Git as the single source of truth, pull-based deploys
- [[Reconciliation Loop]]
- Deployment strategies (rolling, blue/green, canary): *to write*

## Tools
- [[GitHub Actions]]: CI ([[GitHub CLI]] to watch runs)
- [[ArgoCD]]: GitOps CD for Kubernetes
  - [[ArgoCD Application]]
  - [[App of Apps Pattern]]
- [[Flux CD]]: the alternative GitOps controller
- [[Helm]] / [[Kustomize]]: how manifests are rendered

## Typical flow
```
dev push → GitHub Actions (test, build, scan, push image)
         → bump image tag in config repo
         → ArgoCD detects drift → syncs cluster
```

## Data
- [[LakeFS]]: GitOps-style branching for data
- [[Databricks]] Asset Bundles: CI/CD for Databricks jobs

## Agent additions (2026-12-22)
- Release automation: [[Conventional Commits]] (+ release-please, SemVer)
- Verifying what you ship: [[Software Supply Chain Security]]
- Busy branches: [[Merge Queue]]
- Local guardrails: [[Git Hooks]] (and why CI must repeat them)
- Pipeline security: [[Image Scanning and Signing]] · measuring delivery: [[DORA Metrics]] · testing agents: [[Agent Evals in CI]]
- Your *to write* / open questions: [[Deployment Strategies]] · [[Argo Rollouts]] · [[GitOps Image Promotion]] (Image Updater vs CI committing the tag)

## Open questions
- [ ] Argo Rollouts for canary deployments?
- [ ] Image Updater vs CI committing the tag?

## References
- [OpenGitOps](https://opengitops.dev/)
- [Argo CD docs](https://argo-cd.readthedocs.io/en/stable/)
- [GitHub Actions docs](https://docs.github.com/en/actions)
