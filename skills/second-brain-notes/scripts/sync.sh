#!/usr/bin/env bash
# Sync the vault with GitHub (main-only workflow):
#   1. commit any local changes (all files)
#   2. pull --rebase from origin/main
#   3. push to origin/main
# Usage: sync.sh ["commit message"]
# Safe to run any time; does nothing if already in sync. Exits non-zero on conflicts.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")" && pwd)"
VAULT="${OBSIDIAN_VAULT_PATH:-$(cd "$SCRIPT_DIR/../../.." && pwd)}"
cd "$VAULT"

git rev-parse --is-inside-work-tree >/dev/null 2>&1 || { echo "error: $VAULT is not a git repository" >&2; exit 2; }

gitdir="$(git rev-parse --git-dir)"
if [ -d "$gitdir/rebase-merge" ] || [ -d "$gitdir/rebase-apply" ] || [ -f "$gitdir/MERGE_HEAD" ]; then
  echo "error: a rebase/merge is in progress, so resolve it first (git status)" >&2
  exit 1
fi

branch="$(git symbolic-ref --short HEAD 2>/dev/null || echo DETACHED)"
if [ "$branch" != "main" ]; then
  echo "error: on '$branch', but this vault uses a main-only workflow (git switch main)" >&2
  exit 1
fi

msg="${1:-vault sync: $(hostname -s) $(date '+%Y-%m-%d %H:%M')}"

# 1. commit local changes
git add -A
if git diff --cached --quiet; then
  echo "• nothing to commit"
else
  changed="$(git diff --cached --name-only | wc -l)"
  git commit -q -m "$msg"
  echo "• committed $changed file(s): $msg"
fi

# 2. pull (rebase local commits on top of the remote)
git fetch -q origin main
behind="$(git rev-list --count HEAD..origin/main)"
if [ "$behind" -gt 0 ]; then
  if ! out="$(git -c advice.mergeConflict=false rebase -q origin/main 2>&1)"; then
    git rebase --abort || true
    echo "$out" | grep '^CONFLICT' >&2 || true
    echo "error: conflict while rebasing on origin/main. Your commits are safe and nothing was pushed." >&2
    echo "       resolve manually: git pull --rebase, fix the files, git add <files>, git rebase --continue" >&2
    exit 1
  fi
  echo "• pulled $behind commit(s) from origin/main"
else
  echo "• already up to date with origin/main"
fi

# 3. push
ahead="$(git rev-list --count origin/main..HEAD)"
if [ "$ahead" -gt 0 ]; then
  git push -q origin main
  echo "• pushed $ahead commit(s)"
else
  echo "• nothing to push"
fi

echo "✓ in sync: $(git log -1 --format='%h %s')"
