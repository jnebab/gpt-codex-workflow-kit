---
name: manage-context-budget
description: Gather and route repository context with high signal and low token cost while preserving correctness and retrievability. Use for large codebases, noisy commands or logs, long investigations, repeated related work, context pressure, or whenever Graphify, RTK, Headroom, or output compression is available.
---

# Manage Context Budget

Optimize retrieval before compressing reasoning.

## Retrieval ladder

1. Read `AGENTS.md` and task-local instructions.
2. Search `docs/solutions/index.md` using symptom, component, and causal terms.
3. Query Graphify for subsystem, path, and relationship candidates when `graphify-out/graph.json` exists.
4. Use `rg` to confirm identifiers and find canonical source.
5. Read focused file ranges plus nearby tests and configuration.
6. Expand outward only when current evidence leaves a named question unanswered.

## Tool policy

- **RTK:** compact shell, git, test, lint, build, and log output. Use verbose/raw mode for missing evidence.
- **Headroom:** compress large structured tool output, history, or RAG results; retain reversible originals and retrieve on uncertainty.
- **Graphify:** navigate architecture and prior connections; verify every critical inferred edge against source.
- **Caveman-style output:** remove ceremony and repetition from user updates; never compress code, commands, paths, errors, evidence, or safety warnings into ambiguity.
- **Ponytail:** minimize implementation surface, not required context. Do not trade observability, safety, or testability for fewer lines.

Read [references/context-policy.md](references/context-policy.md) for escalation and measurement rules.

## Budget rules

- Prefer indexes, maps, signatures, and focused ranges over whole files.
- Keep one live task state: goal, verified facts, open hypotheses, next action, and verification status.
- Summarize completed phases once; do not repeatedly restate them.
- Preserve exact failure signatures and decision rationale until verification completes.
- Never use token savings as evidence of correctness.
