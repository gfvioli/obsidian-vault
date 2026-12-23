---
id: "Job and CronJob"
aliases:
  - Job
  - CronJob
  - "Kubernetes Job"
  - "Batch jobs"
tags:
  - k8s
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-22
---
# Job and CronJob

**Up:** [[Kubernetes MOC]]

## What it is
- A **Job** runs pods **until they succeed** (run to completion), retrying failures up to `backoffLimit`[^job]. For migrations, batch processing, one-off tasks.
- A **CronJob** creates a Job **on a schedule** (cron syntax, optionally with a `timeZone`)[^cron]. For backups, reports, cleanups.

## Job knobs
| Field | Meaning |
|---|---|
| `completions` / `parallelism` | how many successful pods are needed / how many run at once |
| `backoffLimit` | retries before the Job is marked failed (default 6) |
| `activeDeadlineSeconds` | hard time limit for the whole Job |
| `ttlSecondsAfterFinished` | auto-delete finished Jobs (and their pods) |
| `restartPolicy` | `OnFailure` or `Never` (not `Always`) |
| `completionMode: Indexed` | each pod gets an index (`JOB_COMPLETION_INDEX`) for sharded work |

## CronJob knobs
| Field | Meaning |
|---|---|
| `schedule` | `"17 3 * * *"` (03:17 daily) |
| `concurrencyPolicy` | `Allow` (default), `Forbid` (skip if previous still runs), `Replace` |
| `startingDeadlineSeconds` | how late a missed run may still start, else skip it |
| `suspend` | pause scheduling (handy during maintenance) |
| `successfulJobsHistoryLimit` / `failedJobsHistoryLimit` | how many finished Jobs to keep |

## Example: maintenance CronJobs
ledge-rs's chart ships two, both off by default: `gc` (garbage collection, `schedule: "17 3 * * *"`, one container per repository) and `fsck` (integrity check)[^ledge]. Its backup guide says to **suspend** the GC CronJob during a snapshot copy:
```bash
kubectl patch cronjob <release>-gc -p '{"spec":{"suspend":true}}'
```
Odd minutes like `17` avoid every cluster job firing at `:00`.

## Gotchas
- Jobs must be [[Idempotency|idempotent]]: a pod can be retried after partially doing its work, and CronJobs can occasionally run twice or not at all.
- A failing CronJob is silent unless you alert on it; alert on "**last success too old**", not only on failures ([[Prometheus Alerting]]).
- `Forbid` for anything that mustn't overlap (backups, GC).
- Times are in the controller's time zone unless `timeZone` is set.

## Related
- [[Deployment]] · [[StatefulSet]] · [[DaemonSet]]
- [[Dagster]]: when jobs have dependencies, use an orchestrator
- [[Pod]]

## References
[^job]: Kubernetes docs, [Jobs](https://kubernetes.io/docs/concepts/workloads/controllers/job/).
[^cron]: Kubernetes docs, [CronJob](https://kubernetes.io/docs/concepts/workloads/controllers/cron-jobs/).
[^ledge]: ledge-rs, [Helm chart values](https://github.com/guarapiche-labs/ledge-rs/blob/main/deploy/helm/ledge/values.yaml) and [Backing up and restoring](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/backup-restore.md).
