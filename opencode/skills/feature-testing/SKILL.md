---
name: feature-testing
description: Run smoke, replay, parity, and side-effect testing for implemented features
compatibility: opencode
---

## What I do

- Execute real-flow smoke tests for a feature that has already been implemented.
- Test endpoint, job, replay, or UI behavior end-to-end for the critical path.
- Verify side effects in the relevant system of record.
- Record reproducible results and clear pass or fail outcomes.
- Keep repo-local `plans/STATE.md` synchronized so later agents can see whether the feature is ready for testing, blocked, tested, or archived.
- Keep testing reports and archived plans in the current repository, never in global config.

## When to use me

Use this after implementation to validate that a feature works in real conditions, especially for multi-step service flows, replay-sensitive paths, cross-language algorithms, or critical UI journeys.

## Preconditions

1. Feature implementation is already present in the branch.
2. The relevant target is reachable or runnable.
3. Test inputs are available.
4. If helper assets exist under `plans/{feature_name}/test-helpers/` or `plans/completed/{feature_name}/test-helpers/`, validate them against the specific flow before running tests.

If required credentials are missing, stop and report exactly what is needed.

## How I work

### 0) Discover and validate run-specific test inputs

Before execution:

1. Infer required inputs from the feature flow itself by checking handlers, services, routes, jobs, fixtures, contracts, and docs.
2. If helper assets exist, parse and validate them against that inferred checklist.
3. For env-like files, confirm required keys are present and non-empty; do not assume fixed key names across features.
4. If required tooling is missing, search for existing scripts first; if none exist, create minimal local tooling for the test and document how it is used.
5. If any required input cannot be inferred or generated safely, stop and ask for an explicit missing-items checklist.
6. Record in the testing report which helper assets and generated tooling were used.

### 1) Load feature context first

1. Read `plans/STATE.md` first and confirm the feature is in a testable state.
2. Read `plans/{feature_name}/00-overview.md`; if the feature has already been archived, read `plans/completed/{feature_name}/00-overview.md` instead.
3. Extract the concrete user journeys and endpoint sequence to test.
4. Use the current handoff context as the primary source for smoke setup when it is available.

### 2) Build a minimal smoke matrix

Create a short test matrix with:

- happy-path flow
- authentication or authorization checks
- critical validation failures
- idempotency or retry check for key flow entry points
- replay or determinism checks when relevant
- cross-runtime parity checks when shared algorithms or fixtures are expected to match

Prefer a small, high-signal matrix over broad coverage.

### 3) Execute tests

- Run the relevant sequence in real order.
- Record command or request intent, status or exit code, and key outputs.
- Reuse existing conventions and scripts when available.
- Stop immediately on blocker failures that invalidate the rest of the flow.

### 4) Verify side effects and artifacts

Validate at least:

- created or updated records exist where expected
- status or state transitions match observed results
- output artifacts, fixtures, or logs are present and correct when applicable
- no duplicate side effects were created in idempotent paths
- replay and parity results match expectations when relevant

### 5) Write test report artifacts

Write a concise report to the same feature-plan folder that supplied the test context:

- active feature: `plans/{feature_name}/testing-report.md`
- archived feature: `plans/completed/{feature_name}/testing-report.md`

Include:

- tested flows
- command or request results
- side-effect verification results
- failures or blockers
- recommended fixes or next checks
- `plans/STATE.md` status updates made as part of the testing pass

### 6) Sync durable state

After writing or updating the testing report, update `plans/STATE.md` in the same pass.

At minimum:

- mark the feature `tested` when the matrix passes and archive is still pending
- mark the feature `blocked` when validation failed or prerequisites are missing
- mark the feature `archived` after the plan moves to `plans/completed/{feature_name}/`
- update the next recommended action and any blocker text another agent would need immediately

When the testing pass succeeds against an active feature under `plans/{feature_name}/`, this skill owns the finalization step unless the user explicitly asks to stop first:

- move the plan directory to `plans/completed/{feature_name}/`
- keep `testing-report.md` with the archived plan directory
- update `plans/STATE.md` and the smallest relevant parent planning doc in the same pass

When the testing pass fails or exposes a durable blocker, leave the plan active under `plans/{feature_name}/` and record the blocker clearly.

## Safety rules

- Prefer read verification first.
- If setup writes are needed, scope them to explicit test records, fixtures, or temp outputs and clean them up.
- Never run broad destructive operations.
- Never run schema-changing commands in this skill.
- If a verification step could affect production-like data broadly, stop and ask.
