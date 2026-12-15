---
id: "Cloud Service Name Map"
aliases:
  - "Cloud Rosetta Stone"
  - "AWS Azure GCP equivalents"
  - "Cloud service comparison"
tags:
  - cloud
  - reference
type: zettel
status: seedling
area: cloud
project: ""
created: 2026-12-15
---
# Cloud Service Name Map

**Up:** [[Cloud Providers MOC]]

"What's the X of provider Y?" Rows follow Google's official comparison table (updated Dec 2026)[^gcp] and Microsoft's AWS→Azure guide[^az], with current names. **≈ means "comparable, not equivalent"**: read [[AWS vs Azure vs GCP]] before assuming parity[^parity].

## Organization & identity
| Concept | AWS | Azure | Google Cloud |
|---|---|---|---|
| Top-level container | AWS Organization (root) | Microsoft Entra **tenant** | **Organization** resource |
| Grouping for policy | Organizational Units (OUs) | **Management groups** | **Folders** |
| Billing/isolation boundary | **Account** | **Subscription** | **Project** |
| Resource grouping | tags / Resource Groups (just queries) | **Resource groups** (mandatory, lifecycle!) | (labels; projects play this role) |
| Workforce identity / SSO | IAM Identity Center | **Microsoft Entra ID** (formerly Azure AD) | Cloud Identity |
| Access control | IAM (policies, roles) | Azure RBAC (role assignments) | IAM (allow/deny policies) |
| Guardrail policies | SCPs, AWS Config | **Azure Policy** | Organization Policy Service |
| Workload identity | IAM roles (STS), IRSA / EKS Pod Identity, IAM Roles Anywhere | **Managed identities**, Entra Workload ID | **Service accounts**, Workload Identity Federation |
| Secrets | Secrets Manager, SSM Parameter Store | **Key Vault** | Secret Manager |
| Keys / HSM | KMS, CloudHSM | Key Vault, Managed HSM | Cloud KMS, Cloud HSM |
| Certificates | Certificate Manager (ACM), Private CA | Key Vault Certificates | Certificate Manager, CA Service |
| Customer identity (CIAM) | Cognito | Entra External ID | Identity Platform |

## Compute
| Concept | AWS | Azure | Google Cloud |
|---|---|---|---|
| VMs | **EC2** | **Virtual Machines** | **Compute Engine** |
| VM autoscaling groups | EC2 Auto Scaling | Virtual Machine Scale Sets | Managed instance groups (Compute Engine Autoscaler) |
| Block disks | **EBS** | **Managed Disks** | Persistent Disk / **Hyperdisk** |
| Managed Kubernetes | **EKS** | **AKS** | **GKE** |
| "No nodes" Kubernetes | EKS + Fargate (≈), EKS Auto Mode | **AKS Automatic** | **GKE Autopilot** |
| Serverless containers | App Runner, ECS on Fargate | **Container Apps**, Container Instances | **Cloud Run** |
| Functions (FaaS) | **Lambda** | **Azure Functions** | **Cloud Run functions** (formerly Cloud Functions) |
| PaaS web apps | Elastic Beanstalk | App Service | App Engine |
| Batch | AWS Batch | Azure Batch | Batch |
| Container registry | ECR | Azure Container Registry (ACR) | Artifact Registry |
| Bastion / SSH | EC2 Instance Connect, Session Manager | Azure Bastion | OS Login, IAP TCP forwarding |

## Storage
| Concept | AWS | Azure | Google Cloud |
|---|---|---|---|
| Object storage | **S3** (buckets) | **Blob Storage** (storage account → containers) | **Cloud Storage / GCS** (buckets) |
| Data lake flavor | S3 (+ S3 Tables for Iceberg) | **Azure Data Lake Storage** (Blob + hierarchical namespace; "Gen2")[^adls] | GCS (optional hierarchical namespace)[^gcs] |
| Archive tiers | S3 Glacier classes | Blob cool / cold / **archive** tiers | Nearline / Coldline / Archive classes |
| File shares (NFS/SMB) | **EFS**, FSx family | **Azure Files**, NetApp Files | **Filestore**, NetApp Volumes |
| Lustre | FSx for Lustre | Azure Managed Lustre | Managed Lustre |
| Bulk transfer | DataSync, Snowball | Data Box, Storage Mover | Storage Transfer Service, Transfer Appliance |
| Backup | AWS Backup | Azure Backup | Backup and DR Service |

## Networking
| Concept | AWS | Azure | Google Cloud |
|---|---|---|---|
| Private network | **VPC** (regional) | **VNet** (regional) | **VPC** (**global**!) |
| Firewalling | Security Groups (stateful) + NACLs (stateless) | **NSGs** + Application Security Groups | VPC firewall rules / policies |
| Managed firewall | Network Firewall | Azure Firewall | Cloud NGFW |
| L4 load balancer | Network Load Balancer (ELB) | **Azure Load Balancer** | Cloud Load Balancing (passthrough NLB) |
| L7 load balancer | Application Load Balancer (ELB) | **Application Gateway** (+ Front Door globally) | Cloud Load Balancing (Application LB, global anycast) |
| DNS | **Route 53** | Azure DNS (+ **Traffic Manager** for DNS routing) | Cloud DNS |
| CDN | CloudFront | Azure Front Door | Cloud CDN / Media CDN |
| [[WAF]] / DDoS | AWS WAF, Shield | Azure WAF, DDoS Protection | **Cloud Armor** |
| [[NAT]] | NAT Gateway (per AZ) | NAT Gateway | Cloud NAT |
| Private access to services | PrivateLink / VPC endpoints | **Private Link** / private endpoints | **Private Service Connect** |
| Dedicated line | Direct Connect | **ExpressRoute** | Cloud Interconnect |
| VPN | Site-to-Site VPN | VPN Gateway | Cloud VPN |
| Hub-and-spoke / transit | Transit Gateway, Cloud WAN | Virtual WAN, Virtual Network Manager | Network Connectivity Center |
| Service discovery | Cloud Map | (Consul / DNS) | Service Directory |

## Databases
| Concept | AWS | Azure | Google Cloud |
|---|---|---|---|
| Managed MySQL/Postgres | **RDS**, Aurora | Azure Database for MySQL/PostgreSQL | **Cloud SQL**, AlloyDB |
| SQL Server | RDS for SQL Server | **Azure SQL Database** / Managed Instance | Cloud SQL for SQL Server |
| Global/distributed SQL | Aurora DSQL (≈) | Cosmos DB for PostgreSQL (≈) | **Spanner** |
| Key-value / document NoSQL | **DynamoDB**, DocumentDB | **Cosmos DB** (multi-API) | Firestore, **Bigtable** |
| In-memory | ElastiCache (Redis/Valkey) | Azure Cache for Redis / Azure Managed Redis | Memorystore |

## Data & analytics ([[Cloud Data Platforms]])
| Concept | AWS | Azure | Google Cloud |
|---|---|---|---|
| Data warehouse | **Redshift** | **Microsoft Fabric** (Warehouse; Synapse is the older offering) | **BigQuery** |
| Serverless SQL on files | Athena | Fabric / Synapse serverless | BigQuery (external/BigLake tables) |
| ETL / integration | **Glue** | **Data Factory** | Cloud Data Fusion, Datastream |
| Managed Spark/Hadoop | **EMR**, Glue | **Azure Databricks**, HDInsight | **Managed Service for Apache Spark** (formerly Dataproc)[^spark] |
| Managed Airflow | MWAA | Data Factory Workflow Orchestration Manager | **Managed Service for Apache Airflow** (formerly Cloud Composer)[^airflow] |
| Streaming ingest | Kinesis Data Streams, MSK (Kafka) | **Event Hubs** | **Pub/Sub** |
| Stream processing | Managed Service for Apache Flink | Stream Analytics | **Dataflow** (Apache Beam) |
| Messaging / queues | SQS, SNS, MQ | **Service Bus**, Queue Storage | Pub/Sub, Cloud Tasks |
| Events | **EventBridge** | **Event Grid** | **Eventarc** |
| Catalog / governance | DataZone, Glue Data Catalog, Lake Formation | **Microsoft Purview**, OneLake catalog | **Knowledge Catalog** (formerly Dataplex)[^dataplex] |
| BI | QuickSight | **Power BI** | **Looker** |

## AI & ML
| Concept | AWS | Azure | Google Cloud |
|---|---|---|---|
| ML platform | SageMaker AI | Azure Machine Learning | Vertex AI |
| Foundation models / agents platform | **Amazon Bedrock**, Bedrock AgentCore | **[[Microsoft Foundry]]** (formerly Azure AI Foundry) | **Gemini Enterprise Agent Platform** (Vertex AI, Agent Runtime) |
| Model catalog | Bedrock model catalog, SageMaker JumpStart | Foundry model catalog | Model Garden |
| Search / RAG | Kendra, Bedrock Knowledge Bases | Azure AI Search | Agent Search, Vertex AI RAG Engine |
| Guardrails | Bedrock Guardrails | Azure AI Content Safety | Model Armor |
| Coding assistant | Amazon Q Developer | GitHub Copilot | Gemini Code Assist |

## Operations & DevOps
| Concept | AWS | Azure | Google Cloud |
|---|---|---|---|
| Metrics & dashboards | **CloudWatch** | **Azure Monitor** | Cloud Monitoring |
| Logs | CloudWatch Logs | Azure Monitor Logs (Log Analytics) | Cloud Logging |
| Tracing / APM | X-Ray / Application Signals | **Application Insights** | Cloud Trace |
| Audit log | **CloudTrail** | Activity log | Cloud Audit Logs |
| Native IaC | **CloudFormation**, CDK | **ARM templates / Bicep**, deployment stacks | **Infrastructure Manager** (managed [[Terraform]]) |
| Kubernetes-native resource mgmt | ACK (Controllers for Kubernetes) | Azure Service Operator | Config Connector |
| CI/CD | CodeBuild, CodePipeline, CodeDeploy | Azure DevOps, **GitHub Actions** | Cloud Build, Cloud Deploy |
| CLI | `aws` | `az` | `gcloud` (+ `gsutil`/`gcloud storage`, `bq`) |
| Browser shell | CloudShell | Cloud Shell | Cloud Shell |
| Security posture | Security Hub, GuardDuty | Defender for Cloud | Security Command Center |
| SIEM | Security Lake (≈) | **Microsoft Sentinel** | Google Security Operations |
| Hybrid / on-prem | Outposts | Azure Stack, **Azure Arc** | Google Distributed Cloud |

## Related
- [[AWS vs Azure vs GCP]]
- [[Cloud Providers MOC]]

## References
[^gcp]: Google Cloud, [Compare AWS and Azure services to Google Cloud](https://docs.cloud.google.com/docs/get-started/aws-azure-gcp-service-comparison) (last updated Dec 8, 2026).
[^az]: Microsoft Learn, [Azure for AWS professionals](https://learn.microsoft.com/en-us/azure/architecture/aws-professional/) and its per-category pages.
[^parity]: Microsoft notes that "not every matched service has exact feature-for-feature parity" ([Azure for AWS professionals](https://learn.microsoft.com/en-us/azure/architecture/aws-professional/)).
[^adls]: Microsoft Learn, [Introduction to Azure Data Lake Storage](https://learn.microsoft.com/en-us/azure/storage/blobs/data-lake-storage-introduction): "isn't a dedicated service or account type… enabled by the hierarchical namespace setting".
[^gcs]: Google Cloud, [About Cloud Storage buckets](https://docs.cloud.google.com/storage/docs/buckets) (hierarchical namespace option).
[^spark]: Google Cloud, [Managed Service for Apache Spark overview](https://docs.cloud.google.com/managed-spark/docs/concepts/clusters-overview) ("formerly known as Dataproc on Compute Engine").
[^airflow]: Google Cloud, [Managed Airflow overview](https://docs.cloud.google.com/composer/docs/composer-3/composer-overview) (docs still live under `/composer`).
[^dataplex]: Google Cloud, [Knowledge Catalog overview](https://docs.cloud.google.com/knowledge-catalog/docs/introduction) (docs still live under `/dataplex`).
