#!/usr/bin/env bash
# Sync the vault with GitHub (main-only workflow), with a secret scan (gitleaks).
#
#   sync.sh ["commit message"]   commit all changes → secret scan → pull --rebase → secret scan → push
#   sync.sh --status             read-only: pending changes, secret scan of them, ahead/behind (agents: run this
#                                first and ask the user before committing)
#   sync.sh --pull               pull only (rebase, autostash); never commits or pushes
#
# Exits non-zero on secrets found, conflicts, or errors. Nothing is pushed in those cases.
# False positive? Add `gitleaks:allow` at the end of the line, or its fingerprint to .gitleaksignore.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")" && pwd)"
VAULT="${OBSIDIAN_VAULT_PATH:-$(cd "$SCRIPT_DIR/../../.." && pwd)}"
cd "$VAULT"

mode="sync"
case "${1:-}" in
  --status) mode="status"; shift ;;
  --pull)   mode="pull";   shift ;;
  -h|--help) sed -n '2,11p' "$0"; exit 0 ;;
esac
msg="${1:-vault sync: $(hostname -s) $(date '+%Y-%m-%d %H:%M')}"

die() { echo "error: $*" >&2; exit 1; }

git rev-parse --is-inside-work-tree >/dev/null 2>&1 || die "$VAULT is not a git repository"
gitdir="$(git rev-parse --git-dir)"
if [ -d "$gitdir/rebase-merge" ] || [ -d "$gitdir/rebase-apply" ] || [ -f "$gitdir/MERGE_HEAD" ]; then
  die "a rebase/merge is in progress, so resolve it first (git status)"
fi
branch="$(git symbolic-ref --short HEAD 2>/dev/null || echo DETACHED)"
[ "$branch" = "main" ] || die "on '$branch', but this vault uses a main-only workflow (git switch main)"

# ---- secret scanning -------------------------------------------------------
GITLEAKS="$(command -v gitleaks || true)"
if [ -z "$GITLEAKS" ] && command -v mise >/dev/null; then GITLEAKS="$(mise which gitleaks 2>/dev/null || true)"; fi
need_gitleaks() {
  [ -n "$GITLEAKS" ] || die "gitleaks is required for the secret scan. Install it: mise use -g gitleaks (or brew/apt), then re-run"
}
scan_staged() {   # scan what is staged for commit
  need_gitleaks
  "$GITLEAKS" git --pre-commit --staged --no-banner --redact -v --log-level error --exit-code 1 . 
}
scan_unpushed() { # scan commits that are about to be pushed
  need_gitleaks
  local range="origin/main..HEAD"
  [ "$(git rev-list --count "$range")" -gt 0 ] || return 0
  "$GITLEAKS" git --log-opts="$range" --no-banner --redact -v --log-level error --exit-code 1 .
}
leak_abort() {
  echo "✗ SECRET SCAN FAILED: possible secret(s) found (shown redacted above). Nothing was pushed." >&2
  echo "  fix: remove the secret from the file(s); if already committed locally, amend/rewrite that commit." >&2
  echo "  false positive: add 'gitleaks:allow' to the line or the fingerprint to .gitleaksignore" >&2
  exit 3
}

# ---- status (read-only) ----------------------------------------------------
if [ "$mode" = "status" ]; then
  git fetch -q origin main || true
  echo "branch main: ahead $(git rev-list --count origin/main..HEAD), behind $(git rev-list --count HEAD..origin/main)"
  if [ -z "$(git status --porcelain)" ]; then
    echo "no local changes"
  else
    echo "local changes (would be committed):"
    git status --short | sed 's/^/  /'
    # scan working-tree changes without touching the real index
    need_gitleaks
    tmpidx="$(mktemp)"; trap 'rm -f "$tmpidx"' EXIT
    cp "$gitdir/index" "$tmpidx"
    if GIT_INDEX_FILE="$tmpidx" git add -A && GIT_INDEX_FILE="$tmpidx" "$GITLEAKS" git --pre-commit --staged --no-banner --redact -v --log-level error --exit-code 1 .; then
      echo "secret scan: clean"
    else
      echo "secret scan: POSSIBLE SECRETS FOUND (see above)"; exit 3
    fi
  fi
  exit 0
fi

# ---- pull only -------------------------------------------------------------
if [ "$mode" = "pull" ]; then
  git fetch -q origin main
  behind="$(git rev-list --count HEAD..origin/main)"
  if [ "$behind" -eq 0 ]; then echo "✓ already up to date with origin/main"; exit 0; fi
  if ! out="$(git -c advice.mergeConflict=false rebase -q --autostash origin/main 2>&1)"; then
    git rebase --abort 2>/dev/null || true
    echo "$out" | grep -E '^CONFLICT|autostash' >&2 || true
    die "conflict while pulling. Nothing changed; resolve manually with: git pull --rebase --autostash"
  fi
  echo "✓ pulled $behind commit(s) from origin/main (local uncommitted changes kept)"
  exit 0
fi

# ---- full sync -------------------------------------------------------------
# 1. commit local changes (after scanning them)
git add -A
if git diff --cached --quiet; then
  echo "• nothing to commit"
else
  if ! scan_staged; then git reset -q; leak_abort; fi
  changed="$(git diff --cached --name-only | wc -l)"
  git commit -q -m "$msg"
  echo "• committed $changed file(s): $msg (secret scan: clean)"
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

# 3. scan everything about to be pushed, then push
ahead="$(git rev-list --count origin/main..HEAD)"
if [ "$ahead" -gt 0 ]; then
  scan_unpushed || leak_abort
  git push -q origin main
  echo "• pushed $ahead commit(s) (secret scan: clean)"
else
  echo "• nothing to push"
fi

echo "✓ in sync: $(git log -1 --format='%h %s')"
