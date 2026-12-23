---
id: "Git Hooks"
aliases:
  - githooks
  - "pre-commit hook"
  - "commit-msg hook"
  - core.hooksPath
  - "DCO sign-off"
tags:
  - tools/terminal
  - ci-cd
type: zettel
status: seedling
area: tooling
project: ""
created: 2026-12-22
---
# Git Hooks

**Up:** [[Terminal Workflow MOC]] · [[CI-CD and GitOps MOC]]

## What it is
Executable scripts Git runs at fixed points (before a commit, on the commit message, before a push…). Non-zero exit = Git aborts the action. They live in `.git/hooks/` by default, or in any directory set with **`core.hooksPath`**[^githooks].

| Hook | Runs | Typical use |
|---|---|---|
| `pre-commit` | before the commit is created | lint, format, secret scan on staged files |
| `prepare-commit-msg` | before the editor opens | add trailers / templates |
| `commit-msg` | after the message is written | enforce [[Conventional Commits]], require `Signed-off-by` |
| `pre-push` | before pushing | run tests, block pushes to `main` |

## Sharing hooks with a team
`.git/hooks/` isn't versioned, so hooks don't travel with a clone. Two ways:
- commit them in a folder (e.g. `.githooks/`) and have each contributor run `git config core.hooksPath .githooks` once (usually via an install script);
- use a framework: `pre-commit` (Python), lefthook, husky (JS).

## Example: ledge-rs's hooks
`./scripts/install-hooks.sh` sets `core.hooksPath .githooks`[^ledge], which enables these hooks:
- `pre-commit`: the clean-room **wall lock** check, then the wall scan of staged files ([[Clean-Room Design]]);
- `prepare-commit-msg`: an `Agent-Session-ID` trailer (traceability for agent-written commits);
- `commit-msg`: **DCO sign-off** + Conventional Commits ([[Open Source Licensing]]);
- `pre-push`: guards against pushing to `main` and checks signatures.
The vault itself does something similar in spirit: `sync.sh` runs gitleaks before every commit.

## Gotchas
- **Hooks are advisory**: anyone can skip them (`git commit --no-verify`) or never install them. Anything that *must* hold has to run in CI too (ledge-rs runs the same wall scan in CI on every push).
- Keep them fast; slow hooks get bypassed.
- Hooks run with the committer's environment; don't assume tools are installed (pin them, e.g. with [[mise]]).

## Related
- [[Jujutsu]]: has its own story for hooks
- [[GitHub Actions]]: where the non-bypassable checks live
- [[lazygit]]

## References
[^githooks]: Git docs, [githooks](https://git-scm.com/docs/githooks).
[^ledge]: ledge-rs, [`scripts/install-hooks.sh`](https://github.com/guarapiche-labs/ledge-rs/blob/main/scripts/install-hooks.sh) and [CONTRIBUTING.md](https://github.com/guarapiche-labs/ledge-rs/blob/main/CONTRIBUTING.md).
- pre-commit, [pre-commit.com](https://pre-commit.com/)
