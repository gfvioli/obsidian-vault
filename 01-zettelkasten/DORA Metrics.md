---
id: "DORA Metrics"
aliases:
  - DORA
  - "Four keys"
  - "Software delivery performance"
  - "Deployment frequency"
  - "Change lead time"
  - "Change fail rate"
tags:
  - ci-cd
  - observability
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-22
---
# DORA Metrics

**Up:** [[DevOps MOC]]

## What it is
The research-backed measures of **software delivery performance** from DORA (DevOps Research and Assessment, now at Google Cloud), published yearly in the State of DevOps reports. Originally "the four keys"; DORA's current guide lists **five metrics in two groups**[^dora].

| Group | Metric | Measures |
|---|---|---|
| **Throughput** | Change lead time | commit → running in production |
| | Deployment frequency | how often you deploy |
| | Failed deployment recovery time | time to recover from a deployment that needs immediate intervention |
| **Instability** | Change fail rate | share of deployments needing immediate intervention (rollback, hotfix) |
| | Deployment rework rate | share of deployments that are unplanned, caused by a production incident |

The key research finding: **throughput and stability go together**. Teams that deploy small changes often also fail less and recover faster; speed and safety aren't a trade-off.

## How to measure (roughly)
| Metric | Data source |
|---|---|
| lead time | commit timestamps vs deploy events (CI/CD, [[ArgoCD]] sync history) |
| deploy frequency | deploy events |
| change fail rate / rework | deploys linked to incidents, rollbacks, hotfix labels |
| recovery time | incident open → resolved, for deploy-caused incidents |
Tools: DORA's Four Keys project, or built into many delivery platforms.

## Gotchas
- Measure **teams/services, not individuals**, and use them to improve, not to rank; gamed metrics stop meaning anything (Goodhart's law).
- Deployment frequency for data pipelines or libraries needs a definition (a release? a merged change?).
- They measure delivery, not whether you're building the right thing; pair with product and reliability measures ([[SLOs and Error Budgets]]).

## Related
- [[CI-CD]]
- [[GitOps]]
- [[Platform Engineering vs SRE]]: platforms are often justified with DORA improvements
- [[SLOs and Error Budgets]]

## References
[^dora]: DORA, [DORA's software delivery performance metrics](https://dora.dev/guides/dora-metrics/).
- DORA, [Research and State of DevOps reports](https://dora.dev/research/)
- Forsgren, Humble & Kim, *Accelerate* (IT Revolution, 2018)
