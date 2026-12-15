---
id: Databricks
aliases:
  - "Databricks Lakehouse"
  - DABs
  - "Databricks Asset Bundles"
tags:
  - data
  - tools
type: zettel
status: seedling
area: data
project: ""
created: 2026-12-15
---
# Databricks

**Up:** [[Data Engineering MOC]]

## What it is
A managed data and AI platform built by the creators of [[Apache Spark]], [[Delta Lake]] and MLflow. It implements the [[Lakehouse]] architecture: your data lives as Delta tables in **your own** cloud storage, and Databricks provides compute, governance ([[Unity Catalog]]) and tooling on top.

## Key concepts
| Concept | What it means |
|---|---|
| **Workspace** | the UI/API environment (notebooks, jobs, repos) |
| **All-purpose clusters** | interactive Spark clusters for notebooks |
| **Job clusters** | ephemeral clusters per job run (cheaper) |
| **SQL warehouses** | SQL-optimized compute for BI and the SQL editor (Photon engine, serverless option) |
| **Serverless compute** | Databricks-managed compute for notebooks/jobs/pipelines |
| **Jobs / Lakeflow Jobs** (formerly Workflows) | orchestration of tasks (notebooks, Python, SQL, dbt) |
| **Lakeflow Declarative Pipelines** (formerly Delta Live Tables, DLT)[^lakeflow] | declarative ETL with expectations (data quality rules) |
| **[[Unity Catalog]]** | governance: `catalog.schema.table`, permissions, lineage |
| **Photon** | vectorized C++ query engine |
| **MLflow** | experiment tracking, model registry |

## DevOps angle
- **Databricks Asset Bundles (DABs)**: declare jobs, pipelines and clusters in YAML (`databricks.yml`) and deploy per target environment. This is [[CI-CD]] for Databricks:
  ```bash
  databricks bundle init
  databricks bundle validate -t dev
  databricks bundle deploy -t prod
  databricks bundle run -t prod my_job
  ```
- **Databricks CLI** (`databricks`), auth via OAuth/service principals (not personal tokens in CI).
- **[[Terraform]]** provider `databricks/databricks` for workspaces, UC objects, clusters, permissions.
- Git folders (Repos) for notebook version control.
- External tools can talk to it: [[Dagster]] (`dagster-databricks`), my [[dagster-delta]] Unity Catalog IO manager via SQL warehouses.

## Gotchas
- Cluster costs: use cluster policies, autotermination, and job clusters instead of all-purpose clusters for production.
- DBU (Databricks Unit) pricing differs per compute type; serverless is simpler but watch the bill.
- Lots of renaming in recent years (DLT → Lakeflow Declarative Pipelines, Workflows → Lakeflow Jobs): docs and blog posts use both names.

## Related
- [[Snowflake]] (comparison there)
- [[Apache Spark]]
- [[Delta Lake]]
- [[Unity Catalog]]

## References
[^lakeflow]: Databricks docs, [Lakeflow Declarative Pipelines](https://docs.databricks.com/aws/en/ldp).
- [Databricks docs](https://docs.databricks.com/)
- [Databricks Asset Bundles](https://docs.databricks.com/aws/en/dev-tools/bundles/)
- [Databricks Terraform provider](https://registry.terraform.io/providers/databricks/databricks/latest/docs)
