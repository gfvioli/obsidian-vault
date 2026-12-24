---
id: "Agent Evals in CI"
aliases:
  - "LLM evals in CI"
  - pass@k
  - pass^k
  - "Regression evals"
  - promptfoo
  - "Inspect AI"
tags:
  - ai
  - ci-cd
type: zettel
status: seedling
area: ai
project: ""
created: 2026-12-23
---
# Agent Evals in CI

**Up:** [[Agentic AI MOC]] · [[CI-CD and GitOps MOC]]

## What it is
Running a suite of **agent tasks with automatic grading** on every change to prompts, tools, skills or model versions, so regressions are caught like failing tests. Answers the MOC's open question "How do I evaluate an agent in CI?". Background (tracing, graders) is in [[Agent Observability and Evals]].

## Vocabulary (from Anthropic's evals guide)[^evals]
| Term | Meaning |
|---|---|
| task | one input/scenario with success criteria |
| trial | one run of a task (agents are non-deterministic, so run several) |
| grader | logic that scores an aspect of the run: code checks, LLM-as-judge with a rubric, human |
| transcript (trace, trajectory) | the full record of a trial: outputs, tool calls, intermediate results |
| outcome | the final state of the environment (did the booking actually exist?), not just what the agent *said* |

## Two numbers for non-determinism
- **pass@k**: probability of **at least one** success in k trials (rises with k). Fine when retries are cheap and one good answer is enough.
- **pass^k**: probability that **all** k trials succeed (falls with k): what matters for user-facing reliability. 75% per trial → (0.75)³ ≈ 42% for pass^3[^evals].

## Two kinds of suites
- **Capability evals**: hard tasks you're hill-climbing on; low pass rates are expected.
- **Regression evals**: tasks the agent already handles; should be near 100%, and any drop means something broke. Capability tasks that reach high pass rates "graduate" into the regression suite[^evals].
CI runs the **regression** suite on every PR; the capability suite on a schedule or on demand (it's slower and costlier).

## A practical CI recipe
1. **Dataset**: 20–100 real tasks from production traces or bug reports, each with a checkable outcome (tests pass, file contains X, correct tool called, refuses when it should).
2. **Graders**: prefer **code-based** checks (deterministic, cheap); use LLM-as-judge only for fuzzy qualities, with a rubric and a pinned judge model.
3. **Trials**: k = 3–5 per task; report pass^k (or pass@1 averaged) with the trial count.
4. **Gate**: fail the PR if the regression pass rate drops below a threshold *or* by more than the run-to-run noise (measure noise first by running the same commit twice).
5. **Cost control**: run on changes to prompts/tools/model config only (path filters), cache unchanged tasks, cap tokens.
6. **Keep transcripts** as CI artifacts so failures are debuggable.

Tools: promptfoo (declarative configs, CI integration, MIT)[^promptfoo], Inspect AI (UK AI Security Institute's eval framework, MIT)[^inspect], DeepEval (Apache-2.0), plus framework-native ones (`adk eval` in [[Google ADK]], [[Microsoft Foundry]] evaluations).

## Gotchas
- Treat **model upgrades like dependency upgrades**: run the full suite before switching.
- Flaky evals are worse than none; fix or quarantine tasks with high variance.
- Grade **outcomes**, not wording: agents find valid paths you didn't anticipate.
- Watch for eval-set leakage into prompts (overfitting the suite).

## Related
- [[Agent Observability and Evals]]
- [[Property-Based Testing]]: same spirit, many random trials against a property
- [[Multi-Agent Systems]]: prove a multi-agent design beats one agent before adopting it
- [[GitHub Actions]] · [[CI-CD]]

## References
[^evals]: Anthropic, [Demystifying evals for AI agents](https://www.anthropic.com/research/demystifying-evals-for-ai-agents).
[^promptfoo]: GitHub, [promptfoo/promptfoo](https://github.com/promptfoo/promptfoo) and [CI/CD integration docs](https://www.promptfoo.dev/docs/integrations/ci-cd/).
[^inspect]: GitHub, [UKGovernmentBEIS/inspect_ai](https://github.com/UKGovernmentBEIS/inspect_ai).
- GitHub, [confident-ai/deepeval](https://github.com/confident-ai/deepeval)
