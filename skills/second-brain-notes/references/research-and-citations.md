# Research & citations

## Where facts come from (best first)
1. **Official docs** of the product (fetched now, not remembered)
2. **Specs / RFCs / standards** (MCP spec repo, A2A spec, agentskills.io, IETF RFCs)
3. **The project's README / repo** via GitHub API
4. **Vendor comparison guides** for cross-provider topics (Google's AWS/Azure/GCP comparison, Microsoft's "Azure for AWS professionals")
5. **Original papers / well-known posts** (ReAct, RAG, Lakehouse, Anthropic engineering posts, Simon Willison)
6. **Local material**: the user's repos in `~`, dotfiles, installed CLIs' `--help`, pi's local docs

## Fetching
```bash
# GitHub README / file (raw)
gh api repos/OWNER/REPO/readme -H "Accept: application/vnd.github.raw"
gh api repos/OWNER/REPO/contents/path/file.md -H "Accept: application/vnd.github.raw"
gh api repos/OWNER/REPO --jq '"\(.full_name) | \(.description) | pushed=\(.pushed_at)"'   # also reveals renames/redirects

# Docs page → readable text
curl -sL "$URL" | python3 -c "
import sys,re,html
t=sys.stdin.read()
m=re.search(r'<main.*?</main>',t,re.S) or re.search(r'<article.*?</article>',t,re.S); t=m.group(0) if m else t
t=re.sub(r'<script.*?</script>|<style.*?</style>','',t,flags=re.S)
t=re.sub(r'</(td|th)>',' | ',t); t=re.sub(r'</tr>|<br\s*/?>|</p>|</h\d>|</li>','\n',t)
t=re.sub(r'<[^>]+>','',t); t=html.unescape(t)
print('\n'.join(l.strip() for l in t.splitlines() if len(l.strip())>3))"

# Tables (e.g. cloud comparison) → rows
python3 - <<'EOF'
import re,html,json,urllib.request
t=urllib.request.urlopen(URL).read().decode()
rows=[[re.sub(r'\s+',' ',html.unescape(re.sub(r'<[^>]+>',' ',c))).strip()
       for c in re.findall(r'<t[dh][^>]*>(.*?)</t[dh]>',tr,re.S)]
      for tr in re.findall(r'<tr.*?</tr>',t,re.S)]
EOF
```

## What must be cited inline (`[^key]` footnotes)
- **Renames** ("formerly X"): AI and cloud products rename constantly (Azure AI Foundry → Microsoft Foundry, Dataproc → Managed Service for Apache Spark…)
- **Versions & dates** (spec revisions, releases, retirements)
- **Prices & limits** (control-plane fees, retention days)
- **Governance / ownership** (donated to Linux Foundation, foundation-owned…)
- **Surprising claims** a reader would want to check
- Claims about **the user's tools** from local docs: cite the local path

Footnote definitions go under `## References`, one per line:
`[^key]: Publisher, [Page title](https://url) (Mon YYYY).` Keys must be unique per note, and every marker needs a definition (check_vault.py enforces this).

## References list
2–5 links per note: official docs, then spec/paper/repo, then one good explainer. Prefer stable, canonical URLs.

## URL hygiene
- Run `scripts/check_urls.sh` on new/changed notes.
- **Store the final URL after redirects** (docs move: `cloud.google.com/... → docs.cloud.google.com/...`, `docs.anthropic.com → platform.claude.com / code.claude.com`, `docs.dagster.io → dagster.io/docs`).
- 403/429 from bot protection: confirm through the Wayback Machine (`https://archive.org/wayback/available?url=...`), which the script does automatically.
- A 200 can still be a soft 404, so check the page title for the key citations.

## When you can't verify
Say so in the note ("(verify current naming)", "from memory, unverified"), keep it out of footnotes, and tell the user in the final report.
