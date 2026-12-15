---
id: "Cloud Networking"
aliases:
  - VPC
  - VNet
  - "Virtual network"
  - "Cloud VPC"
tags:
  - cloud
  - networking
type: zettel
status: seedling
area: cloud
project: ""
created: 2026-12-15
---
# Cloud Networking

**Up:** [[Cloud Providers MOC]] · [[Networking MOC]]

## The private network
| | AWS VPC | Azure VNet | GCP VPC |
|---|---|---|---|
| Scope | region | region | **global**[^gcp-vpc] |
| Subnet scope | **one AZ** | region (**spans zones**)[^az-net] | region[^gcp-vpc] |
| Address planning | VPC CIDR → per-AZ subnets | VNet address space → subnets | subnets per region (auto or custom mode) |
| Route tables | route tables | **user-defined routes** (UDR)[^az-net] | routes (VPC-wide) + Cloud Router (BGP) |
| Firewall | Security Groups (stateful, per ENI) + NACLs (stateless, per subnet) | **NSGs** (stateful, subnet/NIC) + ASGs | VPC firewall rules / network firewall policies |
| Peering | VPC peering (non-transitive) | VNet peering (non-transitive) | VPC Network Peering (non-transitive) |
| Hub & spoke | Transit Gateway | Virtual WAN / hub VNet + NVA | Network Connectivity Center / Shared VPC |
| Share one network across teams | RAM-shared subnets | (peering / hub) | **Shared VPC** (host project → service projects) |
| Private access to PaaS | VPC endpoints / PrivateLink | **Private Endpoint** / Private Link | Private Service Connect / Private Google Access |

All of the [[CIDR and Subnetting]] rules apply: plan non-overlapping ranges for VPCs, pod CIDRs ([[Kubernetes Networking]]) and on-prem.

## Load balancing ([[Load Balancer]])
| | AWS | Azure | GCP |
|---|---|---|---|
| L4 | NLB | Azure Load Balancer | passthrough Network LB |
| L7 regional | ALB | Application Gateway (+ WAF) | regional Application LB |
| L7 global | CloudFront / Global Accelerator + ALB | Front Door | **global external Application LB** (one anycast IP) |
| DNS traffic routing | Route 53 policies | Traffic Manager | Cloud DNS routing policies |

## Kubernetes ingress controllers per cloud
AWS Load Balancer Controller (ALB/NLB) · Application Gateway for Containers / AGIC · GKE Gateway controller, all usable via the [[Gateway API]].

## Related
- [[AWS vs Azure vs GCP]]
- [[NAT]]
- [[DNS]]

## References
[^gcp-vpc]: Google Cloud, [VPC networks](https://docs.cloud.google.com/vpc/docs/vpc).
[^az-net]: Microsoft Learn, [Compare AWS and Azure networking options](https://learn.microsoft.com/en-us/azure/architecture/aws-professional/networking).
- AWS, [Subnets for your VPC](https://docs.aws.amazon.com/vpc/latest/userguide/configure-subnets.html)
- Google Cloud, [Cloud Load Balancing overview](https://docs.cloud.google.com/load-balancing/docs/load-balancing-overview)
- Microsoft Learn, [Azure Virtual Network overview](https://learn.microsoft.com/en-us/azure/virtual-network/virtual-networks-overview)
