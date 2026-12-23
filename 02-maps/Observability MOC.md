---
id: "Observability MOC"
aliases:
  - "O11y MOC"
  - "Monitoring MOC"
tags:
  - moc
  - observability
type: moc
status: budding
area: ""
project: ""
created: 2026-12-15
---
# Observability MOC

**Up:** [[DevOps MOC]]

## Concepts
- [[Observability]]: metrics, logs, traces (the three pillars)

## Tools
- [[Prometheus]]: metrics
- [[Grafana]]: dashboards (and Loki for logs, Tempo for traces)
- [[OpenTelemetry]]: vendor-neutral instrumentation
- [[btop]]: local machine monitoring
- [[Agent Observability and Evals]]: tracing and evaluating AI agents

## Agent additions (2026-12-22)
- [[Prometheus Alerting]]: rules, `for`, PrometheusRule/ServiceMonitor, symptom and staleness alerts (touches your open question on alerting philosophy)
- [[SLOs and Error Budgets]]: SLI/SLO/SLA, burn-rate alerts (your open question on SLOs)
- [[Structured Logging]]: JSON logs, request ids, levels

## Open questions
- [ ] SLI / SLO / error budgets: write a note
- [ ] Alerting philosophy: alert on symptoms, not causes

## References
- [OpenTelemetry](https://opentelemetry.io/)
- [Prometheus](https://prometheus.io/)
- [Google SRE book](https://sre.google/sre-book/table-of-contents/)
