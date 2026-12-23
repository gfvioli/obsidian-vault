---
id: "GitHub Actions"
aliases:
  - GHA
  - "GitHub workflows"
tags:
  - ci-cd
  - tools
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-15
---
# GitHub Actions

**Up:** [[CI-CD and GitOps MOC]]

## What it is
GitHub's CI/CD. **Workflows** (`.github/workflows/*.yaml`) are triggered by **events**, run **jobs** on **runners**, and jobs are made of **steps** (shell or reusable **actions**).

## Example: build & push image
```yaml
name: build
on:
  push: { branches: [main] }
permissions:
  contents: read
  packages: write
jobs:
  image:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: docker/login-action@v3
        with:
          registry: ghcr.io
          username: ${{ github.actor }}
          password: ${{ secrets.GITHUB_TOKEN }}
      - uses: docker/build-push-action@v6
        with:
          push: true
          tags: ghcr.io/${{ github.repository }}:${{ github.sha }}
```

## Gotchas / security
- Pin third-party actions to a commit SHA (supply-chain attacks happen).
- Use **OIDC** to cloud providers instead of long-lived keys.
- Set minimal `permissions:`.
- Test locally with `act`.

## Related
- [[Conventional Commits]]: release-please runs as an Action
- [[Software Supply Chain Security]]: attestations and trusted publishing from Actions
- [[CI-CD]]
- [[Container Image]]
- [[Secrets Management]]

## References
- [GitHub Actions docs](https://docs.github.com/en/actions)
- [Security hardening for GitHub Actions](https://docs.github.com/en/actions/reference/security/secure-use)
- [act (run Actions locally)](https://github.com/nektos/act)
