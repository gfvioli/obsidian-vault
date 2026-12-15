---
id: "Serverless Compute"
aliases:
  - Lambda
  - "Azure Functions"
  - "Cloud Run"
  - "Cloud Run functions"
  - "Container Apps"
  - Fargate
  - "App Runner"
tags:
  - cloud
type: zettel
status: seedling
area: cloud
project: ""
created: 2026-12-15
---
# Serverless Compute

**Up:** [[Cloud Providers MOC]]

## Two families
| | AWS | Azure | GCP |
|---|---|---|---|
| **Functions (FaaS)**: your code, the provider's runtime, event-triggered | **Lambda** | **Azure Functions** | **Cloud Run functions** (formerly Cloud Functions; runs on Cloud Run) |
| **Serverless containers**: your [[Container Image]], scale to zero | **App Runner**, ECS/EKS on **Fargate** | **Container Apps** (KEDA + Dapr under the hood), Container Instances | **Cloud Run** |
| Workflow orchestration | Step Functions | Logic Apps / Durable Functions | Workflows |
| Events glue | EventBridge | Event Grid | Eventarc |

Google's comparison maps Cloud Run to "AWS App Runner, AWS Fargate, AWS Lambda" and "Azure Container Apps, Azure Container Instances", which shows that the categories don't line up 1:1[^gcp].

## Choosing
- Event handlers, glue, small APIs → FaaS
- Any language/binary, HTTP services, long-ish requests → serverless containers (Cloud Run / Container Apps)
- Need k8s APIs, sidecars, operators → [[Managed Kubernetes]]
- Agents! [[Google ADK]] deploys to Cloud Run; [[Microsoft Foundry]] hosted agents are serverless containers too ([[Agent Platforms]])

## Gotchas
- Cold starts, max execution time (Lambda: 15 min), concurrency limits
- Egress to databases inside VPCs needs VPC connectors/integration (and often a [[NAT]])

## Related
- [[AWS vs Azure vs GCP]]

## References
[^gcp]: Google Cloud, [Compare AWS and Azure services to Google Cloud](https://docs.cloud.google.com/docs/get-started/aws-azure-gcp-service-comparison).
- AWS, [What is AWS Lambda?](https://docs.aws.amazon.com/lambda/latest/dg/welcome.html)
- Microsoft Learn, [Azure Functions overview](https://learn.microsoft.com/en-us/azure/azure-functions/functions-overview) and [Azure Container Apps overview](https://learn.microsoft.com/en-us/azure/container-apps/overview)
- Google Cloud, [What is Cloud Run](https://docs.cloud.google.com/run/docs/overview/what-is-cloud-run)
