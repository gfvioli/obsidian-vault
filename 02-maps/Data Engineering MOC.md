---
id: "Data Engineering MOC"
aliases:
  - "Data MOC"
  - "DataOps MOC"
tags:
  - moc
  - data
type: moc
status: budding
area: ""
project: ""
created: 2026-12-15
---
# Data Engineering MOC

**Up:** [[DevOps MOC]]

DataOps = DevOps practices ([[CI-CD]], [[Infrastructure as Code]], [[Observability]], version control) applied to data pipelines and data platforms.

## Concepts
- [[Lakehouse]]: warehouse features on top of a data lake
- Table formats: [[Delta Lake]] (also Iceberg, Hudi: *to write*)
- File & memory formats: [[Parquet]] (disk) ↔ [[Apache Arrow]] (memory)
- Governance: [[Unity Catalog]]
- Data versioning: [[LakeFS]]
- Semantics for AI: [[Ontology]], [[RAG]] (see [[Agentic AI MOC]])
- ETL vs ELT, medallion architecture (bronze/silver/gold): see [[Lakehouse]]

## Platforms
- Cloud-native stacks: [[Cloud Data Platforms]] (Redshift / Fabric / BigQuery) on [[Object Storage]] (S3 / ADLS / GCS)
- [[Snowflake]]: cloud data warehouse
- [[Databricks]]: Spark-based lakehouse platform

## Compute engines
- [[Polars]]: single-node DataFrames, fast
- [[Apache Spark]]: distributed
- DuckDB: in-process SQL OLAP (*to write*)

## Orchestration
- [[Dagster]]: asset-based orchestrator

## My projects
- [[dagster-delta]]: Dagster IO managers for Delta Lake + Unity Catalog with Polars
- [[Polars]]: contributor (see "My contributions")

## How the pieces fit
```
             orchestrates                       reads/writes
 [[Dagster]] ───────────────► [[Polars]] / [[Apache Spark]] ─────────► [[Delta Lake]] tables
                                                                      (Parquet + _delta_log)
                                                                        on S3/ADLS/GCS
                                                                        versioned by [[LakeFS]]
                                                                        governed by [[Unity Catalog]]
 Serving / SQL: [[Databricks]] SQL warehouses or [[Snowflake]]
```

## Open questions
- [ ] Delta Lake vs Apache Iceberg: where is the industry heading?
- [ ] dbt: where does it fit next to Dagster?
- [ ] Data contracts & data quality checks (Dagster asset checks, Great Expectations, Soda)

## Agent additions (2026-12-22)
- Data versioning deep dive: [[ledge-rs MOC]] (guide: [[ledge-rs From the Ground Up]]), covering [[Data Version Control]], [[Write-Audit-Publish]], [[Prolly Tree]], [[Conditional Writes]]
- My project: [[ledge-rs]]: Git-style version control for data lakes, in Rust
- Python I/O: [[fsspec]] · Rust ↔ Python: [[PyO3]] · Rust I/O: [[object_store]]
- Table formats & engines: [[Apache Iceberg]] · [[DuckDB]] · [[Apache DataFusion]]
- Reviewing data changes: [[Row-Level Diff]]
- More formats & layout: [[Apache Hudi]] · [[Hive Partitioning]]
- Notebooks: [[marimo]]
- Incremental processing: [[Change Data Capture]]
- Your open questions: [[dbt]] (where it fits next to Dagster) · [[Data Contracts and Data Quality]] · [[Delta Lake vs Apache Iceberg]] (where the industry is heading)
- Inside the formats: [[Delta Lake Transaction Log]] · [[Arrow C Data Interface]] (zero-copy between Polars, pyarrow, DuckDB)

## References
- [Fundamentals of Data Engineering (Reis & Housley)](https://www.oreilly.com/library/view/fundamentals-of-data/9781098108298/)
- [Delta Lake](https://delta.io/)
- [Dagster docs](https://dagster.io/docs)
- [Polars docs](https://docs.pola.rs/)
