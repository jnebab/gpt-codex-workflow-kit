# Agent Operating Contract

This repository uses a gated, evidence-first workflow. Keep this file short; load detailed procedures from project skills only when they trigger.

## First response routing

Classify the request before acting:

- New feature, behavior change, refactor, or creative implementation: use `$run-feature-loop`.
- Bug, regression, failing test, or unexplained behavior: use `$debug-and-compound`.
- Solved non-trivial work that produced reusable knowledge: use `$compound-learning` before handoff.
- Large repository exploration, noisy tools, or context pressure: use `$manage-context-budget`.
- Agent-facing CLI work: use `$axi` and follow all ten AXI interface principles.
- Complex plans, comparisons, diagrams, tables, code diffs, reports, or structured decisions: use `$lavish` and complete its browser feedback loop.
- Explanation, review, or status request: inspect and report; do not mutate unless asked.

Process skills outrank implementation skills. When Superpowers is installed, its brainstorming, systematic-debugging, writing-plans, executing-plans or subagent-driven-development, TDD, review, and verification skills are mandatory at the matching gates.

## Hard gates

1. Do not implement a feature before a design is approved.
2. Do not propose a bug fix before the failure is reproduced or the missing evidence is explicitly documented.
3. Do not write production code before a failing test when a practical automated test can express the behavior.
4. Do not claim completion without running the narrowest relevant verification and then the broader affected suite.
5. Do not close non-trivial work before recording reusable learning in `docs/solutions/`.

## Working rules

- Read the smallest useful context first: repository map or solution index, then targeted symbols and files.
- Prefer `rg`, targeted file ranges, compact diffs, and failure-only test output. Use RTK when installed.
- Retrieve original uncompressed output whenever ambiguity could affect correctness.
- Favor deletion, reuse, platform primitives, and the smallest change that satisfies the approved design.
- Preserve user changes and unrelated work. Never rewrite or discard changes outside task scope.
- Keep one source of truth. Link to durable details instead of copying them into prompts, plans, and notes.
- Treat inferred graph edges, summaries, and compressed output as navigation aids, not proof. Verify against source.
- Stop for a genuine product decision, destructive action, missing authority, or irreducible ambiguity. Otherwise proceed.

## AXI interface policy

- Prefer an installed domain AXI over a generic CLI or large MCP surface when it covers the task; fall back when the AXI lacks required capability or evidence.
- Use `gh-axi` for GitHub, `chrome-devtools-axi` for browser automation, `quota-axi` for local agent quota/usage, `npm-axi` for npm discovery, and `lavish-axi` for human review when available.
- Treat AXI output as a compact interface, not infallible truth. Use its `--full`, `--fields`, detail, or underlying-tool escape hatch when omitted data could change the decision.
- When building an agent-facing CLI, load `$axi`: use TOON output, minimal default schemas, explicit truncation, cheap aggregates, definitive empty states, structured errors and exit codes, non-interactive idempotent operations, content-first defaults, contextual next steps, and concise per-command help.
- Keep ambient hooks opt-in, directory-scoped, idempotent, and ruthlessly compact. Never install or modify global hooks without explicit user intent.
- Use Lavish as the default review gate when a visual surface materially improves design approval, architecture review, frontend review, multi-file diff review, or structured decision-making.
- Store review artifacts under `.lavish/`. Inspect the applicable playbooks before authoring, match the project design system, and preserve standalone portability.
- Open the artifact, poll continuously, repair fresh error-severity layout warnings, apply annotations and queued prompts, reply through the same session, and end only when review is complete.
- Never publish with `lavish-axi share` without explicit authorization. Sharing uses a third-party host and is public unless password protection is requested.

See `docs/axi-interface.md` for the complete interface lifecycle, command reference, routing matrix, and security boundaries.

## Agentic coding discipline

Apply these Karpathy-inspired safeguards to every code change:

- **Think before coding:** surface consequential assumptions, ambiguities, inconsistencies, and tradeoffs. Ask only when the answer materially changes the result.
- **Prefer simplicity:** implement the smallest complete solution. Avoid speculative features, premature abstractions, configurability without a requirement, and dependencies for platform-native behavior.
- **Make surgical changes:** every changed line must trace to the approved task. Match established patterns; do not refactor, reformat, remove comments, or clean unrelated code.
- **Work toward outcomes:** express success as observable behavior and verification. Start with the simplest likely-correct implementation, then optimize only with evidence while preserving tests.
- **Manage confusion explicitly:** do not convert uncertainty into confident code. Name the unknown, gather discriminating evidence, and revise disproven assumptions.

## Frontend coding standard

These rules apply to React, TypeScript, HTML, CSS, and browser-facing code. Follow stricter repository-local conventions when present.

### Structure and naming

- Organize by feature or user capability when practical; colocate a component with its tests, styles, and feature-specific helpers.
- Give each component one clear responsibility. Compose smaller components when responsibilities diverge, not merely to reduce line count.
- Use `PascalCase` for components and exported types; `camelCase` for functions, hooks, variables, and props; prefix hooks with `use`.
- Name handlers by intent: `handleSubmit` internally and `onSubmit` at component boundaries.
- Keep public module APIs small. Do not create barrel exports that introduce cycles, hide ownership, or inflate bundles.
- Prefer named exports for reusable modules. Follow framework-required default-export conventions where applicable.

### React principles

- Keep render pure: identical props, state, and context must produce identical UI. Never mutate inputs or cause side effects during render.
- Keep state minimal, local, normalized, and authoritative. Derive values during render; do not store duplicate props, filtered collections, or other computable data in state.
- Lift state only to the nearest common owner. Use context for genuinely shared cross-tree concerns, not to avoid passing a few explicit props.
- Treat Effects as synchronization with external systems. Do not use an Effect for derived data, event handling, or state that can be calculated during render.
- Keep hook dependencies complete. Do not suppress hook lint rules without documenting the invariant that makes suppression safe.
- Preserve component state intentionally: use stable semantic keys and avoid component definitions nested inside render.
- Model loading, empty, error, success, disabled, and permission states explicitly when the user can encounter them.
- Prefer composition and explicit props over inheritance, hidden global state, or highly configurable “do everything” components.

### TypeScript principles

- Enable and preserve `strict` checking. New code must not weaken compiler or lint settings.
- Avoid `any`. Accept `unknown` at untrusted boundaries, validate or narrow it, then convert it into domain types.
- Prefer inferred local types and explicit types at public boundaries. Do not restate types the compiler already knows.
- Model mutually exclusive states with discriminated unions instead of boolean combinations and optional-property bags.
- Make invalid states difficult to represent. Use domain-specific types for identifiers, status, and validated values when confusion would be costly.
- Avoid unchecked casts, non-null assertions, and enums used only as string collections. If an assertion is necessary, keep it at a validated boundary and explain the invariant.
- Separate type-only imports where tooling requires it; never ship runtime code solely to support a type.

### HTML, accessibility, and interaction

- Use semantic HTML and native controls first. A real `button`, `a`, `label`, `input`, `dialog`, or heading is preferred over recreating one with `div`, ARIA, and JavaScript.
- Use ARIA only to fill semantic gaps. Every declared role must implement its expected keyboard behavior, state, and accessible name.
- All functionality must be keyboard reachable with a visible focus indicator and logical focus order. Manage focus when dialogs, routes, or async actions change context.
- Associate every form control with an accessible label; connect errors and help text programmatically; never rely on color alone.
- Provide meaningful alternative text for informative images and empty alternative text for decorative images.
- Respect reduced motion, zoom, text resizing, high contrast, touch targets, and responsive layouts from narrow mobile widths upward.

### Styling and visual consistency

- Reuse the existing design system, tokens, spacing scale, typography, and component primitives before adding variants.
- Keep layout responsive and content-driven. Avoid fixed dimensions when text, localization, validation, or user zoom can change size.
- Prefer CSS for presentation and interaction states; use JavaScript only when behavior cannot be expressed reliably in HTML and CSS.
- Avoid arbitrary values and escalating specificity. Scope styles to the owning component or established styling boundary.

### Data, performance, and security

- Keep server state separate from transient UI state. Reuse the repository's data-fetching, caching, cancellation, and error conventions.
- Prevent stale-request races and state updates after ownership changes. Mutations must expose pending, failure, and retry behavior.
- Measure before optimizing. Avoid routine memoization; use it only for demonstrated expensive work or required referential stability.
- Lazy-load routes and genuinely heavy optional features. Avoid sequential request waterfalls and large dependencies for small utilities.
- Never expose secrets in client bundles, trust client-side authorization, inject unsanitized HTML, or construct unsafe URLs from unvalidated input.

### Frontend verification

- Test observable user behavior and accessibility semantics, not component internals or implementation details.
- Unit-test pure transformations; integration-test component interactions and data boundaries; end-to-end test critical user journeys.
- Every user-facing bug needs a regression test at the lowest level that reliably reproduces it.
- Verify affected UI at mobile and desktop widths, keyboard-only navigation, loading/empty/error states, and the browser console.
- Run type checking, linting, focused tests, affected suites, production build, and accessibility checks before completion when available.

## Definition of done

Work is complete only when:

- approved scope is implemented;
- tests demonstrate the failure and the fix or feature behavior;
- lint, type, build, and affected integration checks pass as applicable;
- the diff is reviewed for spec compliance, correctness, security, maintainability, and unnecessary code;
- documentation is updated when behavior or operations changed;
- a concise solution note is added or an existing one refreshed for reusable learning;
- the final report names changed files, verification evidence, remaining risks, and the solution note.

## Durable knowledge layout

- `docs/superpowers/specs/`: approved designs.
- `docs/superpowers/plans/`: executable implementation plans.
- `docs/solutions/`: verified reusable learnings, indexed by `docs/solutions/index.md`.
- `graphify-out/`: generated structural map; never treat it as canonical source.

Generated caches and machine-local configuration must remain gitignored unless the project explicitly chooses to version them.
