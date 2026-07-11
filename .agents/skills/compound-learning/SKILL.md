---
name: compound-learning
description: Convert a completed, verified feature, bug fix, incident, migration, or difficult investigation into concise searchable project knowledge, or refresh an existing note whose facts drifted. Use at the end of non-trivial engineering work and before final handoff when future tasks could reuse the learning.
---

# Compound Learning

Write durable evidence, not a diary of the session.

## Capture workflow

1. Search `docs/solutions/index.md` and `docs/solutions/` for the same symptom, component, or root cause.
2. Update an existing note when the causal mechanism matches; create a note only for a distinct reusable lesson.
3. Keep the note concise and source-linked. Use the template in [references/solution-template.md](references/solution-template.md).
4. Separate verified facts from inference. Include commands and outcomes, not full logs.
5. Record applicability and non-applicability so retrieval does not cause cargo-cult fixes.
6. Run `python3 <skill-directory>/scripts/check_solutions.py` and fix every error.
7. Update `docs/solutions/index.md` with one line containing title, tags, affected area, and note link.
8. If Graphify is installed, refresh the graph after the final commit or note that refresh remains pending.

## Quality filter

Capture a learning only if at least one applies:

- the root cause was non-obvious;
- a tempting fix was wrong and the distinction will recur;
- the solution establishes an architectural or operational pattern;
- reproduction or verification required special setup;
- the change creates a durable constraint future work must respect.

Do not store secrets, personal data, ephemeral IDs, raw transcripts, speculative conclusions, or prose already canonical elsewhere.
