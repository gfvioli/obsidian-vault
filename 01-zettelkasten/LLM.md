---
id: LLM
aliases:
  - "Large Language Model"
  - Model
  - "Foundation model"
tags:
  - ai
  - concept
type: zettel
status: seedling
area: ai
project: ""
created: 2026-12-15
---
# LLM

**Up:** [[Agentic AI MOC]]

## What it is
A Large Language Model predicts the next **token** (a word piece) given previous tokens. Chat models are trained to follow instructions and to emit **structured tool calls** ([[Tool Calling]]).

## Facts that explain most agent behavior
- **Stateless**: each request sends the *entire* conversation again. "Memory" is just re-sending history (see [[Agent Memory]]).
- **Context window**: the max tokens per request (system prompt + history + tool results + output). Everything the model "knows" about your task must fit in here, see [[Context Engineering]].
- **Cost/latency ∝ tokens**: input tokens (often cached cheaper via *prompt caching*) and output tokens.
- **Non-deterministic**: the same input can give different outputs, so you need evals, not just unit tests ([[Agent Observability and Evals]]).
- **Knowledge cutoff**: it doesn't know recent things unless you provide them ([[RAG]], web search tools).
- **Reasoning / thinking models** spend extra tokens "thinking" before answering, which helps with multi-step planning.

## Providers & access
Anthropic (Claude), OpenAI (GPT), Google (Gemini), plus open-weight models (Llama, Qwen, Mistral, DeepSeek…) run locally (llama.cpp, Ollama) or via clouds. Platforms like [[Microsoft Foundry]] host catalogs of thousands of models.

## Related
- [[Tool Calling]]
- [[Agent Loop]]

## References
- [Anthropic docs](https://platform.claude.com/docs/en/home)
- [OpenAI platform docs](https://developers.openai.com/api/docs)
- [Google Gemini API docs](https://aistudio.google.com/docs)
- [Anthropic: Prompt caching](https://platform.claude.com/docs/en/build-with-claude/prompt-caching)
