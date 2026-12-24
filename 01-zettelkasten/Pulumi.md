---
id: Pulumi
aliases:
  - "Pulumi IaC"
  - "IaC in general-purpose languages"
tags:
  - iac
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-23
---
# Pulumi

**Up:** [[Infrastructure as Code MOC]]

## What it is
Infrastructure as Code written in **general-purpose languages** (TypeScript, Python, Go, C#, Java, or YAML) instead of a DSL like HCL. Open source (Apache-2.0)[^gh], with an optional hosted service for state and teams.

```python
import pulumi, pulumi_aws as aws
bucket = aws.s3.Bucket("lake", versioning={"enabled": True})
pulumi.export("bucket_name", bucket.id)
```

## How it works
- `pulumi up` starts a **language host** that runs your program. Constructing a resource object doesn't create anything: it **registers** the resource with the **deployment engine** as part of the desired state[^how].
- The engine diffs desired state against the **state** (Pulumi Cloud, or a self-managed backend like S3/Azure Blob/local) and calls providers to create/update/delete. Same declarative model as [[Terraform]], just authored imperatively.
- Values not known until deploy time (an ID) are **Outputs**, resolved later; you transform them with `.apply()`.

## Pulumi vs Terraform vs Crossplane
| | [[Terraform]] | Pulumi | [[Crossplane]] |
|---|---|---|---|
| Language | HCL | Python/TS/Go/C#/Java/YAML | Kubernetes YAML (+ composition functions) |
| Abstractions | modules | functions, classes, packages (**component resources**) | XRDs + Compositions |
| Testing | `terraform test` | your language's test tools (unit tests with mocks) | Kubernetes tooling |
| Execution | run plan/apply | run `pulumi up` | continuous reconciliation |
| Ecosystem | largest provider/module ecosystem | many providers (some bridged from Terraform providers) | providers per cloud |

## When it fits (opinion)
- Teams that already live in Python/TypeScript and want loops, types, IDE help and real tests.
- Building reusable infra libraries (component resources) for a platform.
- Less compelling if the team knows HCL well and the infra is straightforward: Terraform's constraints are also its readability.

## Gotchas
- "Real language" cuts both ways: clever code is harder to review than flat HCL. Keep programs declarative in spirit.
- Don't do side effects (API calls, file writes) in program code outside resources; previews run your code too.
- State still matters exactly as with Terraform: secure and back it up ([[Terraform State]]).

## Related
- [[Terraform]]
- [[Crossplane]]
- [[Infrastructure as Code]]

## References
[^gh]: GitHub, [pulumi/pulumi](https://github.com/pulumi/pulumi).
[^how]: Pulumi docs, [How Pulumi works](https://www.pulumi.com/docs/iac/guides/basics/how-pulumi-works/).
- Pulumi docs, [Concepts](https://www.pulumi.com/docs/iac/concepts/)
