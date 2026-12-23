---
id: "Pod Security Standards"
aliases:
  - PSS
  - "Pod Security Admission"
  - PSA
  - securityContext
  - PodSecurityPolicy
tags:
  - k8s
  - security
type: zettel
status: seedling
area: security
project: ""
created: 2026-12-22
---
# Pod Security Standards

**Up:** [[Security MOC]] · [[Kubernetes MOC]]

## What it is
Three built-in **security profiles** for pods, from permissive to strict, enforced per **namespace** by the built-in **Pod Security Admission** controller[^pss]. It replaced PodSecurityPolicy (PSP), which was removed from Kubernetes.

| Level | Allows | For |
|---|---|---|
| **privileged** | everything | system agents (CNI, CSI, some [[DaemonSet]]s) |
| **baseline** | blocks known privilege escalations: no privileged containers, no host namespaces/ports, no `hostPath`, limited capabilities | most apps, minimal friction |
| **restricted** | baseline + hardening: **run as non-root**, drop ALL capabilities, no privilege escalation, seccomp `RuntimeDefault` | security-sensitive apps; the target |

## How to apply it: namespace labels
```yaml
metadata:
  labels:
    pod-security.kubernetes.io/enforce: baseline     # reject violating pods
    pod-security.kubernetes.io/warn: restricted      # warn on kubectl apply
    pod-security.kubernetes.io/audit: restricted     # annotate audit log
```
Modes: `enforce`, `audit`, `warn`; optionally pin the policy version per mode (`…/enforce-version: v1.xx`)[^psa]. Common rollout: `warn`/`audit` at `restricted` first, fix what complains, then `enforce`.

## Passing "restricted": the pod side
```yaml
securityContext:              # pod level
  runAsNonRoot: true
  seccompProfile: {type: RuntimeDefault}
containers:
  - securityContext:
      allowPrivilegeEscalation: false
      capabilities: {drop: [ALL]}
      readOnlyRootFilesystem: true      # not required by restricted, but good
```
Images that run as a numeric non-root user make this easy: e.g. [[Distroless Images]] `:nonroot` (UID 65532), which is why ledge-rs's Dockerfile sets `USER 65532:65532` numerically so `runAsNonRoot` can be verified.

## Gotchas
- Enforcement applies at pod **creation**; existing pods keep running until replaced. Check with `kubectl label --dry-run=server` to preview violations.
- Controllers (Deployments) still get created when their pods are rejected; look at ReplicaSet events.
- For finer rules (allowed registries, required labels), add a policy engine: Kyverno or OPA Gatekeeper.

## Related
- [[Kubernetes RBAC]]: who may create pods; PSS: what those pods may do
- [[Namespace]]
- [[Network Policy]]
- [[Zero Trust]]

## References
[^pss]: Kubernetes docs, [Pod Security Standards](https://kubernetes.io/docs/concepts/security/pod-security-standards/).
[^psa]: Kubernetes docs, [Pod Security Admission](https://kubernetes.io/docs/concepts/security/pod-security-admission/).
- Kubernetes docs, [Enforce Pod Security Standards with Namespace Labels](https://kubernetes.io/docs/tasks/configure-pod-container/enforce-standards-namespace-labels/)
