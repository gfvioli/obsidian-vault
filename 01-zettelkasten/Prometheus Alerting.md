---
id: "Prometheus Alerting"
aliases:
  - "Alerting rules"
  - PrometheusRule
  - ServiceMonitor
  - Alertmanager
  - promtool
tags:
  - observability
  - k8s
type: zettel
status: seedling
area: devops
project: ledge-rs
created: 2026-12-22
---
# Prometheus Alerting

**Up:** [[Observability MOC]] · [[ledge-rs MOC]]

## What it is
[[Prometheus]] evaluates **alerting rules** (PromQL expressions) on a schedule; every series the expression returns is an active alert. Alerts go to **Alertmanager**, which groups, silences and routes them (Slack, PagerDuty, email)[^rules].

```yaml
- alert: LedgeHighErrorRate
  expr: |
    sum(rate(ledge_http_requests_total{status=~"5.."}[10m]))
      / sum(rate(ledge_http_requests_total[10m])) > 0.05
  for: 10m                     # must stay true this long before firing
  labels: {severity: warning}
  annotations: {summary: "ledge-server answers with 5xx errors"}
```
- `for`: wait before firing (filters blips); `keep_firing_for`: keep firing a while after it clears (filters flapping).
- `labels.severity` drives routing; `annotations` are the human text.

## With the Prometheus Operator (kube-prometheus-stack)
Configuration becomes [[Operators and CRDs|custom resources]]:
| CRD | Declares |
|---|---|
| `ServiceMonitor` / `PodMonitor` | what to scrape (selects Services/Pods by label) |
| `PrometheusRule` | recording and alerting rules |
Gotcha: Prometheus only picks up resources whose **labels match its selectors** (often `release: kube-prometheus-stack`), the #1 "my alerts don't load" cause.

## ledge-rs's alerts (from its Helm chart)[^ledge]
| Alert | Severity | Fires when | Pattern |
|---|---|---|---|
| `LedgeDown` | critical | no pod scraped successfully for 5 min | `absent(up{…} == 1)` |
| `LedgeHighErrorRate` | warning | > 5% 5xx over 10 min | error ratio |
| `LedgeSlowRequests` | warning | a route's p99 > 5 s for 15 min | `histogram_quantile(0.99, …)` by route |
| `LedgeFsckProblems` | critical | the integrity check found problems | `max by (repo) (ledge_fsck_problems) > 0` |
| `LedgeFsckStale` | warning | no integrity check for 48 h | `time() - last_run > 48h`: a **dead man's switch** |
Thresholds are chart values (set to `""` to drop an alert; `extraRules` to add). Rules and dashboard queries are checked with **promtool** in CI. The chart also ships a [[Grafana]] dashboard as a ConfigMap picked up by the Grafana sidecar.

## Patterns worth stealing
- **Alert on symptoms** users feel (errors, latency), not causes (CPU).
- **Staleness alerts** for batch jobs: alert when a CronJob *stopped reporting*, not only when it reports failure.
- `absent()` catches "the target vanished entirely", which `up == 0` can't.
- Aggregate gauges emitted by whichever replica ran a job with `max by (…)`.
- Keep label cardinality low (ledge's rate-limit metric has no principal label).

## Example
```bash
promtool check rules rules.yaml
promtool test rules tests.yaml          # unit-test alerts against synthetic series
```

## Related
- [[SLOs and Error Budgets]]: burn-rate alerting
- [[Prometheus]]
- [[Observability]]
- [[Helm]]
- [[ledge-rs Security Model]]: integrity alerts (`ledge_integrity_rejected_total`)

## References
[^rules]: Prometheus docs, [Alerting rules](https://prometheus.io/docs/prometheus/latest/configuration/alerting_rules/).
[^ledge]: ledge-rs, [Deploying: Monitoring](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/deploying.md#monitoring) and [chart `prometheusrule.yaml`](https://github.com/guarapiche-labs/ledge-rs/blob/main/deploy/helm/ledge/templates/prometheusrule.yaml).
- Prometheus Operator, [API reference (ServiceMonitor, PrometheusRule)](https://prometheus-operator.dev/docs/api-reference/api/)
- Prometheus docs, [Unit testing for rules](https://prometheus.io/docs/prometheus/latest/configuration/unit_testing_rules/)
- Google SRE book, [Monitoring Distributed Systems](https://sre.google/sre-book/monitoring-distributed-systems/)
