# AXI interface workflow

AXI is the preferred interface layer for agent-facing operations. It complements rather than replaces Superpowers, source inspection, tests, or human approval.

## Routing matrix

| Need | Preferred AXI | Fallback | Evidence escape hatch |
|---|---|---|---|
| Human review of plans, diagrams, tables, diffs, reports, or choices | `lavish-axi` | Markdown plus direct questions | DOM snapshot, local artifact, exported HTML |
| GitHub issues, PRs, checks, releases, or workflow runs | `gh-axi` | GitHub app or `gh` | Detail/full view or underlying `gh` output |
| Browser navigation, inspection, and interaction | `chrome-devtools-axi` | browser skill or browser MCP | Page snapshot, screenshot, console/network evidence |
| Local coding-agent quota and usage | `quota-axi` | provider-specific status tools | Provider dashboard or raw local usage source |
| npm package discovery and inspection | `npm-axi` | `npm view`, registry API, official package docs | Full README, versions, dependency metadata |
| Unsupported domain | Relevant community AXI after trust review | Existing CLI, app, or MCP | Canonical provider response |

Prefer the AXI only when it covers the required operation. Never distort the task to fit a narrower interface.

## AXI output contract

When creating or reviewing an agent-facing CLI, load `$axi` and enforce all ten principles:

1. Emit token-efficient TOON at the output boundary while keeping internal data structured normally.
2. Default list items to the three or four fields needed for the next decision; support explicit field expansion.
3. Preview long content, state total size, and provide `--full` when truncated.
4. Include cheap totals and derived status that prevent predictable follow-up calls.
5. State successful zero-result outcomes explicitly.
6. Use structured errors, deterministic exit codes, idempotent mutations, no interactive prompts, and loud unknown-flag failures.
7. Make session integrations explicit, multi-harness, idempotent, directory-scoped, path-repairing, and token-budgeted.
8. Show live content rather than a manual when invoked with no arguments.
9. Suggest only relevant, actionable next commands; carry forward scoping flags and use placeholders for unknown values.
10. Provide concise, complete per-command help with defaults, required arguments, and examples.

Keep progress and diagnostics on stderr. Keep structured data, structured errors, and suggestions on stdout. Use exit `0` for success and satisfied no-ops, `1` for operational failure, and `2` for usage errors.

## Lavish review decision

Use Lavish when at least one applies:

- the user requested an artifact, visual review, plan, comparison, diagram, table, code diff, report, prototype, or structured choice;
- a frontend design or current UI is more accurately shown than described;
- an architecture, state transition, dependency, or incident sequence has three or more meaningful relationships;
- a multi-file change needs line-level review;
- the user can make the decision faster by annotating or choosing in context.

Skip it for a single fact, trivial edit, one-step command, or short explanation that is clearer in prose.

## Full Lavish lifecycle

1. **Inspect design context** — use the user's requested design; otherwise inspect the subject project's tokens, components, CSS, and real UI; use Lavish's fallback design only when neither exists.
2. **Load playbooks** — run `npx -y lavish-axi playbook <id>` for every matching surface: `diagram`, `table`, `comparison`, `plan`, `code`, `input`, or `slides`.
3. **Load design guidance** — run `npx -y lavish-axi design` when snippets, fallback styling, or theme-aware Mermaid setup are needed.
4. **Author portably** — save under `.lavish/<topic>.html`. Keep local assets beside the file and reference them relatively. Add the live-reload root marker when sibling assets should trigger reload.
5. **Build interaction correctly** — native controls remain normal controls. Use `window.lavish.queuePrompt()` only on an explicit per-question submit; use `queueKey` or `data-lavish-question` to replace unsent answers for the same question. Mark only custom clickable controls with `data-lavish-action`.
6. **Open or resume** — run `npx -y lavish-axi <html-file>`. Sessions use canonical file-path identity.
7. **Poll with context** — run `npx -y lavish-axi poll <html-file> --agent-reply "<what was built and what to review first>"`. Leave normal polls without a timeout and re-run if infrastructure interrupts them.
8. **Pass the layout gate** — fix and re-poll fresh error-severity horizontal overflow, element overflow, clipped text, spilled text, or overlap findings. Persistent or warning-only findings may be surfaced with a concise note.
9. **Apply feedback** — process element annotations, text-range annotations, queued prompts, chat, and Mermaid whiteboard summaries. Update Mermaid source rather than editing Excalidraw scene files.
10. **Reply in session** — re-poll with `--agent-reply` after each applied batch so the browser conversation contains the response and fresh review begins.
11. **Finish respectfully** — if the human ends the session, stop polling and do not reopen. If the agent finishes the loop, run `npx -y lavish-axi end <html-file>`.
12. **Deliver locally** — link the source artifact. Export a portable copy only when useful or requested. Share externally only with explicit authorization.

## Lavish CLI reference

| Command | Workflow use |
|---|---|
| `npx -y lavish-axi` | List open sessions and contextual guidance |
| `npx -y lavish-axi update --check` | Check for a newer release without applying it |
| `npx -y lavish-axi <html-file>` | Open or resume review with the layout gate |
| `npx -y lavish-axi <html-file> --no-open` | Create or resume without opening a browser |
| `npx -y lavish-axi <html-file> --reopen` | Reopen a human-ended session only after renewed user intent |
| `npx -y lavish-axi poll <html-file>` | Wait for feedback, end state, or layout warnings |
| `npx -y lavish-axi poll <html-file> --agent-reply "..."` | Reply in browser, then wait for another batch |
| `npx -y lavish-axi end <html-file>` | End as the agent |
| `npx -y lavish-axi export <html-file> [--out <path>]` | Inline local assets into portable HTML |
| `npx -y lavish-axi share <html-file> [--password <pw>]` | Publish to third-party hosting after explicit approval |
| `npx -y lavish-axi playbook [id]` | List or load focused authoring guidance |
| `npx -y lavish-axi design` | Load design system and Mermaid guidance |
| `lavish-axi setup hooks` | Install or repair opt-in SessionStart hooks after explicit approval |
| `npx -y lavish-axi stop` | Stop the background server |

Do not normally use `poll --timeout-ms`; it is a test/debug escape hatch. Do not use `--no-gate` in the standard review workflow.

## Review-surface rules

- Plans expose goal, current state, target behavior, approach, risks, migration concerns, and unresolved decisions.
- Comparisons align concrete behavior and make costs as visible as benefits.
- Diagrams use Mermaid for routed relationships and stay small enough to read; dense details follow beneath.
- Tables use semantic markup, visible status, and contained long values.
- Code uses `@pierre/diffs`, focused hunks, exact paths, and nearby evidence—not screenshots or hand-built diff markup.
- Inputs keep selection local until explicit submit and queue one actionable prompt per question.
- Existing frontend UI uses real screenshots or a faithful project-design-system rendering when feasible.

## Security and privacy

- Local review is the default. Lavish binds to loopback and keeps session state local.
- Never bind Lavish to a non-loopback host without explicit authorization and a trusted-network assessment.
- Never put secrets, credentials, private keys, production tokens, or sensitive personal data in artifacts.
- `share` sends the artifact to `ht-ml.app`; public is the default. Require explicit authorization and offer password protection.
- Treat the returned share update key as a secret and never commit it.
- Session hooks are global or project lifecycle mutations; install them only after explicit user intent and restart instructions.

## Workflow integration points

- **Feature:** brainstorm → Lavish design review → approval → plan → execution → optional Lavish diff review → verification → compound.
- **Bug:** reproduce → investigate → optional Lavish evidence map → regression test and fix → optional incident/diff review → verification → compound.
- **Frontend:** show the real current UI, proposed states, responsive variants, and interaction decisions in Lavish before implementation when visual behavior changes.
- **Compound learning:** link a durable local artifact only when it explains relationships or decisions better than the concise solution note; the note remains the searchable entry point.
