#!/usr/bin/env bash
# Check external links in vault notes.
# Usage: check_urls.sh [file.md ...]   (default: every note in the vault)
# Output: one line per non-OK URL + a list of redirects (store the final URL in notes).
set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")" && pwd)"
VAULT="${OBSIDIAN_VAULT_PATH:-$(cd "$SCRIPT_DIR/../../.." && pwd)}"
UA="Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/130 Safari/537.36"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

if [ "$#" -gt 0 ]; then
  files=("$@")
else
  mapfile -t files < <(find "$VAULT" -name '*.md' -not -path '*/.obsidian/*' -not -path '*/.git/*')
fi

grep -hoP '\]\(\Khttps?://[^)\s]+' "${files[@]}" | sort -u > "$TMP/urls"
echo "checking $(wc -l < "$TMP/urls") unique URLs..."

export UA
xargs -P 16 -I{} sh -c '
  out=$(curl -s -o /dev/null -L --max-time 25 -A "$UA" -w "%{http_code} %{url_effective}" "{}")
  echo "{} $out"
' < "$TMP/urls" > "$TMP/results"

bad=0
while read -r url code final; do
  case "$code" in
    2??) ;;
    403|429|503)
      snap=$(curl -s --max-time 20 "https://archive.org/wayback/available?url=$url" |
        python3 -c "import sys,json;s=json.load(sys.stdin).get('archived_snapshots',{}).get('closest');print(s['status'] if s else 'NONE')" 2>/dev/null)
      if [ "$snap" = "200" ]; then
        echo "BLOCKED-OK $code $url   (bot-protected; exists in Wayback)"
      else
        echo "CHECK      $code $url   (blocked and no Wayback snapshot)"; bad=$((bad+1))
      fi ;;
    *) echo "DEAD       $code $url"; bad=$((bad+1)) ;;
  esac
done < "$TMP/results"

echo
echo "redirects (consider storing the final URL):"
awk '$2 ~ /^2/ && $1 != $3 {print "  " $1 " -> " $3}' "$TMP/results"

echo
echo "$bad problem URL(s)"
[ "$bad" -eq 0 ]
