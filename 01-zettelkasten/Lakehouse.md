---
id: Lakehouse
aliases:
  - "Data lakehouse"
  - "Medallion architecture"
tags:
  - data
  - concept
type: zettel
status: seedling
area: data
project: ""
created: 2026-12-15
---
# Lakehouse

**Up:** [[Data Engineering MOC]]

## What it is
An architecture that puts **warehouse features** (ACID, schemas, SQL performance, governance) **on top of a data lake** (cheap object storage with open file formats). Enabled by open table formats like [[Delta Lake]] and Iceberg.

## Evolution
1. **Data warehouse**: structured, fast SQL, expensive, proprietary (classic [[Snowflake]] use)
2. **Data lake**: cheap, any data, but a "data swamp": no transactions or schema
3. **Lakehouse**: one copy of data in open formats, multiple engines ([[Apache Spark]], [[Polars]], DuckDB, warehouses) on top

## Medallion architecture
| Layer | Content |
|---|---|
| **Bronze** | raw ingested data, as-is |
| **Silver** | cleaned, deduplicated, conformed |
| **Gold** | business-level aggregates / data marts |

## ETL vs ELT
- **ETL**: transform before loading (classic)
- **ELT**: load raw data, transform inside the platform (modern, e.g. dbt on [[Snowflake]]/[[Databricks]])

## Related
- [[Delta Lake]]
- [[Unity Catalog]]
- [[Databricks]]

## References
- [Armbrust et al., Lakehouse (CIDR 2021)](https://www.cidrdb.org/cidr2021/papers/cidr2021_paper17.pdf)
- [Databricks: Medallion architecture](https://www.databricks.com/blog/what-is-medallion-architecture)
- [Apache Iceberg](https://iceberg.apache.org/)
