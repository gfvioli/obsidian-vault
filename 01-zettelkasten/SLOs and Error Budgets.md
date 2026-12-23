---
id: "SLOs and Error Budgets"
aliases:
  - SLO
  - SLI
  - SLA
  - "Error budget"
  - "Burn rate"
tags:
  - observability
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-22
---
# SLOs and Error Budgets

**Up:** [[Observability MOC]]

## What it is
The SRE way to decide **how reliable a service needs to be**, and to act on it with numbers instead of gut feeling[^slo].

| Term | Meaning | Example |
|---|---|---|
| **SLI** (indicator) | a measured ratio of good events to all events | % of API requests answered without 5xx in < 1 s |
| **SLO** (objective) | the target for an SLI over a window | 99.9% over 30 days |
| **SLA** (agreement) | a contract with consequences if missed | refunds below 99.5% |
| **Error budget** | 100% − SLO: how much badness you're *allowed* | 0.1% of requests ≈ 43 min of full outage per 30 days |

## Why the budget is the useful part
100% is the wrong target: users can't tell 99.99% from 100%, and chasing it freezes releases. The budget turns reliability into a shared currency:
- budget left → ship features, take risks;
- budget burned → slow down, fix reliability.
"An error budget is just an SLO for meeting other SLOs"[^slo].

## Alerting on SLOs: burn rate
Instead of "error rate > 5%", alert on **how fast the budget is being consumed**. Burn rate 1 = you'd use exactly the budget over the window; burn rate 14.4 over 1 h = 2% of a 30-day budget gone in an hour, page someone. Multi-window, multi-burn-rate alerts (fast window to page, slow window to ticket) give both quick detection and few false alarms[^workbook].

## Applying it to ledge-rs (sketch, not in the project yet)
| SLI | From the chart's metrics |
|---|---|
| availability | non-5xx share of `ledge_http_requests_total` (excluding `429`, which is the client's doing) |
| latency | share of requests under a threshold from `ledge_http_request_duration_seconds` buckets, per route class (reads vs merges) |
| data integrity | `ledge_fsck_problems == 0` (a binary SLO: any violation is an incident) |
Merges into a hot branch would need their own latency SLO: their tail is dominated by [[Merge Queue|contention]], not by the server. ledge-rs's current alerts ([[Prometheus Alerting]]) are threshold-based; burn-rate rules would be the SLO-style evolution.

## Gotchas
- Pick SLIs users feel (success, latency) measured as close to the user as possible (load balancer > app).
- Too many SLOs = none matter. Start with one or two per user journey.
- Exclude what users caused (4xx, rate limits) or you'll burn budget on abusive clients.

## Related
- [[Prometheus Alerting]]
- [[Observability]]
- [[Prometheus]]

## References
[^slo]: Google SRE book, [Service Level Objectives](https://sre.google/sre-book/service-level-objectives/).
[^workbook]: Google SRE workbook, [Alerting on SLOs](https://sre.google/workbook/alerting-on-slos/).
- Google SRE workbook, [Implementing SLOs](https://sre.google/workbook/implementing-slos/)
