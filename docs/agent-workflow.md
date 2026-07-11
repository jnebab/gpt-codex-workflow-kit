# Agentic engineering workflow

## Target loop

Every feature follows: retrieve → brainstorm → Lavish review when useful → approve design → plan → test-first execute through AXIs where available → simplify → review → verify → compound.

Every bug follows: retrieve → reproduce through the narrowest interface → investigate → prove root cause → Lavish evidence review when useful → plan repair → regression test → fix → review → verify → compound.

## Layer responsibilities

| Layer | Responsibility | Preferred mechanism |
|---|---|---|
| Contract | Route work and enforce hard gates | `AGENTS.md` |
| Process | Brainstorm, debug, plan, execute, review, verify | Superpowers plus project-local workflow skills |
| Recall | Reuse verified project learning | `docs/solutions/`, Compound Learning |
| Structure | Navigate relationships and boundaries | Graphify, verified against source |
| Tool I/O | Remove redundant command and log output | RTK, reversible Headroom compression |
| Agent interfaces | Complete domain operations with minimal round trips | AXI-first routing with evidence escape hatches |
| Human review | Annotate plans, diagrams, decisions, and diffs | Lavish AXI browser feedback loop |
| Implementation | Minimize code and abstractions | Ponytail principles |
| Communication | Remove ceremony without losing evidence | Caveman-style concise updates |

## Adoption sequence

1. Commit the contract, skills, empty solution index, and gitignore policy.
2. Install and verify Superpowers; acceptance test: a new-feature prompt must trigger brainstorming before edits.
3. Install RTK for Codex and compare raw versus compact output on status, tests, lint, and builds.
4. Install Graphify, generate a baseline map, and configure refresh after meaningful commits.
5. Pilot Headroom on noisy workflows with reversible retrieval enabled; measure real completion cost, not advertised savings.
6. Add Ponytail and concise-output guidance after process compliance is stable.
7. Install the official project-local AXI and Lavish skills; prefer domain AXIs where available and verify fallbacks.
8. Optionally install Lavish SessionStart hooks only after explicit approval when resuming live review sessions across agent restarts is valuable.
9. Run representative feature and bug evals; require design gates, root-cause proof, tests, Lavish review where applicable, verification, and solution notes.

## Guardrails

- Pin external tool versions after a successful pilot; upgrade deliberately.
- Keep machine-global hooks out of the repository.
- Do not combine multiple automatic compressors until each layer is measured independently.
- Preserve raw evidence for failures, security findings, migrations, and destructive operations.
- Refresh or supersede stale solution notes rather than accumulating contradictions.
- Never treat compact AXI output as complete when truncation, hidden fields, or aggregation could affect correctness.
- Keep Lavish local by default; exporting is local, while sharing requires explicit authorization because it publishes to a third party.

## AXI integration

Use the routing, authoring, lifecycle, and security rules in `docs/axi-interface.md`. The short rule is: use a domain AXI when it covers the operation; use Lavish when the human needs to inspect or decide visually; retrieve full evidence whenever compact output could change the conclusion.

## Metrics

Measure per task: completion, first-pass verification, regressions, elapsed time, total tokens, tool-output tokens, retries, and reused solution notes. Optimize for verified work per unit time and cost—not tokens in isolation.
