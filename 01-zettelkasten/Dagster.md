---
id: Dagster
aliases:
  - dagster
  - "Software-defined assets"
  - Dagster+
tags:
  - data
  - tools
  - orchestration
type: zettel
status: seedling
area: data
project: ""
created: 2026-12-15
---
# Dagster

**Up:** [[Data Engineering MOC]]

## What it is
A data orchestrator built around **assets** (the tables, files and models your pipelines produce) rather than tasks. You declare *what* should exist and how it's computed from upstream assets; Dagster builds the lineage graph, schedules it, and tracks materializations.

## Core concepts
| Concept | Purpose |
|---|---|
| **Asset** (`@asset`) | a persistent data object + the function that computes it; deps inferred from parameters |
| **Definitions** | the code location's registry: assets, resources, schedules, sensors, jobs |
| **Resource** | external service/config injected into assets (DB clients, APIs), environment-swappable |
| **IO manager** | a special resource that handles *storing outputs and loading inputs*, so asset code returns a DataFrame and the IO manager writes it (e.g. to [[Delta Lake]]) |
| **Partitions** | daily/static/dynamic slices of an asset → backfills |
| **Schedules / Sensors** | time-based / event-based triggers |
| **Declarative automation** | `AutomationCondition` (e.g. eager, on_cron) |
| **Asset checks** | data-quality checks attached to assets |
| **Jobs / ops** | lower-level task API (still useful for non-asset work) |
| **Components / `dg` CLI** | newer YAML + CLI project scaffolding layer |

## Example
```python
import dagster as dg
import polars as pl

@dg.asset
def raw_orders() -> pl.DataFrame:
    return pl.read_csv("s3://bucket/orders.csv")

@dg.asset
def daily_revenue(raw_orders: pl.DataFrame) -> pl.DataFrame:
    return raw_orders.group_by("day").agg(pl.col("amount").sum())

defs = dg.Definitions(assets=[raw_orders, daily_revenue])
```
```bash
uv add dagster dagster-webserver
dagster dev        # local UI on :3000
```

## Deployment
- **Dagster+** (managed control plane, serverless or hybrid agents)
- **OSS on [[Kubernetes]]**: official [[Helm]] chart `dagster/dagster` (webserver, daemon, run launcher spawning a k8s Job per run, user-code deployments). It fits nicely with [[ArgoCD]].
- Storage: Postgres for run/event storage in production.

## Gotchas
- Keep heavy imports out of module scope, because code locations are loaded often.
- IO managers decide *where* data goes, so assets stay pure. Mixing manual writes with IO managers gets confusing.

## Related
- [[dbt]] · [[Data Contracts and Data Quality]]: asset checks
- [[dagster-delta]]: my IO managers for Delta Lake/Unity Catalog
- [[Polars]]
- [[Delta Lake]]
- [[Databricks]] / [[Snowflake]] (both have Dagster integrations)

## References
- [Dagster docs](https://dagster.io/docs)
- [Dagster on GitHub](https://github.com/dagster-io/dagster)
- [Dagster Helm chart (deploying on Kubernetes)](https://dagster.io/docs/deployment/oss/deployment-options/kubernetes/deploying-to-kubernetes)
