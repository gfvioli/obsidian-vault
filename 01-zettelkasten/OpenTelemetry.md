---
id: OpenTelemetry
aliases:
  - OTel
  - "otel collector"
tags:
  - observability
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-15
---
# OpenTelemetry

**Up:** [[Observability MOC]]

## What it is
A CNCF vendor-neutral standard + SDKs + Collector for producing **traces, metrics and logs** (OTLP protocol). Instrument once, send anywhere.

## Pieces
- **SDKs / auto-instrumentation** in your app
- **Collector**: receivers → processors (batch, filter, add k8s attributes) → exporters ([[Prometheus]], Tempo, Loki, Datadog…)
- **Context propagation** (`traceparent` header), which links spans across services

## Related
- [[Structured Logging]]
- [[Observability]]
- [[Grafana]]
- [[Service Mesh]] (can emit spans too)

## References
- [OpenTelemetry docs](https://opentelemetry.io/docs/)
- [OpenTelemetry Collector](https://opentelemetry.io/docs/collector/)
- [W3C Trace Context](https://www.w3.org/TR/trace-context/)
