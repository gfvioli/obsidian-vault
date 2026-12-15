---
id: Jujutsu
aliases:
  - jj
tags:
  - tools/terminal
  - git
type: zettel
status: seedling
area: tooling
project: dotfiles
created: 2026-12-15
---
# Jujutsu

**Up:** [[Terminal Workflow MOC]]

## What it is
`jj`: a Git-compatible VCS with a simpler, more powerful model. It uses git repos as the backend, so teammates don't notice.

## Mental model shifts vs git
- The **working copy is a commit** (`@`): no staging area, changes are auto-snapshotted
- **Change IDs** stay stable across rewrites (commit hashes change)
- History rewriting is cheap and safe: descendants get **rebased automatically**
- Conflicts can be committed and resolved later
- **Operation log**: `jj undo` undoes *any* operation
- Branches are called **bookmarks** and don't move automatically

## Workflow
```bash
jj git init --colocate          # in an existing git repo (git still works)
jj st; jj log
jj describe -m "feat: add ingress"   # message for the current change
jj new                          # start a new change on top
jj squash                       # move working changes into the parent
jj edit <change-id>             # go back and edit an older change
jj bookmark set main -r @-
jj git push
jj undo
```

## Related
- [[lazygit]]
- [[GitHub CLI]]

## References
- [Jujutsu docs](https://docs.jj-vcs.dev/latest/)
- [Jujutsu: Git comparison](https://docs.jj-vcs.dev/latest/git-comparison/)
- [Steve Klabnik's Jujutsu tutorial](https://steveklabnik.github.io/jujutsu-tutorial/)
