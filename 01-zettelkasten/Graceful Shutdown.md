---
id: "Graceful Shutdown"
aliases:
  - SIGTERM
  - terminationGracePeriodSeconds
  - "preStop hook"
  - "Connection draining"
tags:
  - k8s
  - containers
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-22
---
# Graceful Shutdown

**Up:** [[Kubernetes MOC]]

## What it is
Stopping a process **without dropping work in flight**: stop accepting new requests, finish (or hand back) the ones running, flush buffers, then exit. On Kubernetes this happens on every deploy, scale-down and node drain, so it's the difference between "rolling update" and "rolling 502s".

## What Kubernetes does when a pod is deleted[^lifecycle]
1. The pod is marked terminating; endpoint controllers start **removing it from Service endpoints** (asynchronously!).
2. The `preStop` hook runs, if any.
3. The kubelet sends **SIGTERM** to the main process of each container.
4. After `terminationGracePeriodSeconds` (default **30 s**), anything still running gets **SIGKILL**.

## What the app must do
- **Handle SIGTERM** (many runtimes don't by default; PID 1 in a container also doesn't get default signal handling).
- Stop accepting, **drain in-flight requests**, close keep-alive connections, flush logs/metrics/queues.
- Finish within the grace period (raise it for long requests).

## The endpoint race
Steps 1 and 3 run concurrently, so for a moment load balancers may still send new requests to a pod that already got SIGTERM. Common fix: a short `preStop` sleep (a few seconds) so endpoint removal propagates before the app stops listening. (Newer Kubernetes versions offer a built-in `sleep` action for `preStop`, handy for shell-less images.)

## Example
ledge-server (Rust/axum) waits for Ctrl-C *or* SIGTERM, logs "shutdown signal received; draining in-flight requests", and lets axum's `with_graceful_shutdown` finish open requests; the chart sets `terminationGracePeriodSeconds: 30`[^ledge]. Its audit log buffers events for up to 5 s, which is exactly the kind of buffer a clean shutdown must flush ([[Hash Chain]]).

```rust
axum::serve(listener, app)
    .with_graceful_shutdown(shutdown_signal())   // resolves on SIGINT or SIGTERM
    .await?;
```

## Gotchas
- Shell-form `CMD foo` in a Dockerfile runs `sh -c`, which may not forward SIGTERM to your app; use exec form `["foo"]`.
- Readiness should start failing during drain so nothing new is routed ([[Kubernetes Probes]]).
- Long-running jobs need checkpointing, not just a longer grace period.

## Related
- [[Kubernetes Probes]]
- [[PodDisruptionBudget]]
- [[Pod]]
- [[Load Balancer]]: connection draining at the LB

## References
[^lifecycle]: Kubernetes docs, [Pod Lifecycle: termination of Pods](https://kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle/#pod-termination).
[^ledge]: ledge-rs, [`crates/ledge-rs-server/src/main.rs`](https://github.com/guarapiche-labs/ledge-rs/blob/main/crates/ledge-rs-server/src/main.rs) and [chart values](https://github.com/guarapiche-labs/ledge-rs/blob/main/deploy/helm/ledge/values.yaml).
- Kubernetes docs, [Container lifecycle hooks](https://kubernetes.io/docs/concepts/containers/container-lifecycle-hooks/)
- Docker docs, [ENTRYPOINT: shell vs exec form](https://docs.docker.com/reference/dockerfile/#shell-and-exec-form)
