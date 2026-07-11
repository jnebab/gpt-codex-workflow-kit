---
name: run-feature-loop
description: Deliver a new feature, behavior change, refactor, or other creative code change through mandatory design, planning, test-first implementation, review, verification, and learning capture. Use whenever a task adds functionality, changes behavior, or requires a multi-step implementation plan.
---

# Run Feature Loop

Use the Superpowers process skills at each matching gate when available. Do not replace them with an abbreviated local imitation.

## Workflow

1. **Orient** — inspect project instructions, relevant solution notes, repository structure, and nearby tests. Use `$manage-context-budget` on large or noisy projects.
2. **Brainstorm** — invoke Superpowers brainstorming. Clarify intent, constraints, alternatives, success criteria, failure modes, and scope. Save the proposed design under `docs/superpowers/specs/`.
3. **Review visually when useful** — invoke `$lavish` for frontend work, architecture, comparisons, multi-part plans, diagrams, tables, or structured decisions. Open the matching playbooks, create `.lavish/<topic>.html`, open it with `lavish-axi`, poll, fix layout errors, and iterate on annotations until the user approves or ends review.
4. **Approve** — obtain explicit design approval after the Lavish loop when it applies. No scaffolding or production edits before this gate.
5. **Plan** — invoke Superpowers writing-plans. Name exact files, tests, small tasks, verification, and rollback concerns. Save under `docs/superpowers/plans/`; mirror complex plans into the active Lavish artifact for annotation.
6. **Execute** — invoke Superpowers subagent-driven-development or executing-plans as supported. Prefer installed domain AXIs for GitHub, browser, package, and quota operations. For each task: failing test, observe failure, minimal implementation, observe pass, refactor, verify, review.
7. **Simplify** — remove speculative abstractions, dependencies, duplicate paths, and code that the platform already provides. Preserve clarity and safety.
8. **Review** — check approved design first, then correctness, security, operability, maintainability, and diff size. For complex multi-file changes, use a Lavish code-review artifact with `@pierre/diffs`; resolve blocking findings.
9. **Verify** — run focused tests, affected suite, lint/type/build checks, and end-to-end or browser checks when behavior crosses boundaries.
10. **Compound** — invoke `$compound-learning`. Capture only verified, reusable knowledge and link the final local artifact when it remains useful.
11. **Handoff** — report outcome, evidence, changed files, note path, artifact path, and remaining risks. End the Lavish session as agent only after review is complete; never reopen a user-ended session uninvited.

Read [references/gates.md](references/gates.md) only when a gate, artifact, or stop condition is unclear.

## Invariants

- Approved scope controls implementation; revise the design if scope changes materially.
- Tests must prove behavior, not merely execute code.
- Small plans are still plans; right-size detail without skipping gates.
- A passing test is evidence only for what it asserts.
