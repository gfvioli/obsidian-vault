---
id: Grafana
aliases:
  - "Grafana dashboards"
  - "LGTM stack"
tags:
  - observability
  - tools
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-15
---
# Grafana

**Up:** [[Observability MOC]]

## What it is
A visualization and alerting UI over many data sources: [[Prometheus]], Loki, Tempo, Elasticsearch, SQL…

## The "LGTM" stack (Grafana Labs)
**L**oki (logs) · **G**rafana (UI) · **T**empo (traces) · **M**imir (metrics), with Alloy as the collector ([[OpenTelemetry]]-compatible).

## Tips
- Dashboards as code: provision JSON via ConfigMaps/sidecar or Terraform, see [[GitOps]]
- Use variables (`$namespace`, `$pod`) for reusable dashboards
- Good community dashboards: Node Exporter Full, k8s views from kube-prometheus-stack

## Related
- [[Prometheus]]
- [[Observability]]

## References
- [Grafana docs](https://grafana.com/docs/grafana/latest/)
- [Grafana Loki](https://grafana.com/docs/loki/latest/)
- [Grafana Tempo](https://grafana.com/docs/tempo/latest/)
