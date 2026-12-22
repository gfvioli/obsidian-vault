---
id: LakeFS
aliases:
  - lakeFS
  - lakectl
  - "Data version control"
tags:
  - data
  - tools
  - gitops
type: zettel
status: seedling
area: data
project: ""
created: 2026-12-15
---
# LakeFS

**Up:** [[Data Engineering MOC]]

## What it is
An open-source **Git-like version control layer for object storage** (S3, GCS, Azure Blob, MinIO). It gives a data lake branches, commits, merges and reverts, using **zero-copy branching**: a branch is just metadata pointers, and the data isn't duplicated.

## Why it matters
[[GitOps]] ideas applied to data:
- **Isolated dev/test**: branch production data, run the pipeline on the branch, inspect, then merge or throw it away.
- **CI/CD for data**: pre-merge **hooks** run data-quality checks before data reaches `main`.
- **Atomic publishing**: consumers only see the new data once the merge happens (all tables at once).
- **Rollback**: `revert` a bad commit instead of restoring backups.
- **Reproducibility**: pin a commit ID for an ML training set.

## How it works
- Clients talk to LakeFS through an **S3-compatible gateway**: the path becomes `s3://<repo>/<branch>/path/to/file`, so Spark/Polars/DuckDB work unmodified (just point the endpoint at LakeFS).
- Or via the API/SDKs with URIs `lakefs://<repo>/<branch>/path`.
- Metadata in a KV store (PostgreSQL/DynamoDB); data stays in your bucket.
- Works with table formats like [[Delta Lake]] and Iceberg.

## CLI (`lakectl`)
```bash
lakectl repo create lakefs://analytics s3://my-bucket/analytics
lakectl branch create lakefs://analytics/etl-test --source lakefs://analytics/main
lakectl fs upload lakefs://analytics/etl-test/raw/orders.parquet -s ./orders.parquet
lakectl diff lakefs://analytics/main lakefs://analytics/etl-test
lakectl commit lakefs://analytics/etl-test -m "load orders"
lakectl merge lakefs://analytics/etl-test lakefs://analytics/main
```

## Deploying
[[Helm]] chart (`lakefs/lakefs`) on [[Kubernetes]], with Postgres for metadata and an S3 bucket behind it, which can be managed with [[ArgoCD]]. Local try-out: `docker run ... treeverse/lakefs run --quickstart`.

## LakeFS vs table-format time travel
[[Delta Lake]] time travel versions **one table**; LakeFS versions **the whole repository** (many tables + files) atomically, with branches.

## License change and ledge-rs
Starting with **1.87.0**, lakeFS moved from Apache-2.0 to the **Business Source License 1.1** (earlier releases stay Apache-2.0)[^bsl]. [[ledge-rs]] is a clean-room, `MIT OR Apache-2.0` reinterpretation of its ideas, built from the public docs only (see [[Clean-Room Design]], [[Open Source Licensing]]). Key difference: lakeFS keeps refs and staging in a KV database; ledge-rs keeps everything in the bucket using [[Conditional Writes]].

## Related
- [[GitOps]]
- [[Data Version Control]]
- [[ledge-rs]]
- [[Delta Lake]]
- [[Dagster]] (run assets against a LakeFS branch per environment)

## References
[^bsl]: treeverse/lakeFS, [license change pull request #10536 (conversation)](https://github.com/treeverse/lakeFS/pull/10536).
- [lakeFS docs](https://docs.lakefs.io/)
- [lakectl CLI reference](https://docs.lakefs.io/reference/cli.html)
- [lakeFS on GitHub](https://github.com/treeverse/lakeFS)
