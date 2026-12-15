---
id: "jq and yq"
aliases:
  - jq
  - yq
tags:
  - tools/terminal
  - k8s
type: zettel
status: seedling
area: tooling
project: dotfiles
created: 2026-12-15
---
# jq and yq

**Up:** [[Terminal Workflow MOC]]

## What they are
- **jq**: query/transform JSON
- **yq** (mikefarah, Go): same syntax for YAML (+ JSON/XML/TOML), essential for k8s manifests

Both are installed via [[mise]]. The global alias `JQ` in [[zsh]] pipes into jq.

## jq
```bash
kubectl get pods -o json | jq -r '.items[] | select(.status.phase != "Running") | .metadata.name'
curl -s api/... | jq '.data | length'
jq -r '.[] | [.name, .version] | @tsv' deps.json
```

## yq
```bash
yq '.spec.template.spec.containers[0].image' deploy.yaml
yq -i '.images[0].newTag = "1.4.3"' overlays/prod/kustomization.yaml   # what CI does in GitOps
yq -o json values.yaml | jq ...
yq ea '. as $i ireduce ({}; . * $i)' base.yaml override.yaml          # deep merge
```

## Related
- [[Kustomize]]
- [[GitOps]]
- [[Nushell]] (structured data natively)

## References
- [jq manual](https://jqlang.org/manual/)
- [yq docs (mikefarah)](https://mikefarah.gitbook.io/yq)
