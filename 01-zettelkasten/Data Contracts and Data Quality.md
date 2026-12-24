---
id: "Data Contracts and Data Quality"
aliases:
  - "Data contract"
  - "Data quality checks"
  - "Great Expectations"
  - Soda
  - "Asset checks"
  - "Data observability"
tags:
  - data
type: zettel
status: seedling
area: data
project: ""
created: 2026-12-23
---
# Data Contracts and Data Quality

**Up:** [[Data Engineering MOC]]

## What it is
- **Data quality checks**: automated assertions about data (no nulls in `id`, `amount ≥ 0`, row count within 10% of yesterday, fresh within 2 h).
- A **data contract**: an explicit, versioned agreement between a **producer** and its **consumers** about a dataset: schema, semantics, quality rules, freshness, owner. It's an API contract ([[OpenAPI]]) for data, so upstream changes stop silently breaking downstream.

## Kinds of checks
| Kind | Example |
|---|---|
| schema | columns and types match the contract |
| validity | `not null`, ranges, accepted values, regex |
| uniqueness / integrity | primary key unique, foreign keys resolve |
| volume | row count within expected bounds |
| freshness | latest timestamp newer than X |
| distribution | mean/percentiles haven't shifted (anomaly detection) |

## Where checks run (the open question's tools)
| Tool | Style |
|---|---|
| **[[Dagster]] asset checks** | checks attached to assets in the orchestrator; with `blocking=True`, a failed check stops downstream assets from materializing[^dagster] |
| **[[dbt]] tests + model contracts** | SQL tests after each model; contracts enforce column names/types at build time[^contracts] |
| **Great Expectations** | Python "expectation suites" with data docs; its GitHub repo now lives under the `fivetran` org[^gx] |
| **Soda** | YAML checks (SodaCL), positioned as a data-contracts engine[^soda] |
| **Data observability platforms** | Monte Carlo, etc.: learned anomaly detection across the warehouse |
| **Open Data Contract Standard (ODCS)** | a vendor-neutral YAML spec for contracts |

## Making checks *block* bad data
Checks that run after data is published only tell you how bad things are. To stop bad data from reaching consumers, check **before publishing**: [[Write-Audit-Publish]]. With [[Data Version Control]] (e.g. [[ledge-rs]]), a run writes to a branch, checks (including [[Row-Level Diff|row diffs]]) run on the branch, and only a passing run is merged into `main`.

## Gotchas
- Contracts need **owners** and a change process (versioning, deprecation windows), or they're just docs.
- Start with a few high-value checks on critical tables (freshness, keys, volume); hundreds of noisy checks get ignored like noisy alerts ([[Prometheus Alerting]]).
- Schema checks catch shape changes, not meaning changes ("amount" switching from cents to euros).

## Related
- [[dbt]]
- [[Dagster]]
- [[Write-Audit-Publish]]
- [[Change Data Capture]]: schema changes upstream flow into contracts

## References
[^contracts]: dbt docs, [Model contracts](https://docs.getdbt.com/docs/mesh/govern/model-contracts).
[^gx]: GitHub, [fivetran/great_expectations](https://github.com/fivetran/great_expectations) (formerly `great-expectations/great_expectations`; redirect observed Dec 2026).
[^soda]: GitHub, [sodadata/soda-core](https://github.com/sodadata/soda-core).
[^dagster]: Dagster docs, [Asset checks](https://dagster.io/docs/guides/test/asset-checks).
- Bitol (LF AI & Data Foundation), [Open Data Contract Standard](https://bitol-io.github.io/open-data-contract-standard/)
