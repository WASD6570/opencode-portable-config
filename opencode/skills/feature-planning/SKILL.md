---
name: feature-planning
description: Use ONLY when the user explicitly requests a durable implementation plan for one bounded feature
compatibility: opencode
---

## What I do

- Gather requirements and confirm scope and constraints for one bounded child feature.
- Ask clarifying questions only when the repo and request do not provide enough context for a safe plan.
- Produce a structured plan with implementation order.
- Write active implementation-ready plan artifacts to repo-local `.plans/{feature_name}/` with overview, implementation steps, and testing plan.
- Treat `.plans/epics/{epic_name}/` as refined source context that is ready to feed this skill.
- Treat `.plans/completed/{feature_name}/` as read-only archive for already-finished features.
- Keep repo-local `.plans/STATE.md` and the smallest relevant parent planning doc synchronized with the new plan state.
- Stop after the plan is written and hand back to the user before `feature-implementing` unless the user explicitly asked to continue into implementation.

## When to use me

Use this only when the user explicitly asks for a clear, durable feature plan across agents or sessions. Do not use it for an ordinary implementation request.

Do not use this for smoke-only or integration-only validation work. If the work is just proving an already-implemented flow, run direct validation or use `feature-testing` instead of writing plan artifacts.

If an initiative seed still needs refinement, report that prerequisite; run `program-refining` only when explicitly requested or required by repo instructions. A standalone bounded feature does not require an initiative or epic layer.

## How I work

Resolve planning paths from the current repository root using repo conventions. Before writing, verify plan, state and parent handoff targets are local-only, untracked and Git-ignored. Report any gap rather than changing ignore rules without authorization.

1. Read `.plans/STATE.md` when it exists to understand active planning state; current user intent remains authoritative.
2. Confirm feature name and target area of the codebase.
3. Load the relevant parent context first when the feature comes from a larger initiative:
   - relevant initiative docs under `initiatives/{initiative_name}/`
   - relevant program docs under `docs/specs/{program_name}/` when defaults, metrics, or sequencing materially affect the feature
   - relevant refined epic docs under `.plans/epics/{epic_name}/`
   - direct prerequisite history under `.plans/completed/{feature_name}/` only when prior finished slices materially constrain the new plan
4. Infer as much as possible from the repo first, then ask only blocking questions.
5. Check project-specific constraints as needed:
   - ownership and placement in the repo
   - runtime or offline boundaries
   - contract, fixture, replay, parity, migration, or rollout impacts
6. Draft the plan and write it to `.plans/{feature_name}/` using this structure:
   - `00-overview.md`
   - `01-implementation-<module>.md`, `02-implementation-<module>.md`, ...
   - `0n-testing.md` or `04-testing.md` (required)
7. Prepare testing handoff inputs in the testing file:
   - endpoint, CLI, or job sequence to execute
   - required environment variable names and access prerequisites, never secret values
   - expected side effects, artifacts, or state transitions to verify
   - replay, determinism, and parity checks when relevant
8. Record archive intent explicitly:
   - active plans live under `.plans/{feature_name}/` only while work is still being implemented or validated
   - archive under `.plans/completed/{feature_name}/` only when the user explicitly requests planning finalization
9. Sync durable planning state:
   - create or update `.plans/STATE.md`; mark the feature `planned` only once all required files are ready
   - update the relevant initiative `03-handoff.md` and, when needed, epic handoff or refinement docs
10. Pause at the implementation boundary unless the user explicitly asked to continue into implementation.

## Context discipline

- Do not read unrelated feature plans under `.plans/`, unrelated epics under `.plans/epics/`, or unrelated completed plans under `.plans/completed/`.
- Do not use this skill to turn initiative seeds into epic context; that belongs to `program-refining`.
- Read only the relevant initiative docs under `initiatives/` and relevant program docs under `docs/specs/` for the active feature.
- Only inspect files required for the current feature being planned.
- Treat the OpenCode native task tracker as the session-only execution checklist; do not require repo task files for planning.

## Plan file expectations

### `00-overview.md`

- Start with the ordered implementation plan.
- Put requirements after the plan outline, then design details.
- Always include an ASCII flow of data, inputs, outputs, and system or domain flow.
- Call out important runtime or ownership boundaries whenever the feature could blur them.

### Implementation files (`0n-implementation-*.md`)

- Each file represents a functional or testable module or project part.
- Begin with module-specific requirements and scope.
- Name the target repo areas explicitly.
- Include key decisions, data structures, and algorithm notes.
- Add code snippets only when needed for precision.
- Include unit test expectations for that module.
- Include contract, fixture, replay, parity, or migration impacts when relevant.
- Close each file with a concise summary for the next agent.

### Testing file (`0n-testing.md` or `04-testing.md`)

- Define a minimal, high-signal validation matrix for the feature's key journeys.
- Include auth or authz checks, critical negative cases, and idempotency checks when relevant.
- Specify concrete endpoint, CLI, replay, or job sequence and required inputs.
- Specify verification checklist for side effects, artifacts, persisted state, and logs as needed.
- Add replay determinism and parity checks when the feature depends on shared algorithms or fixtures.
- Include a testing-report artifact path only when the user requested durable test reporting.

Never create a feature plan whose only purpose is smoke coverage, integration proof, or test orchestration.
