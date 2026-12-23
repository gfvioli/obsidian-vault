---
id: "DevOps MOC"
aliases:
  - DevOps
tags:
  - moc
type: moc
status: budding
area: ""
project: ""
created: 2026-12-15
---
# DevOps MOC

**Up:** [[Home]]

DevOps is a culture plus a set of practices that shorten the path from *commit* to *running in production*, safely and repeatably. In practice that means automation, small batches, fast feedback, and shared ownership between dev and ops.

## The lifecycle
```
plan → code → build → test → release → deploy → operate → monitor ─┐
  ▲                                                                 │
  └─────────────────────────── feedback ────────────────────────────┘
```

## Domains
- **Run things**: [[Kubernetes MOC]] ([[Container]], [[Docker]], [[Kubernetes]])
- **Ship things**: [[CI-CD and GitOps MOC]] ([[CI-CD]], [[GitOps]], [[ArgoCD]])
- **Provision things**: [[Infrastructure as Code MOC]] ([[Terraform]], [[Ansible]])
- **Connect things**: [[Networking MOC]] ([[DNS]], [[TLS]], [[Load Balancer]])
- **Protect things**: [[Security MOC]] ([[WAF]], [[Secrets Management]], [[Zero Trust]])
- **See things**: [[Observability MOC]] ([[Prometheus]], [[Grafana]], [[OpenTelemetry]])
- **Move data**: [[Data Engineering MOC]] ([[Dagster]], [[Polars]], [[Databricks]], [[Snowflake]], [[LakeFS]])
- **Rent the infrastructure**: [[Cloud Providers MOC]] ([[Cloud Service Name Map]], [[AWS vs Azure vs GCP]])
- **Automate with AI**: [[Agentic AI MOC]] ([[MCP]], [[pi]], [[Google ADK]], [[Microsoft Foundry]])
- **Work faster**: [[Terminal Workflow MOC]] ([[tmux]], [[Neovim]], [[k9s]])

## Key ideas
- **Everything as code**: infra ([[Infrastructure as Code]]), config, policies, dashboards.
- **Declarative over imperative**: describe the desired state and let a controller reconcile it. See [[Reconciliation Loop]].
- **Immutable artifacts**: build once, promote the same [[Container Image]] across envs.
- **Shift left**: test & scan security early in [[CI-CD]].

## Agent additions (2026-12-22)
- Reliability building blocks: [[Idempotency]] · [[Exponential Backoff and Jitter]] · [[SLOs and Error Budgets]] · [[Graceful Shutdown]]
- Recording decisions: [[Architecture Decision Record]]
- A worked example of many of these in one codebase: [[ledge-rs MOC]]
- Your open questions: [[DORA Metrics]] · [[Platform Engineering vs SRE]]

## Open questions
- [ ] DORA metrics: how do I measure my team?
- [ ] Platform engineering vs DevOps vs SRE?

## References
- [DORA: capabilities & metrics](https://dora.dev/)
- [The Twelve-Factor App](https://12factor.net/)
- [Google SRE books](https://sre.google/books/)
- [roadmap.sh: DevOps](https://roadmap.sh/devops)
