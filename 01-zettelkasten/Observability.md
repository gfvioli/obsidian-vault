---
id: Observability
aliases:
  - o11y
  - Monitoring
  - "Three pillars"
tags:
  - observability
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-15
---
# Observability

**Up:** [[Observability MOC]]

## What it is
The ability to understand a system's internal state from its outputs. **Monitoring** tells you *that* something's wrong; observability helps you ask *why*.

## Three pillars (+1)
| Signal | Answers | Tools |
|---|---|---|
| **Metrics** | how much / how often? (cheap, aggregated) | [[Prometheus]], Mimir, VictoriaMetrics |
| **Logs** | what happened exactly? | Loki, Elasticsearch/OpenSearch |
| **Traces** | where did the time go across services? | Tempo, Jaeger |
| Profiles | which code is hot? | Pyroscope, Parca |

[[OpenTelemetry]] standardizes how to produce all of them; [[Grafana]] visualizes them.

## Methods
- **RED** (services): Rate, Errors, Duration
- **USE** (resources): Utilization, Saturation, Errors
- **Golden signals** (Google SRE): latency, traffic, errors, saturation
- **SLI → SLO → error budget**: alert on user-facing symptoms

## Related
- [[SLOs and Error Budgets]]
- [[Prometheus]]
- [[Grafana]]
- [[OpenTelemetry]]

## References
- [Google SRE book: Monitoring distributed systems](https://sre.google/sre-book/monitoring-distributed-systems/)
- [Brendan Gregg: The USE method](https://www.brendangregg.com/usemethod.html)
- [Google SRE workbook: Implementing SLOs](https://sre.google/workbook/implementing-slos/)
