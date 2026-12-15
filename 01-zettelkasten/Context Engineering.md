---
id: "Context Engineering"
aliases:
  - "Prompt engineering"
  - "Context window management"
  - Compaction
tags:
  - ai
  - concept
type: zettel
status: seedling
area: ai
project: ""
created: 2026-12-15
---
# Context Engineering

**Up:** [[Agentic AI MOC]]

## What it is
The discipline of getting **the right information into the model's context window, at the right time, in the right amount**. Prompt engineering is a subset of it. The model only knows what's in the context.

## What goes into a request
```
system prompt  ─ harness instructions, rules, tool usage guidance
context files  ─ AGENTS.md, CLAUDE.md (project conventions)
tool defs      ─ names + descriptions + schemas (cost tokens!)
skill index    ─ names + descriptions only (full text loaded on demand)
history        ─ user/assistant messages + tool calls + tool results
retrieved data ─ RAG chunks, memory, ontology context
```

## Techniques
- **Progressive disclosure**: advertise briefly, load details on demand ([[Agent Skills]], tool search)
- **Compaction**: summarize old history when the window fills ([[pi]] keeps originals in the session tree)
- **Sub-agents**: delegate a noisy task (e.g. a codebase search) to a separate context and get back only the summary ([[Multi-Agent Systems]])
- **Truncation & filtering**: harnesses cap tool output (pi: 2000 lines / 50 KB); codemode scripts filter data before the model sees it
- **Structured notes / memory files**: let the agent write a `PLAN.md` or `TODO` and reread it
- **Grounding**: [[RAG]], [[Ontology]]

## Gotcha: context rot
Quality degrades as the context fills with irrelevant tokens, even below the hard limit. More context ≠ better.

## Related
- [[Agent Memory]]
- [[Agent Harness]]

## References
- [Anthropic: Effective context engineering for AI agents](https://www.anthropic.com/research/effective-context-engineering-for-ai-agents)
- [Chroma research: Context rot](https://www.trychroma.com/research/context-rot)
