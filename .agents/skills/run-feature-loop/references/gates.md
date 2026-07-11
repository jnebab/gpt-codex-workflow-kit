# Feature gates

| Gate | Required evidence | Stop when |
|---|---|---|
| Context | Relevant instructions, prior solutions, affected boundary | Canonical source cannot be found |
| Design | Approved behavior, alternatives, success criteria | Product choice changes architecture or UX |
| Plan | Exact files, tests, ordered tasks, verification | Plan exceeds approved scope |
| Execute | Red-green evidence per behavior | Failure contradicts the plan's assumptions |
| Review | Spec compliance before code-quality review | Critical correctness or security issue remains |
| Verify | Focused and affected checks pass | Environment prevents meaningful validation |
| Compound | Searchable note with evidence and applicability | Learning is unverified or purely task-local |

If a gate fails, return to the earliest invalid assumption rather than patching around it.
