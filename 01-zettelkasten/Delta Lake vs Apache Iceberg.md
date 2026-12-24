---
id: "Delta Lake vs Apache Iceberg"
aliases:
  - "Delta vs Iceberg"
  - "Table format wars"
  - UniForm
  - "Iceberg REST catalog"
tags:
  - data
type: zettel
status: seedling
area: data
project: ""
created: 2026-12-23
---
# Delta Lake vs Apache Iceberg

**Up:** [[Data Engineering MOC]]

Answers the MOC's open question: "Delta Lake vs Apache Iceberg: where is the industry heading?" Short version (opinion, as of Dec 2026): **the format war turned into convergence**. Iceberg became the neutral interchange format almost every vendor speaks; Delta remains the native format of Databricks; the real competition moved up a layer, to **catalogs**.

## Technical differences (recap)
| | [[Delta Lake]] | [[Apache Iceberg]] |
|---|---|---|
| commit point | next `_delta_log/N.json` (put-if-absent) ([[Delta Lake Transaction Log]]) | catalog swaps a pointer to a new `metadata.json` |
| catalog | optional (log lives with the table) | required (REST, Glue, Polaris, Unity Catalog, …) |
| partitioning | columns or liquid clustering | hidden partitioning, evolvable |
| row-level deletes | deletion vectors | v3 spec: **binary deletion vectors**, plus new types like `variant` and row lineage[^spec] |
| home turf | Databricks | multi-engine: Snowflake, AWS, Google, Trino, Flink, Spark |
Feature lists are converging (deletion vectors, variant types, clustering); the differences are increasingly in **metadata and catalog design**.

## The signals (verified)
- **Databricks bought Tabular**, the company founded by Iceberg's original creators (announced June 4, 2024)[^tabular].
- **Delta UniForm** generates Iceberg (and Hudi) metadata asynchronously for Delta tables, so Iceberg clients read them from **one copy of the data**[^uniform].
- **Unity Catalog speaks the Iceberg REST catalog API**: Spark, Flink and Trino can read and write Unity Catalog-registered Iceberg tables on Databricks[^uc].
- **AWS S3 Tables**: fully managed Apache Iceberg tables built into S3, with automatic compaction and maintenance[^s3t].
- **Snowflake** and **BigQuery** offer native Iceberg tables[^sf][^bq].
- **Apache Polaris**: an open-source catalog for Iceberg ("interoperable, open source catalog for Apache Iceberg")[^polaris].

## So what should I pick?
| Situation | Choice |
|---|---|
| on Databricks / Unity Catalog | Delta (enable UniForm if others need Iceberg reads) |
| multi-engine, multi-vendor, or AWS/Snowflake-centric | Iceberg with a REST catalog |
| Python/Rust-first, small scale ([[Polars]], delta-rs, [[DuckDB]]) | either; delta-rs is very mature, and no catalog is needed (my [[dagster-delta]] uses Delta) |
| upsert-heavy streaming ingestion | also look at [[Apache Hudi]] |
Bet on **the catalog API** (Iceberg REST) more than on the file format: that's where interoperability, governance and lock-in now live.

## Gotchas
- "Reads Iceberg" ≠ "writes Iceberg with full feature support": check each engine's supported spec version and features (v3 support lags).
- Two formats on one copy (UniForm) means one is the **primary writer**; the other is a read-only view generated after commits.
- Versioning *across* tables is outside both formats; that's what [[Data Version Control]] tools ([[LakeFS]], [[ledge-rs]], Nessie) add.

## Related
- [[Delta Lake]] · [[Apache Iceberg]] · [[Apache Hudi]]
- [[Unity Catalog]]
- [[Lakehouse]]

## References
[^spec]: Apache Iceberg, [Table spec: Version 3](https://iceberg.apache.org/spec/).
[^tabular]: Databricks press release, [Databricks Agrees to Acquire Tabular](https://www.databricks.com/company/newsroom/press-releases/databricks-agrees-acquire-tabular-company-founded-original-creators) (June 4, 2024).
[^uniform]: Delta Lake docs, [Universal Format (UniForm)](https://docs.delta.io/delta-uniform/).
[^uc]: Databricks docs, [Access Databricks tables from Apache Iceberg clients](https://docs.databricks.com/aws/en/external-access/iceberg) (updated Dec 2026).
[^s3t]: AWS, [Amazon S3 Tables](https://aws.amazon.com/s3/features/tables/).
[^sf]: Snowflake docs, [Apache Iceberg tables](https://docs.snowflake.com/en/user-guide/tables-iceberg).
[^bq]: Google Cloud, [Apache Iceberg managed tables in BigQuery](https://docs.cloud.google.com/bigquery/docs/biglake-iceberg-tables-in-bigquery).
[^polaris]: GitHub, [apache/polaris](https://github.com/apache/polaris).
