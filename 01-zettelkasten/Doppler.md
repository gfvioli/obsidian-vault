---
id: Doppler
aliases:
  - "doppler cli"
tags:
  - security
  - tools
type: zettel
status: seedling
area: tooling
project: dotfiles
created: 2026-12-15
---
# Doppler

**Up:** [[Security MOC]]

## What it is
A SaaS **secrets manager**: projects → environments (dev/stg/prd) → configs, injected into apps, CI and k8s instead of `.env` files.

```bash
doppler login
doppler setup                       # link this directory to project/config
doppler secrets                     # list
doppler run -- uv run dagster dev   # inject secrets as env vars
doppler secrets download --no-file --format env
```

## Integrations
[[GitHub Actions]], Kubernetes Operator (syncs to k8s Secrets), [[Terraform]] provider, cloud secret managers.

## Related
- [[Secrets Management]]
- [[pass]]

## References
- [Doppler docs](https://docs.doppler.com/docs/start)
- [Doppler CLI](https://docs.doppler.com/docs/cli)
