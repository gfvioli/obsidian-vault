#!/usr/bin/env bash
# Save notes through obsidian.nvim (headless) so its frontmatter formatting is applied once,
# then verify that only the frontmatter changed (note bodies must be byte-identical).
# Usage: normalize_frontmatter.sh <note.md> [...]
set -euo pipefail

[ "$#" -gt 0 ] || { echo "usage: $0 <note.md> [...]" >&2; exit 2; }
command -v nvim >/dev/null || { echo "nvim not found" >&2; exit 2; }

BACKUP="$(mktemp -d)"
trap 'rm -rf "$BACKUP"' EXIT

args=()
i=0
for f in "$@"; do
  [ -f "$f" ] || { echo "missing: $f" >&2; exit 2; }
  cp "$f" "$BACKUP/$i"
  args+=("$(readlink -f "$f")")
  i=$((i+1))
done

cd "$(dirname "${args[0]}")"
argline=""
for a in "${args[@]}"; do argline+="$(printf '%q ' "$a")"; done
timeout 300 nvim --headless "+sleep 1" "+args $argline" "+argdo sleep 50m | w" +qa >/dev/null 2>&1 || true

# body = everything after the closing frontmatter delimiter
body() { python3 -c "import sys;t=open(sys.argv[1]).read();print(t.split('---',2)[2] if t.startswith('---') else t,end='')" "$1"; }

fail=0
i=0
for a in "${args[@]}"; do
  if ! diff -q <(body "$BACKUP/$i") <(body "$a") >/dev/null; then
    echo "BODY CHANGED: $a (restoring original)"; cp "$BACKUP/$i" "$a"; fail=1
  fi
  i=$((i+1))
done
[ "$fail" -eq 0 ] && echo "normalized ${#args[@]} note(s); bodies unchanged"
exit "$fail"
