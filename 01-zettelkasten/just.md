---
id: just
aliases:
  - justfile
  - mask
  - maskfile
tags:
  - tools
  - dev-env
type: zettel
status: seedling
area: tooling
project: dotfiles
created: 2026-12-15
---
# just

**Up:** [[Terminal Workflow MOC]]

## What it is
A command runner: a saner `make` for project tasks (no `.PHONY`, no tab weirdness, arguments, `.env` loading). Recipes live in a `justfile`.

```just
set dotenv-load

default:
    @just --list

test *args:
    uv run pytest {{args}}

deploy env="dev":
    helm upgrade --install app ./chart -f values-{{env}}.yaml -n {{env}}
```
```bash
just            # list recipes
just test -k merge
just deploy prod
```

## mask (also installed)
Same idea, but tasks are defined in a Markdown file (`maskfile.md`), so docs and commands live together.

## Related
- [[mise]] (also has tasks)
- [[CI-CD]] (call the same recipes locally and in CI)

## References
- [just manual](https://just.systems/man/en/)
- [mask](https://github.com/jacobdeichert/mask)
