---
id: "Conventional Commits"
aliases:
  - "Conventional commit messages"
  - release-please
  - "Semantic versioning"
  - SemVer
tags:
  - ci-cd
  - practices
type: zettel
status: seedling
area: devops
project: ledge-rs
created: 2026-12-22
---
# Conventional Commits

**Up:** [[CI-CD and GitOps MOC]] · [[ledge-rs MOC]]

## What it is
A convention for commit messages that **machines can read**: `type(scope): description`[^cc].
```
feat(server): request limits — failed auths per IP, per-principal rate (#222)
fix(clean-room): wall lock covers cherry-pick and rebase (#247)
docs: going-public checklist
feat!: drop the v0 API          ← "!" or a "BREAKING CHANGE:" footer = breaking
```
| Type | SemVer effect (≥ 1.0) |
|---|---|
| `fix` | PATCH (1.2.3 → 1.2.4) |
| `feat` | MINOR (1.2.3 → 1.3.0) |
| `!` / `BREAKING CHANGE:` | MAJOR (1.2.3 → 2.0.0) |
| `docs`, `chore`, `ci`, `build`, `refactor`, `test` | none by themselves |
**SemVer** = MAJOR.MINOR.PATCH, where MAJOR means breaking changes[^semver]. Below 1.0, "anything may change", and tools usually shift bumps down one level.

## release-please
Google's bot that turns Conventional Commits into releases[^rp].
1. On every push to `main`, it keeps **one release PR** open: version bumps + `CHANGELOG.md` generated from commit subjects.
2. Merging that PR **tags** `vX.Y.Z` and creates the GitHub release.
3. The tag triggers the publishing workflows.

## In ledge-rs
Exactly that flow[^ledge]. The release PR bumps the workspace `Cargo.toml`, `Cargo.lock` and the Helm chart's `version`/`appVersion`; the tag publishes crates (in dependency order), Python wheels (abi3, five platforms) and the multi-arch image + chart, all via trusted publishing ([[Software Supply Chain Security]]). The first release is pinned to v0.1.0; afterwards, below 1.0, `feat` bumps the patch and a breaking change bumps the minor. Squash-merged PR titles become the commit subjects, so PR titles follow the convention.

## Gotchas
- Garbage in, garbage out: a `feat` labeled `chore` never reaches the changelog.
- PRs opened by the default `GITHUB_TOKEN` don't trigger other workflows, so CI won't run on the release PR by itself (ledge-rs documents the workaround).

## Related
- [[Git Hooks]]: `commit-msg` can enforce the format locally
- [[GitHub Actions]]
- [[CI-CD]]
- [[Jujutsu]]: commit messages matter there too

## References
[^cc]: Conventional Commits, [Specification v1.0.0](https://www.conventionalcommits.org/en/v1.0.0/).
[^semver]: [Semantic Versioning 2.0.0](https://semver.org/).
[^rp]: googleapis, [release-please](https://github.com/googleapis/release-please).
[^ledge]: ledge-rs, [Releasing](https://github.com/guarapiche-labs/ledge-rs/blob/main/docs/releasing.md).
