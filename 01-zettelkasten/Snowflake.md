---
id: Snowflake
aliases:
  - "Snowflake Data Cloud"
  - snowsql
  - "Snowflake CLI"
tags:
  - data
  - tools
type: zettel
status: seedling
area: data
project: ""
created: 2026-12-15
---
# Snowflake

**Up:** [[Data Engineering MOC]]

## What it is
A fully managed cloud data warehouse (SaaS on AWS/Azure/GCP). Its key idea is **separating storage from compute**: data lives once in cloud object storage (compressed columnar **micro-partitions**), and any number of independent **virtual warehouses** (compute clusters) query it.

## Key concepts
| Concept | What it means |
|---|---|
| **Virtual warehouse** | compute cluster (XS → 6XL), billed in **credits** per second (60 s minimum), with auto-suspend/resume |
| **Multi-cluster warehouse** | scales *out* for concurrency (vs. a bigger size, which scales *up* for heavy queries) |
| **Micro-partitions** | immutable 50–500 MB (uncompressed) columnar files; pruning via min/max metadata; optional clustering keys |
| **Time Travel** | query/restore data as of a past point (`AT(OFFSET => -3600)`), 1 day by default, up to 90 on Enterprise[^timetravel] |
| **Zero-copy cloning** | `CREATE DATABASE dev CLONE prod;` is instant; only changed data costs storage |
| **Stages + COPY INTO** | bulk load from S3/GCS/Azure (external stage) or an internal stage |
| **Snowpipe** | continuous/auto ingestion of files as they land |
| **Streams & Tasks** | CDC on tables + scheduled SQL; **Dynamic Tables** = declarative incremental pipelines |
| **Snowpark** | DataFrame API in Python/Java/Scala that pushes compute down into Snowflake |
| **Iceberg tables** | Snowflake can read/write the open Iceberg table format, see [[Lakehouse]] |

## Access control
Role-based (like [[Kubernetes RBAC]], but for data): `ACCOUNTADMIN` > `SECURITYADMIN` > `SYSADMIN` > custom roles. Grant privileges to roles, roles to users. Use separate roles per environment/team.

## DevOps angle
- **IaC**: official [[Terraform]] provider `snowflakedb/snowflake` for warehouses, databases, roles, grants.
- **CLI**: `snow` (Snowflake CLI, the modern one); `snowsql` is legacy.
- **Schema migrations**: schemachange, or dbt for transformations.
- **Cost control**: auto-suspend 60 s, resource monitors, right-size warehouses, check `QUERY_HISTORY`.
- Auth: key-pair auth for service users instead of passwords, see [[Secrets Management]].

## Snowflake vs Databricks
| [[Snowflake]] | [[Databricks]] |
|---|---|
| SQL-first warehouse, minimal ops | Spark/notebook-first lakehouse, more knobs |
| proprietary storage (plus Iceberg) | open [[Delta Lake]] files in *your* bucket |
| great for BI/analytics teams | great for data engineering + ML |
The gap is closing from both sides.

## Gotchas
- A forgotten warehouse without auto-suspend can burn credits all weekend.
- `SELECT *` on wide tables kills the columnar pruning advantage.

## Related
- [[dbt]]
- [[Databricks]]
- [[Lakehouse]]
- [[Dagster]] (has a `dagster-snowflake` integration with IO managers)

## References
[^timetravel]: Snowflake docs, [Understanding & using Time Travel](https://docs.snowflake.com/en/user-guide/data-time-travel).
- [Snowflake: Key concepts & architecture](https://docs.snowflake.com/en/user-guide/intro-key-concepts)
- [Snowflake: Warehouses](https://docs.snowflake.com/en/user-guide/warehouses-overview)
- [Snowflake: Zero-copy cloning](https://docs.snowflake.com/en/user-guide/object-clone)
- [Snowflake CLI](https://docs.snowflake.com/en/developer-guide/snowflake-cli/index)
- [Terraform provider snowflakedb/snowflake](https://registry.terraform.io/providers/snowflakedb/snowflake/latest/docs)
