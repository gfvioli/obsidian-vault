---
id: "Argo Rollouts"
aliases:
  - "Rollout CRD"
  - AnalysisTemplate
  - Flagger
tags:
  - k8s
  - gitops
  - ci-cd
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-23
---
# Argo Rollouts

**Up:** [[CI-CD and GitOps MOC]]

## What it is
A Kubernetes controller and set of CRDs that add **blue-green, canary, canary analysis, experimentation and progressive delivery** on top of what a [[Deployment]] can do. It optionally drives ingress controllers and service meshes to shift traffic gradually[^ro]. Part of the Argo family with [[ArgoCD]], Workflows and Events.

## How it works
You replace a `Deployment` with a **`Rollout`** (same pod template, plus a `strategy`):
```yaml
apiVersion: argoproj.io/v1alpha1
kind: Rollout
spec:
  strategy:
    canary:
      canaryService: app-canary
      stableService: app-stable
      trafficRouting: {nginx: {stableIngress: app}}     # or Istio, Gateway API plugin, ALB, …
      steps:
        - setWeight: 10
        - pause: {duration: 5m}
        - analysis: {templates: [{templateName: success-rate}]}
        - setWeight: 50
        - pause: {}                                       # wait for a manual promote
```
- **AnalysisTemplate**: queries a metrics provider ([[Prometheus]], Datadog, …) and decides pass/fail, e.g. "5xx ratio < 1%"[^analysis]. A failed analysis **aborts and rolls back** automatically.
- Without traffic routing, canary weight is approximated by **replica ratios**.
- `kubectl argo rollouts get rollout app --watch` and a dashboard show progress; `promote` / `abort` by hand.

## Answering the open question: do I need it?
| Situation | Use |
|---|---|
| plain rolling updates are fine | built-in [[Deployment]] |
| want canaries with automatic metric-based rollback | **Argo Rollouts** (or Flagger, the Flux-family equivalent) |
| already on a service mesh | either; both integrate with meshes |
It plays well with [[GitOps]]: ArgoCD syncs the `Rollout` from Git, Rollouts manages the gradual cut-over. (opinion: worth it once you have real traffic and good [[SLOs and Error Budgets|SLIs]] to analyze; before that, a canary has nothing meaningful to measure.)

## Gotchas
- Converting means changing `kind: Deployment` to `Rollout` (or using `workloadRef` to point at an existing Deployment); Helm charts you don't own may need patching.
- Analysis is only as good as the metric; pick symptom metrics users feel ([[Prometheus Alerting]]).
- ArgoCD shows a paused rollout as "Suspended"/progressing; teach the team what that means.

## Related
- [[Deployment Strategies]]
- [[ArgoCD]]
- [[Service Mesh]] · [[Gateway API]]: traffic shifting
- [[Flux CD]]

## References
[^ro]: Argo Rollouts docs, [Overview](https://argo-rollouts.readthedocs.io/en/stable/).
[^analysis]: Argo Rollouts docs, [Analysis & Progressive Delivery](https://argo-rollouts.readthedocs.io/en/stable/features/analysis/).
- Flagger, [docs](https://docs.flagger.app/)
