---
id: "JSON Schema"
aliases:
  - values.schema.json
  - "Schema validation"
tags:
  - protocol
  - k8s
type: zettel
status: seedling
area: devops
project: ledge-rs
created: 2026-12-22
---
# JSON Schema

**Up:** [[Kubernetes MOC]] · [[ledge-rs MOC]]

## What it is
A declarative language for defining the **structure and constraints of JSON data**: which fields exist, their types, allowed values, what's required[^js]. Because YAML is a superset of JSON's data model, it validates YAML too. It's everywhere config is: [[Kubernetes]] CRDs (OpenAPI v3 schemas), [[OpenAPI]] 3.1 bodies, [[Helm]] values, editor autocompletion (VS Code / Neovim via yaml-language-server).

An illustrative schema:
```json
{
  "type": "object",
  "additionalProperties": false,
  "required": ["storage"],
  "properties": {
    "storage":  { "type": "string", "minLength": 1 },
    "cacheMiB": { "type": "integer", "minimum": 16 },
    "image": { "type": "object", "properties": {
      "pullPolicy": { "enum": ["Always", "IfNotPresent", "Never"] } } }
  }
}
```

## Helm's `values.schema.json`
An optional file in a chart; Helm validates the merged values against it on `helm install`, `upgrade`, `lint` and `template`[^helm]. Without it, a typo like `resouces:` is silently ignored and you deploy defaults.

## In ledge-rs
The chart's `values.schema.json` uses **`"additionalProperties": false` at every level**, so a misspelled or unknown value **fails the install** instead of being ignored, and enums catch invalid choices (e.g. `pullPolicy`)[^ledge]. Repo rule (AGENTS.md): every new chart value goes into both `values.yaml` and the schema. The chart's Prometheus resources are also validated against the Operator's CRD schemas in CI ([[Prometheus Alerting]]).

## Example
```bash
helm lint deploy/helm/ledge
helm template x deploy/helm/ledge --set cacheMib=256    # typo (the value is cacheMiB)
# Error: values don't meet the specifications of the schema(s) in the following chart(s):
# ledge:
# - at '': additional properties 'cacheMib' not allowed
```

## Gotchas
- `additionalProperties: false` breaks charts that expect users to pass arbitrary extra keys; give those an explicit open object (e.g. `podAnnotations`).
- Several drafts exist (draft-07 is what Helm examples use; 2020-12 is newer); tools differ in support.
- Schemas validate shape, not meaning ("bucket exists", "role has access").

## Related
- [[Helm]]
- [[OpenAPI]]
- [[Operators and CRDs]]: CRDs carry an OpenAPI v3 schema
- [[jq and yq]]

## References
[^js]: JSON Schema, [What is JSON Schema?](https://json-schema.org/overview/what-is-jsonschema).
[^helm]: Helm docs, [Charts: Schema Files](https://helm.sh/docs/topics/charts/#schema-files).
[^ledge]: ledge-rs, [Helm chart `values.schema.json`](https://github.com/guarapiche-labs/ledge-rs/blob/main/deploy/helm/ledge/values.schema.json).
- JSON Schema, [Specification](https://json-schema.org/specification)
