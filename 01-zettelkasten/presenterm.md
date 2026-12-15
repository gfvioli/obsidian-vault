---
id: presenterm
aliases: []
tags:
  - tools/terminal
  - writing
type: zettel
status: seedling
area: tooling
project: dotfiles
created: 2026-12-15
---
# presenterm

**Up:** [[Terminal Workflow MOC]]

## What it is
Markdown slideshows **in the terminal**: themes, code highlighting, executable code blocks, images and mermaid diagrams.

```markdown
# Intro to ArgoCD
---
- GitOps
- Reconciliation
<!-- end_slide -->
```bash +exec
kubectl get applications -n argocd
```
```
`presenterm talk.md` · `presenterm -e talk.md --export-pdf`

## Related
- [[Quarto]]

## References
- [presenterm docs](https://mfontanini.github.io/presenterm/)
