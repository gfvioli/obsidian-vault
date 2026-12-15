---
id: RAG
aliases:
  - "Retrieval-Augmented Generation"
  - "Vector search"
  - Embeddings
tags:
  - ai
  - concept
  - data
type: zettel
status: seedling
area: ai
project: ""
created: 2026-12-15
---
# RAG

**Up:** [[Agentic AI MOC]]

## What it is
**Retrieval-Augmented Generation**: before answering, retrieve relevant documents and put them into the context, so the model answers from *your* data rather than its training.

## Classic pipeline
```
ingest:  docs → chunk → embed (vector) → vector store
query:   question → embed → similarity search (+ keyword/hybrid, rerank) → top-k chunks → prompt → answer (with citations)
```

## Agentic RAG
Instead of one fixed retrieval step, retrieval is a **tool** the agent calls as often as needed (search, refine query, read more), e.g. Foundry "file search", ADK RAG tools, or a coding agent using `rg` on a repo (that's retrieval too!).

## Beyond vectors
- **GraphRAG / knowledge graphs**: retrieve entities + relationships, see [[Ontology]]
- **Structured data**: text-to-SQL over a warehouse ([[Snowflake]], [[Databricks]]), where a semantic layer/ontology helps the model use the right definitions

## Related
- [[Agent Memory]]
- [[Context Engineering]]
- [[Lakehouse]]

## References
- [Lewis et al., Retrieval-Augmented Generation (2020)](https://arxiv.org/abs/2005.11401)
- [Anthropic: Contextual retrieval](https://www.anthropic.com/research/contextual-retrieval)
- [Microsoft GraphRAG](https://microsoft.github.io/graphrag/)
