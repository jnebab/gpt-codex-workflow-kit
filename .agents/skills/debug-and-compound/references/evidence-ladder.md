# Evidence ladder

Prefer evidence in this order:

1. Deterministic local reproduction.
2. Focused failing automated test.
3. Runtime trace or log correlated to the failing request.
4. Source and configuration path that explains the observed state.
5. Change history that identifies introduction conditions.
6. Minimal controlled experiment that separates competing hypotheses.
7. User report or summary when originals are unavailable.

Compressed output, inferred graph edges, and old solution notes help navigate but do not prove the current cause. Retrieve the original or inspect canonical source before changing code.
