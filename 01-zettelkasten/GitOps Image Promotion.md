---
id: "GitOps Image Promotion"
aliases:
  - "Argo CD Image Updater"
  - "Flux image automation"
  - "Image tag bump"
  - "Environment promotion"
tags:
  - gitops
  - ci-cd
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-23
---
# GitOps Image Promotion

**Up:** [[CI-CD and GitOps MOC]]

## The problem
In [[GitOps]], the cluster runs whatever image tag is **in Git**. After CI pushes `app:1.4.2`, *something* has to change the tag in the config repo. That "something" is the promotion mechanism, and it's the open question **"Image Updater vs CI committing the tag?"**.

## The options
| Approach | How | Pros | Cons |
|---|---|---|---|
| **CI commits the tag** | the CI job (after build + scan) opens a PR or pushes a commit bumping `values.yaml`/`kustomization.yaml` in the config repo | explicit, reviewable, one pipeline you already have; promotion to prod is just another PR | CI needs write access to the config repo; tightly couples app and config pipelines |
| **Argo CD Image Updater** | watches the registry, picks a tag by policy (semver, latest, digest), and writes it back (Git write-back, or parameter override in ArgoCD)[^aciu] | decoupled from CI; registry is the trigger | another controller; registry credentials in-cluster; less visible than a PR; still under active development (v1 moved config into an `ImageUpdater` CRD) |
| **Flux image automation** | `ImageRepository` + `ImagePolicy` select a tag, `ImageUpdateAutomation` commits it to Git[^flux] | first-class in Flux, commits are real Git history | Flux-specific |
| **Promotion tools** | Kargo and similar model stages (dev → staging → prod) and promote "freight" between them | explicit multi-env promotion with gates | yet another system |

## Rules of thumb (opinion)
- **One environment, simple pipeline**: CI commits the tag (or opens a PR). Boring and visible.
- **Many services, auto-deploy to dev**: an image updater for dev, PR-based promotion for prod.
- **Always pin by digest** (or immutable tags) in what Git records ([[Image Scanning and Signing]]).
- Keep "deploy to prod" a **reviewed Git change**: that's the audit trail GitOps promises.

## Gotchas
- Two writers to the same file (CI and an updater) fight; pick one per environment.
- Write-back commits can trigger CI loops; skip CI on bot commits or use a separate config repo.
- Semver policies need disciplined tagging ([[Conventional Commits]] + release automation help).

## Related
- [[ArgoCD]] · [[Flux CD]]
- [[GitOps]]
- [[Deployment Strategies]]: what happens after the tag lands
- [[GitHub Actions]]

## References
[^aciu]: Argo CD Image Updater, [documentation](https://argocd-image-updater.readthedocs.io/en/stable/).
[^flux]: Flux docs, [Automate image updates to Git](https://fluxcd.io/flux/guides/image-update/).
- Kargo, [docs](https://docs.kargo.io/)
