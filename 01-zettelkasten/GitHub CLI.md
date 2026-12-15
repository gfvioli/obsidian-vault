---
id: "GitHub CLI"
aliases:
  - gh
tags:
  - tools/terminal
  - git
  - ci-cd
type: zettel
status: seedling
area: tooling
project: dotfiles
created: 2026-12-15
---
# GitHub CLI

**Up:** [[Terminal Workflow MOC]] · [[CI-CD and GitOps MOC]]

## What it is
`gh`: GitHub from the terminal (PRs, issues, Actions, releases, API). It's also my git credential helper for github.com (`gh auth git-credential` in `.gitconfig`).

```bash
gh auth login
gh repo clone gfvioli/dagster-delta
gh pr create --fill
gh pr checkout 123; gh pr view --web
gh pr checks; gh run watch          # follow GitHub Actions runs
gh run view --log-failed
gh release create v1.2.0 --generate-notes
gh api repos/{owner}/{repo}/pulls --jq '.[].title'
```

## Related
- [[GitHub Actions]]
- [[lazygit]]

## References
- [GitHub CLI manual](https://cli.github.com/manual/)
