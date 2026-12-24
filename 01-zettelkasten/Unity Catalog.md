---
id: "Unity Catalog"
aliases:
  - UC
  - "Databricks Unity Catalog"
tags:
  - data
  - security
type: zettel
status: seedling
area: data
project: ""
created: 2026-12-15
---
# Unity Catalog

**Up:** [[Data Engineering MOC]]

## What it is
The governance layer of [[Databricks]] (also open-sourced as Unity Catalog OSS): a central metastore for tables, volumes, models and functions, with permissions, lineage and auditing across workspaces.

## Key concepts
- **Three-level namespace**: `catalog.schema.table` (e.g. `prod.sales.orders`)
- **Managed tables** (UC manages the storage location and lifecycle) vs **external tables** (data in your own path)
- **Storage credentials** + **external locations**: how UC is allowed to touch cloud storage
- **Volumes**: governed access to non-tabular files
- **Grants**: `GRANT SELECT ON TABLE prod.sales.orders TO \`analysts\``, a similar idea to [[Kubernetes RBAC]]
- Automatic **lineage** and audit logs

## Accessing from outside Databricks
SQL warehouses (via `databricks-sql-connector`), or credential vending for direct storage access. My [[dagster-delta]] repo has a `dagster-unity-catalog-polars` IO manager that reads UC tables into [[Polars]] through a SQL warehouse with refreshing tokens.

## DevOps angle
Manage catalogs, schemas and grants with [[Terraform]] (`databricks` provider) instead of clicking.

## Related
- [[Delta Lake vs Apache Iceberg]]: Unity Catalog's Iceberg REST API
- [[Ontology]]: business concepts on top of the catalog
- [[Databricks]]
- [[Delta Lake]]
- [[Secrets Management]]

## References
- [Databricks: What is Unity Catalog?](https://docs.databricks.com/aws/en/data-governance/unity-catalog/)
- [Unity Catalog OSS](https://unitycatalog.io/)
