---
id: "Structured Logging"
aliases:
  - "JSON logs"
  - "Request ID"
  - "Correlation ID"
  - "Log levels"
tags:
  - observability
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-22
---
# Structured Logging

**Up:** [[Observability MOC]]

## What it is
Emitting log events as **key/value records** (usually one JSON object per line) instead of free-text sentences, so machines can filter, aggregate and join them without regexes.

```
text:  2026-12-22 10:01:02 WARN merge into main failed for run-42 after 3 retries
json:  {"ts":"2026-12-22T10:01:02Z","level":"WARN","msg":"merge failed","repo":"sales",
        "branch":"main","source":"run-42","retries":3,"request_id":"7f3c…"}
```

## Principles
- **Logs are an event stream to stdout**; the platform collects and routes them (Twelve-Factor)[^12f]. On Kubernetes: stdout → node agent (Fluent Bit, Vector, Alloy) → Loki/Elasticsearch/cloud logging.
- **Stable field names** (`repo`, `principal`, `route`) beat interpolated strings.
- **Correlation IDs**: a `request_id` on every line of a request (and in the response header) lets you follow one request across services; trace ids ([[OpenTelemetry]]) generalize this.
- **Levels with meaning**: ERROR = someone should look, WARN = degraded but handled, INFO = business events, DEBUG = off in production.
- **Human format locally, JSON in production**: same events, two renderings.

## Example: Rust `tracing`
```rust
tracing::info!(repo = %repo, branch = %branch, commit = %id, "merged");
```
ledge-server does this: `text` logs for humans, `json` in production (`tracing-subscriber` with flattened fields), an `x-request-id` header set and propagated on every request, and a dedicated `ledge::audit` log target whose JSON lines double as an audit stream ([[Hash Chain]])[^ledge].

## Gotchas
- **Never log secrets or personal data**; scrub tokens and passwords at the source.
- High-cardinality fields are fine in logs (that's what logs are for) but **not** as metric labels ([[Prometheus]]).
- Log volume costs money; sample DEBUG, rate-limit repeated warnings (ledge-rs logs a rate-limited principal once per minute, not per request).

## Related
- [[Observability]]
- [[OpenTelemetry]]
- [[Grafana]]: Loki for logs
- [[jq and yq]]: reading JSON logs in the terminal

## References
[^12f]: The Twelve-Factor App, [XI. Logs](https://12factor.net/logs).
[^ledge]: ledge-rs, [design 0002: Operations](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/design/0002-service.md) and [design 0012: Audit log sinks](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/design/0012-audit-log.md).
- tracing, [docs.rs](https://docs.rs/tracing/latest/tracing/)
- OpenTelemetry, [Logs data model](https://opentelemetry.io/docs/specs/otel/logs/data-model/)
