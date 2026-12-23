---
id: Prometheus
aliases:
  - PromQL
  - prometheus
tags:
  - observability
  - tools
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-15
---
# Prometheus

**Up:** [[Observability MOC]]

## What it is
A CNCF time-series database + monitoring system. It **pulls (scrapes)** `/metrics` endpoints, stores samples labeled by key/value pairs, evaluates alert rules, and sends alerts to **Alertmanager**.

## Metric types
counter (only goes up), gauge, histogram, summary

## PromQL basics
```promql
rate(http_requests_total{job="web"}[5m])                                  # req/s
sum by (status) (rate(http_requests_total[5m]))
histogram_quantile(0.99, sum by (le) (rate(http_request_duration_seconds_bucket[5m])))
up == 0                                                                    # targets down
```

## In Kubernetes
**kube-prometheus-stack** ([[Helm]] chart): Prometheus Operator + Alertmanager + [[Grafana]] + node-exporter + kube-state-metrics. Targets are declared with `ServiceMonitor`/`PodMonitor` CRDs, see [[Operators and CRDs]].

## Gotchas
- **High cardinality** (user IDs, request IDs as labels) kills Prometheus.
- Always `rate()` a counter before summing.
- Long-term/HA storage: Thanos, Mimir, VictoriaMetrics.

## Related
- [[Prometheus Alerting]]: rules, Alertmanager, Operator CRDs
- [[Grafana]]
- [[Observability]]

## References
- [Prometheus docs](https://prometheus.io/docs/introduction/overview/)
- [PromQL basics](https://prometheus.io/docs/prometheus/latest/querying/basics/)
- [kube-prometheus-stack chart](https://github.com/prometheus-community/helm-charts/tree/main/charts/kube-prometheus-stack)
