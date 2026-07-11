---
name: debug-and-compound
description: Investigate and fix a bug, regression, failing test, production incident, or unexplained behavior through reproduction, evidence-driven root-cause analysis, test-first repair, verification, and reusable learning capture. Use whenever the request says broken, bug, failure, flaky, crash, wrong result, or asks for a fix.
---

# Debug and Compound

Invoke Superpowers systematic-debugging before proposing a fix. Use its planning, TDD, review, and verification skills at their matching gates.

## Workflow

1. **Retrieve** — search `docs/solutions/index.md`, solution notes, recent changes, and the structural map before broad source reading.
2. **Reproduce** — record the exact command, input, environment, expected behavior, actual behavior, and stable failure signature. Prefer `chrome-devtools-axi` for browser failures when available. If unavailable, state which evidence is missing.
3. **Bound** — identify the first bad boundary by tracing data and control flow backward. Change one variable at a time.
4. **Hypothesize** — list plausible causes ranked by evidence. For each, name a discriminating observation. Do not patch yet.
5. **Prove root cause** — gather source, runtime, test, history, or configuration evidence that explains both the failure and its conditions. Use `$lavish` for multi-component timelines, state flows, architecture paths, or evidence tables when a visual review would expose uncertainty faster.
6. **Plan repair** — use Superpowers writing-plans for non-trivial fixes. Prefer the smallest repair that removes the cause and adds defense at the correct boundary.
7. **Test first** — add a regression test and observe the original failure. Implement minimally; observe the test pass.
8. **Verify broadly** — rerun the reproduction, focused tests, affected suite, and relevant lint/type/build/end-to-end checks.
9. **Review** — inspect for symptom patches, nearby variants, new failure modes, unnecessary code, and unsafe assumptions. Use a Lavish diff or incident artifact for complex fixes and incorporate queued review feedback before completion.
10. **Compound** — invoke `$compound-learning`; include symptoms, root cause, proof, fix, prevention, and applicability.

Read [references/evidence-ladder.md](references/evidence-ladder.md) when reproduction is flaky, remote, or environment-specific.

## Stop rules

- Do not say “likely fixed” when verification is possible.
- Do not broaden the fix to adjacent cleanup without design approval.
- Do not preserve a hypothesis after new evidence disproves it.
- If three attempts fail, return to reproduction and the earliest unverified assumption.
