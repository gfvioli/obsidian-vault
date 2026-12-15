---
id: "ADK Recipes (google)"
aliases:
  - adk-recipes
tags:
  - source
  - ai
type: source
status: in-progress
area: ""
project: ""
created: 2026-12-15
author: "Google (agents-cli team + community)"
local_path: ~/adk-recipes
url: https://github.com/google/adk-recipes
---
# ADK Recipes (google)

**Up:** [[Agentic AI MOC]]

**Author:** Google
**Link:** https://github.com/google/adk-recipes (cloned at `~/adk-recipes`)

## Why I'm consuming this
Small, runnable [[Google ADK]] agents ("recipes", not "samples") to learn patterns.

## Structure
- `core/`: canonical patterns (OAuth flows, session memory, guardrails, RAG), Python & Go
- `contrib/`: community and vertical agents (e.g. retail product search, virtual try-on) deployable to Agent Engine / Gemini Enterprise / Cloud Run / Agent Garden
- `plugins/`: vertical **skill plugins** shipped as [[Agent Skills]] (`SKILL.md` + `EVAL.yaml`)
- `AGENTS.md`: a great real-world [[AGENTS.md Format|AGENTS.md]] example (terminology rules, "never commit unless explicitly asked", deprecated models list)

## Atomic notes extracted
- [[Google ADK]]
- [[Agent Skills]]
- [[AGENTS.md Format]]
- [[Agent Observability and Evals]]

## Action items
- [ ] Run 3 `core/` recipes: session memory, guardrails, RAG
- [ ] Note each pattern as a zettel

## References
- [google/adk-recipes](https://github.com/google/adk-recipes)
- [ADK docs](https://adk.dev/)
