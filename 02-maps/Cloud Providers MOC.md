---
id: "Cloud Providers MOC"
aliases:
  - "Cloud MOC"
  - "AWS Azure GCP MOC"
  - Hyperscalers
tags:
  - moc
  - cloud
type: moc
status: budding
area: ""
project: ""
created: 2026-12-15
---
# Cloud Providers MOC

**Up:** [[DevOps MOC]]

The three hyperscalers (AWS, Azure, Google Cloud) offer *roughly* the same building blocks under different names, and with **different organizing principles** underneath. Two notes do most of the work:

1. **[[Cloud Service Name Map]]**: "what is S3 called on Azure/GCP?" A Rosetta stone by category
2. **[[AWS vs Azure vs GCP]]**: where the analogies break (hierarchy, IAM, networking, zones, Kubernetes, data)

## Deep dives (concept → how each provider does it)
- [[Cloud Resource Hierarchy]]: accounts/OUs vs tenants/management groups/subscriptions/resource groups vs organization/folders/projects
- [[Cloud IAM]]: policies vs role assignments vs allow policies; roles vs managed identities vs service accounts
- [[Workload Identity]]: secretless auth for pods & CI (IRSA/EKS Pod Identity, Entra Workload ID, GKE WIF, GitHub OIDC)
- [[Cloud Networking]]: VPC vs VNet; regional vs global; subnets per zone vs per region
- [[Object Storage]]: S3 vs Blob Storage/ADLS vs Cloud Storage, URIs for Spark/Polars/Delta
- [[Managed Kubernetes]]: EKS vs AKS vs GKE
- [[Serverless Compute]]: Lambda vs Functions vs Cloud Run functions; Fargate/App Runner vs Container Apps vs Cloud Run
- [[Cloud Data Platforms]]: Redshift/Glue/EMR vs Fabric/ADF/Azure Databricks vs BigQuery/Dataflow/Managed Spark
- AI platforms: see [[Agent Platforms]] (Bedrock AgentCore vs [[Microsoft Foundry]] vs Gemini Enterprise Agent Platform)

## Cross-cloud tooling I already use
- [[Terraform]]: one tool, three providers (`hashicorp/aws`, `hashicorp/azurerm`, `hashicorp/google`)
- [[Kubernetes]] + [[Helm]] + [[ArgoCD]]: the portable layer
- [[Databricks]] / [[Snowflake]]: run on all three clouds
- CLIs: `aws`, `az`, `gcloud` (all installable with [[mise]])

## Official comparison guides
- Google: [Compare AWS and Azure services to Google Cloud](https://docs.cloud.google.com/docs/get-started/aws-azure-gcp-service-comparison)
- Microsoft: [Azure for AWS professionals](https://learn.microsoft.com/en-us/azure/architecture/aws-professional/)
- AWS doesn't publish an equivalent; use the two above from the AWS column's perspective.

## Agent additions (2026-12-22)
- Object storage mechanics: [[Consistency Models]] · [[Conditional Writes]] · [[Multipart Upload]] · [[Presigned URL]] · [[Immutable Storage]]
- Local/CI stand-ins: [[S3-Compatible Storage]] (RustFS, MinIO, Azurite)
- Recovery: [[Backup and Restore]] (RPO/RTO, versioning, replication)
- Locking down data: [[Bucket Policies]] · [[Envelope Encryption]]
- Your open question on egress: [[Cloud Egress Costs]]
- Your open question on landing zones: [[Landing Zones]] (Control Tower vs Azure Landing Zones vs Cloud Foundation Fabric)

## Open questions
- [ ] Egress pricing differences between the three: write a note
- [ ] Landing zones: AWS Control Tower vs Azure Landing Zones vs Google Cloud Foundation Fabric

## References
- Google Cloud, [Compare AWS and Azure services to Google Cloud](https://docs.cloud.google.com/docs/get-started/aws-azure-gcp-service-comparison)
- Microsoft Learn, [Azure for AWS professionals](https://learn.microsoft.com/en-us/azure/architecture/aws-professional/)
- AWS, [Overview of Amazon Web Services (whitepaper)](https://docs.aws.amazon.com/whitepapers/latest/aws-overview/introduction.html)
- Terraform Registry: [AWS](https://registry.terraform.io/providers/hashicorp/aws/latest/docs), [AzureRM](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs), [Google](https://registry.terraform.io/providers/hashicorp/google/latest/docs)
