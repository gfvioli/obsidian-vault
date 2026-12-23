---
id: "Operators and CRDs"
aliases:
  - Operator
  - CRD
  - "Custom Resource"
tags:
  - k8s
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-15
---
# Operators and CRDs

**Up:** [[Kubernetes MOC]]

## What it is
- **CRD** (CustomResourceDefinition): teaches the API server a new `kind` (e.g. `Certificate`, `Application`).
- **Operator** = CRD + a custom controller running a [[Reconciliation Loop]] that encodes operational knowledge (install, upgrade, backup, failover).

## Examples I already use
- [[ArgoCD]]: `Application`, `AppProject`
- [[cert-manager]]: `Certificate`, `Issuer`
- [[Prometheus]] Operator: `ServiceMonitor`, `PrometheusRule`
- [[Gateway API]] itself is a set of CRDs
- CloudNativePG, Strimzi (Kafka), External Secrets

## Related
- [[Prometheus Alerting]]: ServiceMonitor and PrometheusRule are CRDs
- [[Kubernetes Architecture]]
- [[Reconciliation Loop]]

## References
- [Kubernetes docs: Custom Resources](https://kubernetes.io/docs/concepts/extend-kubernetes/api-extension/custom-resources/)
- [Kubernetes docs: Operator pattern](https://kubernetes.io/docs/concepts/extend-kubernetes/operator/)
- [OperatorHub.io](https://operatorhub.io/)
