# GPT Codex Workflow Kit

A reusable, evidence-first coding-agent workflow for Codex and other Agent Skills-compatible tools.

The kit combines:

- mandatory feature and debugging gates inspired by Superpowers;
- compound solution notes for durable project learning;
- AXI-first agent interfaces and the full Lavish human-review loop;
- token-aware retrieval and output practices;
- React, TypeScript, frontend, accessibility, testing, and agentic coding standards.

## Contents

- `AGENTS.md` — compact operating contract and frontend standard.
- `.agents/skills/` — project skills for feature delivery, debugging, compounding, context management, AXI, and Lavish.
- `docs/agent-workflow.md` — end-to-end workflow and adoption guidance.
- `docs/axi-interface.md` — AXI routing and complete Lavish lifecycle.
- `docs/solutions/` — durable learning index.
- `.lavish/` — reviewable workflow artifacts.

## Use globally

From this repository:

```sh
./scripts/install-workflow.sh --global
```

This links the shared `AGENTS.md` into `${CODEX_HOME:-~/.codex}/AGENTS.md` and each skill into `~/.agents/skills/`. Because they are links, pulling updates in this repository updates every project automatically.

The installer refuses to replace existing files or links. Resolve conflicts explicitly, then rerun it.

## Use in one project

```sh
./scripts/install-workflow.sh --project /path/to/project
```

This links `AGENTS.md` and the skill directories into that project. Existing destinations are preserved and reported.

## Global convenience command

When the command link is installed, use the workflow from any folder:

```sh
gpt-codex-workflow-kit install .
gpt-codex-workflow-kit status .
gpt-codex-workflow-kit remove .
```

Additional commands:

```sh
gpt-codex-workflow-kit global
gpt-codex-workflow-kit global-remove
gpt-codex-workflow-kit path
gpt-codex-workflow-kit help
```

The install and status folder defaults to the current directory, so `gpt-codex-workflow-kit install` is sufficient when already inside the target project.

## Remove links

```sh
./scripts/install-workflow.sh --global --remove
./scripts/install-workflow.sh --project /path/to/project --remove
```

Removal deletes only symlinks that point back to this checkout. It never deletes regular files or unrelated links.

## Optional tools

The workflow recognizes Superpowers, Compound Engineering, Graphify, RTK, Headroom, AXI tools, Ponytail, and Caveman when installed. External tools, global hooks, and Lavish sharing remain opt-in.

The official AXI and Lavish skills are bundled project-locally for portable discovery. See `THIRD_PARTY_NOTICES.md`.
