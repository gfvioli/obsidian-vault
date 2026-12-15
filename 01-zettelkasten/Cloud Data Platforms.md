---
id: "Cloud Data Platforms"
aliases:
  - Redshift
  - BigQuery
  - "Microsoft Fabric"
  - Synapse
  - "AWS Glue"
  - "Data Factory"
  - EMR
  - Dataproc
tags:
  - cloud
  - data
type: zettel
status: seedling
area: cloud
project: ""
created: 2026-12-15
---
# Cloud Data Platforms

**Up:** [[Cloud Providers MOC]] · [[Data Engineering MOC]]

Each provider's native data stack, next to the cross-cloud platforms I already use ([[Databricks]], [[Snowflake]]).

| Layer | AWS | Azure | GCP |
|---|---|---|---|
| Lake storage | S3 (+ S3 Tables/Iceberg) | ADLS / **OneLake** (Fabric) | GCS (+ BigLake) |
| Warehouse | **Redshift** | **Microsoft Fabric** Warehouse (Synapse = older) | **BigQuery** |
| SQL on the lake | Athena | Fabric SQL endpoint | BigQuery external / BigLake tables |
| Spark | EMR, Glue (serverless Spark) | **Azure Databricks** (first-party), Fabric Spark | Managed Service for Apache Spark (formerly Dataproc)[^spark] |
| ETL / ELT | Glue | Data Factory / Fabric pipelines | Cloud Data Fusion, Dataform, Datastream |
| Orchestration | MWAA (Airflow), Step Functions | Data Factory | Managed Service for Apache Airflow (formerly Composer)[^airflow] |
| Streaming | Kinesis, MSK, Managed Flink | Event Hubs, Stream Analytics | Pub/Sub, **Dataflow** (Beam) |
| Catalog / governance | Glue Data Catalog, Lake Formation, DataZone | **Microsoft Purview**, OneLake catalog | Knowledge Catalog (formerly Dataplex)[^dataplex] |
| BI | QuickSight | **Power BI** | Looker |
| Business semantics for AI | (Bedrock Knowledge Bases ≈) | **Fabric IQ ontology** ([[Ontology]]) | (Looker semantic layer ≈) |

## Personalities
- **BigQuery**: serverless, no clusters to size; pay per TB scanned or reserved slots. It's the gravity well of GCP.
- **Fabric**: SaaS that unifies lake (OneLake), Spark, warehouse, real-time and Power BI under one capacity.
- **AWS**: the most modular, so you compose S3 + Glue + Athena/EMR/Redshift + Lake Formation.
- **Databricks / Snowflake** run on all three, which makes them a common multi-cloud choice.

## Where my stack fits
[[Dagster]] + [[Polars]] + [[Delta Lake]] on any of the three [[Object Storage|object stores]]; [[Unity Catalog]] for governance on Databricks.

## Related
- [[Cloud Service Name Map]]
- [[Lakehouse]]

## References
[^spark]: Google Cloud, [Managed Service for Apache Spark overview](https://docs.cloud.google.com/managed-spark/docs/concepts/clusters-overview).
[^airflow]: Google Cloud, [Managed Airflow overview](https://docs.cloud.google.com/composer/docs/composer-3/composer-overview).
[^dataplex]: Google Cloud, [Knowledge Catalog overview](https://docs.cloud.google.com/knowledge-catalog/docs/introduction).
- Google Cloud, [BigQuery overview](https://docs.cloud.google.com/bigquery/docs/introduction)
- AWS, [What is Amazon Redshift?](https://docs.aws.amazon.com/redshift/latest/mgmt/welcome.html)
- Microsoft Learn, [What is Microsoft Fabric?](https://learn.microsoft.com/en-us/fabric/fundamentals/microsoft-fabric-overview)
- Microsoft Learn, [Compare analytics services on Azure and AWS](https://learn.microsoft.com/en-us/azure/architecture/aws-professional/data-ai)
