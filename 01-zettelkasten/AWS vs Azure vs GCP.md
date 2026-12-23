---
id: "AWS vs Azure vs GCP"
aliases:
  - "Cloud differences"
  - "AWS Azure GCP differences"
  - "Hyperscaler comparison"
tags:
  - cloud
type: zettel
status: seedling
area: cloud
project: ""
created: 2026-12-15
---
# AWS vs Azure vs GCP

**Up:** [[Cloud Providers MOC]]

Service names map fairly cleanly ([[Cloud Service Name Map]]). **The organizing principles don't.** These are the differences that bite when you move a design, a [[Terraform]] module or your mental model from one cloud to another.

## 1. Organization & billing boundary
| | AWS | Azure | GCP |
|---|---|---|---|
| Unit you create things in | **Account** | **Subscription** → **Resource group** | **Project** |
| Grouping | OUs under an Organization | Management groups under a tenant | Folders under an Organization |
| Identity directory | inside AWS (IAM / Identity Center) | **separate**: Microsoft Entra tenant (shared with M365) | Cloud Identity / Google Workspace |
- **Azure resource groups are lifecycle containers**: every resource must be in exactly one, and **deleting a resource group deletes everything in it**. AWS resource groups are just saved tag queries, so deleting one doesn't touch the resources[^az-res].
- Azure centralizes admin at the **tenant**; AWS typically has a dedicated *management account*[^az-acct].
- GCP **projects** are the everyday unit (APIs are enabled per project; quotas and billing are per project).
See [[Cloud Resource Hierarchy]].

## 2. IAM model
| | AWS | Azure | GCP |
|---|---|---|---|
| Grant style | JSON **policies** attached to identities *and* resources | **role assignments** (principal + role + scope) | **allow policies** on a resource (bindings: role → members), inherited downward |
| Guardrails | **SCPs** cap permissions in an org (never grant)[^az-acct] | **Azure Policy** + RBAC at scopes | Organization Policy + IAM deny policies |
| Machine identity | **IAM roles** assumed via STS | **managed identities** (system/user-assigned) | **service accounts** |
| Two control planes? | no | **yes**: Entra roles (directory) vs Azure RBAC (resources) | no |
See [[Cloud IAM]] and [[Workload Identity]].

## 3. Networking: the biggest trap
| | AWS | Azure | GCP |
|---|---|---|---|
| VPC/VNet scope | **regional** | **regional** | **global** VPC[^gcp-vpc] |
| Subnet scope | **one Availability Zone** | **regional, spans all zones**[^az-net] | **regional**[^gcp-vpc] |
| Firewall model | stateful Security Groups (on ENIs) + stateless NACLs (subnet) | stateful NSGs (subnet or NIC) + ASGs | VPC firewall rules/policies (network-wide, target by tags/service accounts) |
| Global L7 load balancing | CloudFront / Global Accelerator in front of regional ALBs | **Front Door** in front of regional App Gateways | **single global anycast IP** Application LB |
| DNS routing | Route 53 does both DNS + traffic routing | **Azure DNS + Traffic Manager** (two services)[^az-net] | Cloud DNS + global LB |
Consequences:
- AWS: you need one subnet per AZ for HA, and NAT Gateways are zonal (one per AZ for HA).
- Azure: one subnet can host zone-redundant resources.
- GCP: a single VPC can span regions; there's no VPC peering needed for multi-region in one project.
See [[Cloud Networking]].

## 4. Regions & zones
- All three have regions with multiple zones, but **zone names aren't portable**: AWS AZ *names* are per-account (use AZ IDs like `use1-az1`); Azure zone numbers are **logical per subscription**[^az-rz].
- **Azure region pairs** have no AWS equivalent; GCP has no pairs either[^az-rz].
- GCP offers **multi-region** and **dual-region** storage locations natively (e.g. `US`, `EU`).

## 5. Object storage
| | S3 | Azure Blob / ADLS | GCS |
|---|---|---|---|
| Hierarchy | bucket → key | **storage account** → container → blob | bucket → object |
| Globally unique name | bucket | **storage account** | bucket[^gcs] |
| Real directories | no (prefixes; S3 Express "directory buckets" aside) | **yes with hierarchical namespace** = ADLS[^adls] | optional hierarchical namespace[^gcs] |
| Temporary access | presigned URLs | **SAS** (shared access signature)[^az-sto] | signed URLs |
| Replication | Cross-Region Replication (configure it) | LRS / ZRS / **GRS / GZRS** as a setting[^az-sto] | multi/dual-region buckets |
See [[Object Storage]].

## 6. Managed Kubernetes
| | EKS | AKS | GKE |
|---|---|---|---|
| Control plane fee | **$0.10/cluster/hour** (more on extended support)[^eks] | **Free tier** (no SLA) or Standard/Premium (SLA)[^aks] | **$0.10/cluster/hour**, with a free-tier credit ≈ one zonal or Autopilot cluster[^gke] |
| Hands-off mode | EKS Auto Mode / Fargate | AKS Automatic | **GKE Autopilot** (most mature) |
| Pod → cloud identity | EKS Pod Identity / IRSA | Entra Workload ID | Workload Identity Federation for GKE |
| Default CNI flavor | VPC CNI (pods get VPC IPs) | Azure CNI (overlay or VNet IPs) | VPC-native (alias IPs), Dataplane V2 (Cilium) |
See [[Managed Kubernetes]].

## 7. Serverless
- **Cloud Run** (GCP) is "any container, scale to zero, request-based". Azure's closest is **Container Apps**; AWS splits the idea across **App Runner**, **Fargate** and **Lambda**[^gcp].
- FaaS (Lambda / Functions / Cloud Run functions) is roughly equivalent. GCP's functions now run *on* Cloud Run.
See [[Serverless Compute]].

## 8. Data & analytics personality
- **GCP**: **BigQuery**-centric (serverless, separate storage/compute, pay per query or slots).
- **Azure**: **Microsoft Fabric** (OneLake + Power BI + Spark + Warehouse) plus first-party **Azure Databricks**.
- **AWS**: building blocks (S3 + Glue + Athena + EMR + Redshift + Lake Formation) that you assemble.
See [[Cloud Data Platforms]].

## 9. Infrastructure as Code
AWS **CloudFormation/CDK** (stacks track resources) · Azure **ARM/Bicep** (deployment *stacks* are the closest to CloudFormation stacks; careful, removed resources may be *detached* rather than deleted)[^az-res] · GCP **Infrastructure Manager** = managed [[Terraform]]. Terraform works everywhere and is the usual multi-cloud answer.

## 10. Culture & defaults (opinion)
- AWS: broadest catalog, most granular, "assemble it yourself"; the account is the security boundary.
- Azure: enterprise/Microsoft integration (Entra, M365, Windows, .NET, GitHub); resource groups everywhere; Policy-heavy governance.
- GCP: strong data/Kubernetes/networking primitives (global VPC, global LB, GKE, BigQuery); project-centric simplicity.

## Related
- [[Cloud Egress Costs]]
- [[Cloud Service Name Map]]
- [[Cloud Providers MOC]]

## References
[^az-res]: Microsoft Learn, [Compare AWS and Azure resource management](https://learn.microsoft.com/en-us/azure/architecture/aws-professional/resources).
[^az-acct]: Microsoft Learn, [Compare AWS and Azure accounts](https://learn.microsoft.com/en-us/azure/architecture/aws-professional/accounts).
[^az-net]: Microsoft Learn, [Compare AWS and Azure networking options](https://learn.microsoft.com/en-us/azure/architecture/aws-professional/networking).
[^az-rz]: Microsoft Learn, [Regions and zones on Azure and AWS](https://learn.microsoft.com/en-us/azure/architecture/aws-professional/regions-zones).
[^az-sto]: Microsoft Learn, [Compare storage on Azure and AWS](https://learn.microsoft.com/en-us/azure/architecture/aws-professional/storage).
[^gcp-vpc]: Google Cloud, [VPC networks](https://docs.cloud.google.com/vpc/docs/vpc) ("VPC networks… are global resources"; "Subnets are regional resources").
[^gcs]: Google Cloud, [About Cloud Storage buckets](https://docs.cloud.google.com/storage/docs/buckets) ("Every bucket name must be globally unique").
[^adls]: Microsoft Learn, [Introduction to Azure Data Lake Storage](https://learn.microsoft.com/en-us/azure/storage/blobs/data-lake-storage-introduction).
[^eks]: AWS, [Amazon EKS pricing](https://aws.amazon.com/eks/pricing/).
[^aks]: Microsoft Learn, [AKS Free, Standard, and Premium pricing tiers](https://learn.microsoft.com/en-us/azure/aks/free-standard-pricing-tiers).
[^gke]: Google Cloud, [GKE pricing](https://cloud.google.com/kubernetes-engine/pricing).
[^gcp]: Google Cloud, [Compare AWS and Azure services to Google Cloud](https://docs.cloud.google.com/docs/get-started/aws-azure-gcp-service-comparison).
