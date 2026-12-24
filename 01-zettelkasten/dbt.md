---
id: dbt
aliases:
  - "data build tool"
  - dbt-core
  - "dbt models"
  - "Analytics engineering"
tags:
  - data
  - tools
type: zettel
status: seedling
area: data
project: ""
created: 2026-12-23
---
# dbt

**Up:** [[Data Engineering MOC]]

## What it is
A transformation framework for the **T in ELT**: you write `SELECT` statements (models) in SQL (or Python), and dbt turns them into tables/views in your warehouse or lakehouse, in dependency order, with tests and docs[^dbt]. It brought software practices (version control, modularity, tests, CI) to SQL: "analytics engineering".

```sql
-- models/marts/customer_orders.sql
select c.id, c.name, count(o.id) as orders
from {{ ref('stg_customers') }} c
left join {{ ref('stg_orders') }} o on o.customer_id = c.id
group by 1, 2
```
`ref()` declares dependencies, so dbt builds a DAG and runs models in order.

## Key concepts
| Concept | Meaning |
|---|---|
| model | a `SELECT` materialized as a view, table, incremental table or ephemeral CTE |
| source | raw tables you don't build (declared, freshness-checked) |
| test | `unique`, `not_null`, `accepted_values`, `relationships`, or custom SQL; fails if rows come back |
| model contract | enforced column names/types on a model ([[Data Contracts and Data Quality]]) |
| seed / snapshot | CSVs loaded as tables / SCD type-2 history |
| adapter | the engine it runs on: [[Snowflake]], [[Databricks]], BigQuery, [[DuckDB]], Postgres… |
dbt **doesn't move data or schedule itself**: it compiles SQL and sends it to the engine.

## Answering the open question: where does dbt fit next to Dagster?
They're different layers and combine well:
| | dbt | [[Dagster]] |
|---|---|---|
| Scope | SQL transformations inside one warehouse | orchestration of *everything*: ingestion, Python, ML, dbt, reverse ETL |
| Unit | model | asset |
| Scheduling | none (dbt Cloud adds jobs) | schedules, sensors, declarative automation |
Dagster's dbt integration loads every dbt model **as a Dagster asset**, so dbt lineage joins the rest of the asset graph, and upstream Python assets (e.g. [[Polars]] jobs writing [[Delta Lake]]) can trigger the dbt models that read them[^dagster]. Rule of thumb (opinion): SQL-in-warehouse logic in dbt; everything else, and the overall schedule, in Dagster.

## Gotchas
- Jinja-heavy models get hard to read; keep macros small.
- Incremental models need a correct `unique_key` and late-data strategy, or they silently drift.
- dbt tests run **after** building a model; to keep bad data from consumers, build to a staging schema or combine with [[Write-Audit-Publish]].

## Related
- [[Dagster]]
- [[Lakehouse]]: ETL vs ELT, medallion layers
- [[Data Contracts and Data Quality]]
- [[Snowflake]] · [[Databricks]]

## References
[^dbt]: dbt docs, [What is dbt?](https://docs.getdbt.com/docs/introduction).
[^dagster]: Dagster docs, [Dagster & dbt](https://dagster.io/docs/integrations/libraries/dbt).
- dbt docs, [Model contracts](https://docs.getdbt.com/docs/mesh/govern/model-contracts)
