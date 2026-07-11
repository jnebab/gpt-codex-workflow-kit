# Context escalation policy

| Signal | Action |
|---|---|
| Unknown repository shape | Query graph or list shallow tree |
| Known symbol or error | Search exact text, then read focused ranges |
| Repeated log noise | Deduplicate or use failure-only output |
| Summary conflicts with source | Discard summary and inspect original |
| Inferred graph edge affects a change | Verify both endpoints and the relationship in source |
| Two failed hypotheses | Expand one boundary outward and update task state |
| Context compaction | Restore goal, verified facts, open hypotheses, next action, verification status |

Track optimization with outcome metrics: successful task completion, regression rate, elapsed time, input/output tokens, and retrieval fallbacks. A lower token count with more retries is not a win.
