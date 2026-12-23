---
id: "Kubernetes Probes"
aliases:
  - "Liveness probe"
  - "Readiness probe"
  - "Startup probe"
  - "Health checks"
  - /healthz
  - /readyz
tags:
  - k8s
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-22
---
# Kubernetes Probes

**Up:** [[Kubernetes MOC]]

## What it is
Checks the kubelet runs against each container to decide **whether to restart it** and **whether to send it traffic**[^probes].

| Probe | Question | On failure |
|---|---|---|
| **startup** | has the app finished starting? | kill & restart; liveness/readiness wait until it succeeds |
| **liveness** | is the process stuck beyond repair? | **kill & restart** the container |
| **readiness** | can it serve requests *right now*? | remove the pod from [[Kubernetes Service]] endpoints (no restart) |

Mechanisms: `httpGet` (2xx–3xx = success), `tcpSocket`, `grpc`, `exec`. Tuning: `periodSeconds`, `failureThreshold`, `timeoutSeconds`, `initialDelaySeconds`.

## The golden rule
- **Liveness checks only the process itself.** Never check dependencies (DB, S3, IdP) in liveness: if the database blips, every pod restarts at once and you turn an outage into a crash loop.
- **Readiness may check dependencies** the pod truly can't serve without: failing readiness just takes the pod out of rotation until things recover.

## Example: ledge-server
A clean split, from its Helm chart and design[^ledge].
```yaml
livenessProbe:
  httpGet: {path: /healthz, port: http}     # "the process is alive"
  periodSeconds: 10
readinessProbe:
  httpGet: {path: /readyz, port: http}      # storage root reachable (cheap LIST) + OIDC issuer metadata fetched
  periodSeconds: 5
  failureThreshold: 3
```
The `/healthz` + `/readyz` naming follows Kubernetes' own API server convention[^apiserver].

## Gotchas
- Probes run *per container*, so an expensive readiness check × many pods × short period = real load on the dependency. Keep them cheap.
- A slow-starting app without a startup probe gets killed by liveness before it's up.
- `exec` probes need a shell or binary in the image; [[Distroless Images]] usually mean HTTP probes.
- Readiness also gates rolling updates: a new pod that never becomes ready stalls the rollout (good).

## Related
- [[Pod]]
- [[Graceful Shutdown]]: the other half of zero-downtime deploys
- [[Deployment]]
- [[Load Balancer]]: health checks at the LB layer are the same idea

## References
[^probes]: Kubernetes docs, [Liveness, Readiness, and Startup Probes](https://kubernetes.io/docs/concepts/workloads/pods/probes/).
[^ledge]: ledge-rs, [chart `deployment.yaml`](https://github.com/guarapiche-labs/ledge-rs/blob/main/deploy/helm/ledge/templates/deployment.yaml) and [design 0002: Operations](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/design/0002-service.md).
[^apiserver]: Kubernetes docs, [Kubernetes API health endpoints](https://kubernetes.io/docs/reference/using-api/health-checks/).
- Kubernetes docs, [Configure Liveness, Readiness and Startup Probes](https://kubernetes.io/docs/tasks/configure-pod-container/configure-liveness-readiness-startup-probes/)
