---
id: "Deployment Strategies"
aliases:
  - "Rolling update"
  - "Blue/green deployment"
  - "Canary deployment"
  - "Progressive delivery"
  - "Recreate strategy"
  - "Feature flags"
tags:
  - ci-cd
  - k8s
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-23
---
# Deployment Strategies

**Up:** [[CI-CD and GitOps MOC]] · [[Kubernetes MOC]]

## What it is
How you replace version N with version N+1 **while users are using the system**. The strategies trade off speed, cost (extra capacity), and how much damage a bad release can do before you notice.

| Strategy | How | Blast radius | Rollback | Extra cost |
|---|---|---|---|---|
| **Recreate** | stop all old, start all new | everyone, plus downtime | redeploy old | none |
| **Rolling** | replace pods a few at a time | grows as the rollout proceeds | roll back (also gradual) | `maxSurge` pods |
| **Blue/green** | run the full new version next to the old, switch traffic at once | everyone at switch time, but instant switch back | flip traffic back | 2× capacity during the switch |
| **Canary** | send a small % of traffic to the new version, increase in steps while metrics look good | the canary % | shift traffic back | small |
| **Feature flags** | deploy code dark, enable per user/segment at runtime | whoever you enable | toggle off | flag system + discipline |

**Progressive delivery** = canary or blue/green **plus automated analysis**: promote on good metrics, abort on bad ones ([[Argo Rollouts]], Flagger).

## In Kubernetes
- A [[Deployment]] does **rolling** (default) or **recreate** natively. Knobs: `maxSurge` (extra pods allowed above `replicas`) and `maxUnavailable` (pods allowed missing below it)[^deploy]. Readiness gates progress ([[Kubernetes Probes]]).
- Blue/green and canary need traffic control: two Services + switching, an [[Ingress]]/[[Gateway API]] with weighted routes, or a [[Service Mesh]]. Controllers like [[Argo Rollouts]] automate it.

## Choosing
- Stateless web service, good tests → **rolling** is usually enough.
- Risky change, high traffic, good metrics → **canary** with automated analysis.
- Need an instant, all-or-nothing switch (and can afford 2×) → **blue/green**.
- Long-lived experiments, per-customer enablement → **feature flags** (decouple deploy from release).

## Gotchas
- **Database migrations** break every strategy if they aren't backward compatible: old and new versions run side by side. Use expand → migrate → contract.
- Canary analysis needs **enough traffic** to be statistically meaningful; at low volume it's guesswork.
- Sticky sessions and caches can pin users to old or new versions unexpectedly.

## Related
- [[Argo Rollouts]]
- [[Deployment]]
- [[GitOps]]
- [[SLOs and Error Budgets]]: what canary analysis should check

## References
[^deploy]: Kubernetes docs, [Deployments: rolling update](https://kubernetes.io/docs/concepts/workloads/controllers/deployment/#rolling-update-deployment).
- Martin Fowler, [BlueGreenDeployment](https://martinfowler.com/bliki/BlueGreenDeployment.html)
- Martin Fowler, [CanaryRelease](https://martinfowler.com/bliki/CanaryRelease.html)
- Martin Fowler (Pete Hodgson), [Feature Toggles](https://martinfowler.com/articles/feature-toggles.html)
