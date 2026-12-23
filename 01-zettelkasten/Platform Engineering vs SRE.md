---
id: "Platform Engineering vs SRE"
aliases:
  - "Platform engineering"
  - "Internal developer platform"
  - IDP
  - SRE
  - "Site reliability engineering"
  - "DevOps vs SRE vs platform engineering"
tags:
  - ci-cd
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-22
---
# Platform Engineering vs SRE

**Up:** [[DevOps MOC]]

## The short version
| | DevOps | SRE | Platform engineering |
|---|---|---|---|
| What it is | a **culture and set of practices**: dev and ops share ownership, automate, ship small and often | a **role/discipline** that runs production with software engineering, defined by Google | a **team that builds an internal product** (the platform) for other engineers |
| Core question | how do we deliver changes fast and safely? | how reliable must this be, and how do we keep it there? | how do we make the right way the easy way for every team? |
| Signature tools | CI/CD, IaC, shared on-call | [[SLOs and Error Budgets]], toil budgets, blameless postmortems | golden paths, self-service portals (e.g. Backstage), paved-road templates |
| Measured by | [[DORA Metrics]] | SLO attainment, toil % | developer adoption and satisfaction, DORA of the teams using it |
They aren't competitors: **DevOps is the goal, SRE is one way to run reliability, platform engineering is one way to scale DevOps** across many teams.

## SRE in one paragraph
"What happens when you ask a software engineer to design an operations team"[^sre]. SREs cap operational toil (Google's target: at most 50% of time), spend the rest on engineering that removes toil, and use error budgets to negotiate release velocity with product teams.

## Platform engineering in one paragraph
A platform is "an integrated collection of capabilities defined and presented according to the needs of the platform's users"[^cncf], such as provisioning, CI/CD, observability, secrets, databases, offered self-service with sensible defaults. The trick is treating it as a **product** with users (developers), not as a ticket queue. Example from this vault: the stack in [[Kubernetes MOC]] + [[CI-CD and GitOps MOC]] (ArgoCD, Helm, Terraform) is what a platform team would package into golden paths.

## Gotchas
- Renaming the ops team "platform" or "SRE" changes nothing by itself.
- A platform nobody chose to use is a mandate, not a product; measure adoption.
- "You build it, you run it" (DevOps) and SRE support models can coexist: SREs often support only services that meet their bar.

## Related
- [[DORA Metrics]]
- [[SLOs and Error Budgets]]
- [[GitOps]]
- [[Infrastructure as Code]]

## References
[^sre]: Google SRE book, [Introduction](https://sre.google/sre-book/introduction/).
[^cncf]: CNCF TAG App Delivery, [Platforms white paper](https://tag-app-delivery.cncf.io/whitepapers/platforms/).
- Google SRE book, [Eliminating Toil](https://sre.google/sre-book/eliminating-toil/)
- Backstage, [What is Backstage?](https://backstage.io/docs/overview/what-is-backstage/)
