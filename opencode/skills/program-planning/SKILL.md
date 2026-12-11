---
name: program-planning
description: Use ONLY when the user explicitly requests durable program decomposition into initiatives and epic-refinement waves
compatibility: opencode
---

## What I do

- Ingest a long, dense, high-level brief that may contain multiple initiatives, features, workstreams, or rollout tracks.
- Separate the brief into a program-level view plus one or more bounded initiatives when needed.
- Decompose each initiative into feature slices, platform tracks, and cross-cutting concerns.
- Identify dependencies, contract touchpoints, migration or replay risks, rollout sequencing, and safe parallelization opportunities.
- Write durable program docs under repo-local `docs/specs/` and initiative plans under repo-local `initiatives/`, then hand off refined-epic materialization to `program-refining`.
- Keep repo-local `.plans/STATE.md` synchronized so later agents can see what is active, what should be refined next, and what is safe in parallel.
- Never write planning artifacts under `~/.config/opencode`.

## When to use me

Use this only when the user explicitly asks for durable program-level planning. A broad implementation request alone does not trigger this skill.

Use this when you need to answer either of these:

- Is this one initiative or several initiatives?
- Which initiative seeds should be refined first, and which refined epics can be planned in parallel without drifting on contracts or semantics?

Do not use this for a single bounded feature. Use `feature-planning` directly in that case.

## Repo-local planning assumptions

- Resolve paths from the current repository root using repo conventions. Before writing, verify all planning targets, including `docs/specs/` and `initiatives/` files, are local-only, untracked and Git-ignored. Report gaps rather than changing ignore rules without authorization.
- `.plans/STATE.md` is the durable source of truth for planning and execution state.
- `initiatives/` holds initiative-level decomposition and handoff docs.
- `.plans/epics/` holds refined epic context that is ready for `feature-planning`.
- `.plans/{feature_name}/` holds active implementation-ready plans.
- `.plans/completed/{feature_name}/` holds completed read-only history.
- `docs/specs/` holds program-level or product-level planning context when needed.

## How I work

### 0) Read durable state first

Read `.plans/STATE.md` first if present to identify active and archived work. If absent, initialize it during state sync from verified planning context.

### 1) Read the brief and identify planning boundaries

First, infer structure from the brief itself before asking questions.

Classify the content into:

- user-facing features
- services or platform capabilities
- shared contract changes
- data, replay, or backfill concerns
- research or offline work
- rollout and operational needs

Look for natural seams such as:

- separate user journeys
- distinct service boundaries
- contract or version changes
- independent rollout units
- different validation strategies

### 2) Decide whether the brief is one initiative or many

Before decomposing to feature slices, decide whether the brief should become:

- one initiative under `initiatives/{initiative_name}/`, or
- multiple initiatives plus a parent program doc

Create multiple initiatives when any of these are true:

- there are clearly different user loops or product phases
- one group of work must land before another can even be trusted
- there are different success metrics, consumers, or operating modes
- one initiative is primarily platform or visibility work and another is delivery or review work
- the brief would otherwise create an initiative plan that is too broad to hand off cleanly

### 3) Produce bounded slices

Break the initiative into small named slices that can each become a separate refined epic for later feature planning.

Each slice should have:

- a clear outcome
- an obvious primary repo area
- limited cross-surface coupling
- a validation path
- a reason it should be planned independently

Do not over-split into trivial fragments. Do not keep unrelated work bundled together. Do not create initiative or epic slices whose only deliverable is smoke or integration validation.

### 4) Identify cross-cutting tracks explicitly

Call out shared tracks such as:

- shared contracts or schemas
- fixtures and parity work
- replay or backfill sequencing
- shared libraries
- rollout coordination or migration constraints

Mark whether each cross-cutting item is:

- prerequisite
- parallelizable
- rollout-sensitive
- research-only

### 5) Build an execution roadmap

For each slice, state:

- depends on
- unlocks
- risk level
- recommended next skill (`program-refining`, then `feature-planning`, then later `feature-implementing` and `feature-testing`)

Prefer the smallest safe ordering.

### 6) Write repo-local program and initiative artifacts

If the brief becomes a multi-initiative program, create parent program docs under `docs/specs/{program_name}/`.

Write these files:

- `00-overview.md`
- `01-initiative-map.md`
- `02-product-success.md`
- `03-operating-defaults.md`
- `04-handoff.md`
- `05-open-questions.md` if needed

For each actual implementation initiative, create `initiatives/{initiative_name}/` and write:

- `00-overview.md`
- `01-feature-map.md`
- `02-dependencies.md`
- `03-handoff.md`

When requested and relevant, also create:

- `04-rollout-notes.md`
- `05-open-questions.md`

`03-handoff.md` should make the next refinement wave explicit and name the epic folders to create or refresh under `.plans/epics/{epic_name}/`.

### 7) Prepare epic refinement inputs

For each slice, create a compact refinement seed inside `03-handoff.md` that includes:

- epic name
- problem statement
- in scope
- out of scope
- target repo areas
- contract, fixture, parity, replay, or migration implications
- likely validation shape

### 8) Sync durable state

After writing or updating program and initiative artifacts, update `.plans/STATE.md` in the same pass.

At minimum:

- mark the initiative as `seeded`, `in_progress`, `blocked`, or `archived`
- record the next recommended initiative-seed or epic transition
- record which refined epics are safe to plan in parallel
- note blockers or open questions that materially change sequencing

### 9) Use OpenCode-native orchestration when continuing planning

- Use the OpenCode native task tracker when available for current-session execution state.
- Use `.plans/STATE.md` as the durable current-state index and update it whenever initiative or epic-seed state changes.
- Use `Read`, `Grep`, and `Glob` to gather only the necessary repo context.
- Delegate only when permitted and useful; assign one owner per file and verify handoffs before integration.

Stop after decomposition, handoff and state sync. Continue into `program-refining` only when explicitly requested or required by repo instructions.

## Decomposition rules

- Preserve repo-local runtime and ownership boundaries.
- Do not invent concrete schemas, migrations, or business logic from a high-level brief.
- Separate rollout-sensitive infrastructure from user-facing slices when that reduces risk.
- Keep names explicit and boring.
- Reserve `initiatives/` for implementation initiatives, `.plans/epics/` for refined epic context, `.plans/` for active implementation-ready feature plans, and `.plans/completed/` for archived finished features.
- Prefer one plan per independently reviewable capability.
- If a slice cannot be validated on its own, it is probably not a good slice yet.
