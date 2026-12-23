---
id: "Cloud Egress Costs"
aliases:
  - "Egress pricing"
  - "Data transfer costs"
  - "Data transfer out"
  - DTO
  - "Cross-AZ traffic"
tags:
  - cloud
type: zettel
status: seedling
area: cloud
project: ""
created: 2026-12-22
---
# Cloud Egress Costs

**Up:** [[Cloud Providers MOC]]

## What it is
Clouds usually charge **nothing for data coming in** and **per GB for data going out** (egress), plus smaller charges for traffic *between* zones and regions. For data-heavy workloads, transfer can cost more than compute or storage. The shape of the bill is similar across AWS, Azure and GCP; **check the official pricing pages for current numbers** (they change).

## Where traffic gets charged (typical structure)
| Traffic | Typical charge |
|---|---|
| internet → cloud (ingress) | free |
| cloud → internet | per GB, tiered (cheaper at high volume) |
| between regions | per GB |
| between availability zones, same region | per GB on AWS and GCP (often each direction on AWS); a classic surprise |
| within one zone (private IPs) | usually free |
| to the provider's CDN | discounted or free, then CDN egress |
| via NAT gateway | NAT processing fee **plus** the transfer ([[NAT]]) |

## Free allowances and exit programs (as of Dec 2026)
- **AWS**: 100 GB/month of data transfer out to the internet free, aggregated across services and regions[^aws]; also 1 TB/month free out of CloudFront, and free data transfer out when **moving off AWS**, via support[^awsexit].
- **Azure**: the first 100 GB/month of internet egress free; a credit process for moving data to another cloud or on-prem[^azure].
- **GCP**: see its network pricing page for current rates[^gcp]; Google also announced eliminating data transfer fees when migrating off Google Cloud[^gcpexit].

## Design moves that cut the bill
- Keep compute **in the same region** (ideally zone) as the data; read S3 from EC2 in-region.
- Use **gateway VPC endpoints** for S3/DynamoDB on AWS (no additional charge for the endpoint) instead of routing through a NAT gateway[^gw].
- Put a **CDN** in front of public downloads.
- Compress, and read less: columnar formats and range reads ([[Parquet]], [[Hive Partitioning]]) transfer only needed bytes.
- Watch cross-AZ chatter from replicated systems (Kafka, databases, service meshes).

## Gotchas
- "Multi-cloud" analytics that read data across providers pays internet egress on every query.
- Egress also hits **object storage reads from outside** (a laptop, another cloud): a data lake with external consumers needs a cost model.
- Request (API call) charges add up separately for chatty object-storage workloads ([[Object Storage]]).

## Related
- [[AWS vs Azure vs GCP]]
- [[Cloud Networking]]
- [[Object Storage]]
- [[NAT]]

## References
[^aws]: AWS, [EC2 On-Demand pricing: Data Transfer](https://aws.amazon.com/ec2/pricing/on-demand/) (accessed Dec 2026).
[^awsexit]: AWS News Blog, [Free data transfer out to internet when moving out of AWS](https://aws.amazon.com/blogs/aws/free-data-transfer-out-to-internet-when-moving-out-of-aws/).
[^azure]: Microsoft Azure, [Bandwidth pricing](https://azure.microsoft.com/en-us/pricing/details/bandwidth/) (accessed Dec 2026).
[^gcp]: Google Cloud, [Network pricing](https://cloud.google.com/vpc/network-pricing).
[^gcpexit]: Google Cloud Blog, [Eliminating data transfer fees when migrating off Google Cloud](https://cloud.google.com/blog/products/networking/eliminating-data-transfer-fees-when-migrating-off-google-cloud).
[^gw]: AWS docs, [Gateway endpoints](https://docs.aws.amazon.com/vpc/latest/privatelink/gateway-endpoints.html).
