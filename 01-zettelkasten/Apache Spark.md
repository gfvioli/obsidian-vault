---
id: "Apache Spark"
aliases:
  - Spark
  - PySpark
tags:
  - data
  - tools
type: zettel
status: seedling
area: data
project: ""
created: 2026-12-15
---
# Apache Spark

**Up:** [[Data Engineering MOC]]

## What it is
A distributed compute engine for large-scale data processing (batch + Structured Streaming), with DataFrame/SQL APIs in Python (PySpark), Scala, Java and R.

## Architecture
- **Driver**: builds the plan (DAG), schedules tasks
- **Executors**: JVM processes on worker nodes that run tasks on data **partitions**
- **Cluster manager**: standalone, YARN, **[[Kubernetes]]** (spark-submit on k8s / Spark Operator), or managed ([[Databricks]], EMR, Dataproc)

## Key ideas
- **Lazy evaluation**: transformations build a plan; **actions** (`count`, `write`, `collect`) execute it. The Catalyst optimizer is similar in spirit to [[Polars]]' lazy engine.
- **Narrow vs wide transformations**: wide ones (`groupBy`, `join`) cause a **shuffle** over the network, which is the main cost.
- **AQE** (Adaptive Query Execution) re-optimizes at runtime (skew joins, coalescing partitions).

## When *not* to use it
If the data fits on one big machine, [[Polars]] or DuckDB are usually faster, cheaper and simpler.

## Related
- [[Databricks]]
- [[Delta Lake]]
- [[Polars]]

## References
- [Apache Spark docs](https://spark.apache.org/docs/latest/)
- [Spark on Kubernetes](https://spark.apache.org/docs/latest/running-on-kubernetes.html)
- [Adaptive Query Execution](https://spark.apache.org/docs/latest/sql-performance-tuning.html#adaptive-query-execution)
