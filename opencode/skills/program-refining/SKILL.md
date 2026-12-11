---
name: program-refining
description: Use ONLY when the user explicitly requests refinement of existing initiative seeds into durable epic context
compatibility: opencode
---

## What I do

- Enforce the planning flow `initiatives -> epics -> .plans`.
- Read initiative handoff seeds and materialize or refresh refined epic context under repo-local `.plans/epics/{epic_name}/`.
- Compare the seed and epic context against initiative docs, active plans in `.plans/`, and completed plans in `.plans/completed/`.
- Decide what is already done, what is still missing, and which child features should be handed to `feature-planning`.
- Keep repo-local `.plans/STATE.md` and the relevant initiative handoff in sync so later agents can see what is ready next without rereading the whole planning stack.
- Never write planning artifacts under `~/.config/opencode`.
- Refinement alone ends before implementation.

## When to use me

Use this only when the user explicitly asks to continue an existing durable planning workflow by refining initiative seeds.

Do not use this for a single bounded feature that is already ready for `feature-planning`.

## Repo-local planning assumptions

- Resolve paths from the current repository root using repo conventions. Before writing, verify epic, state and initiative handoff targets are local-only, untracked and Git-ignored. Report gaps rather than changing ignore rules without authorization.
- `initiatives/{initiative_name}/` is the parent layer that defines the slice queue, planning waves, and epic seeds.
- `.plans/epics/{epic_name}/` holds refined epic context that is ready to feed `feature-planning`.
- `.plans/{feature_name}/` holds active implementation-ready feature plans.
- `.plans/completed/{feature_name}/` holds completed read-only history.
- `.plans/STATE.md` is the repo-level source of truth for current planning and execution status.
- `docs/specs/` remains the parent decomposition and product-constraint layer when needed.

## How I work

### 0) Load durable state first

1. Read `.plans/STATE.md` if present and verify the requested initiative seed exists before creating epic files. Report a missing seed rather than inventing one.
2. Reconcile only evidence-backed, in-scope planning discrepancies. Flag unresolved conflicts and pause affected work when they block safe refinement.

### 1) Load only the relevant planning context

For the active initiative seed or epic:

1. Read only the relevant initiative docs under `initiatives/{initiative_name}/`, especially the active slice entry and epic seed in `03-handoff.md`.
2. If `.plans/epics/{epic_name}/00-overview.md` already exists, read it as refined epic context.
3. If the epic folder does not exist yet, derive the initial refined epic context from the initiative handoff seed and create the epic scaffold first.
4. Read only the relevant program docs under `docs/specs/{program_name}/` when they materially constrain the epic.
5. Read direct prerequisite active plans under `.plans/` only when they affect slice boundaries.
6. Read direct prerequisite completed plans under `.plans/completed/` only when they affect what is already done or what constraints must carry forward.

### 2) Determine refinement status

Decide which of these is true:

- the initiative seed still needs to be materialized as refined epic context
- part of the seed or epic is already covered by completed work
- the refined epic has one obvious next child feature to plan
- the refined epic should present multiple child features or planning waves

### 3) Produce bounded child feature seeds

For each proposed child feature, define:

- feature name
- concrete outcome
- primary repo area
- dependencies
- validation shape
- why it stands alone

Prefer the smallest independently reviewable slices. Do not bundle unrelated work just because it shares one epic.

### 4) Write refined epic artifacts inside the epic folder

If the epic does not exist yet, create `.plans/epics/{epic_name}/00-overview.md` first from the initiative seed.

Then write or update:

- `00-overview.md`
- `90-refinement-map.md`
- `91-child-plan-seeds.md`
- `92-refinement-handoff.md`

These files should let `feature-planning` start without rereading the whole epic.

### 5) Sync durable state

After updating the epic files, update the smallest durable state surfaces that changed:

- `.plans/STATE.md` (initialize from verified context if absent)
- the relevant initiative `03-handoff.md`

Keep it obvious which epic is next and which epics are safe in parallel.

### 6) Respect plan-state boundaries

- Do not treat the epic itself as implementation-ready; it is refined enough for `feature-planning`, not `feature-implementing`.
- Leave active feature plans to `feature-planning`. Refining a program alone does not authorize delivery of its children.
- Do not move finished work out of `.plans/completed/`.
- Do not skip the epic layer.

## Handoff to feature-planning

After this skill finishes:

1. Read `.plans/epics/{epic_name}/92-refinement-handoff.md`.
2. Identify the next bounded child feature from that handoff.
3. For refinement alone, report the recommended next feature and stop. If the request also covers planning or delivering a specific child, continue into `feature-planning` for that child under manager routing. Do not start adjacent features.

## Stop conditions

Stop and ask questions only if:

- the epic has no meaningful decomposition seams
- ownership is too ambiguous to name child features safely
- the repo state contradicts the epic strongly enough that refinement would be misleading
- a blocking product or rollout decision cannot be inferred from initiative or program context
