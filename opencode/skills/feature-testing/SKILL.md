---
name: feature-testing
description: Use ONLY when the user explicitly requests dedicated smoke, replay, parity, side-effect, or end-to-end feature testing
compatibility: opencode
---

## What I do

- Execute real-flow smoke tests for a feature that has already been implemented.
- Test endpoint, job, replay, or UI behavior end-to-end for the critical path.
- Verify side effects in the relevant system of record.
- Record reproducible results and clear pass or fail outcomes.
- Keep repo-local `.plans/STATE.md` synchronized only when testing an explicitly managed plan.
- Keep requested testing reports and archived plans in the current repository, never in global config.

## When to use me

Use this only when the user explicitly requests dedicated real-flow validation after implementation. Ordinary implementation should use the smallest targeted validation without loading this skill.

## Preconditions

1. Feature implementation is already present in the branch.
2. The relevant target is reachable or runnable.
3. Test inputs are available.
4. If helper assets exist under `.plans/{feature_name}/test-helpers/` or `.plans/completed/{feature_name}/test-helpers/`, validate them against the specific flow before running tests.

If required credentials are missing, stop and report exactly what is needed.

## How I work

### 0) Discover and validate run-specific test inputs

Before execution:

1. Infer required inputs from the feature flow itself by checking handlers, services, routes, jobs, fixtures, contracts, and docs.
2. If helper assets exist, parse and validate them against that inferred checklist.
3. For env-like files, confirm required keys are present and non-empty; do not assume fixed key names across features.
4. If required tooling is missing, search for existing scripts first; do not create new tooling unless the user explicitly authorizes it.
5. If any required input cannot be inferred or generated safely, stop and ask for an explicit missing-items checklist.
6. Record which helper assets and tooling were used in the response or in a testing report when one was requested.

### 1) Load feature context first

1. Read `.plans/STATE.md` only when testing an explicitly managed plan.
2. For a managed plan, read `.plans/{feature_name}/00-overview.md`; if archived, read `.plans/completed/{feature_name}/00-overview.md` instead.
3. Without a managed plan, infer the test boundary from the user request and the smallest relevant code context.
4. Extract the concrete user journeys and endpoint sequence to test.
5. Use the current handoff context as the primary source for smoke setup when it is available.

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

When the user explicitly requests a durable report, write it to the same feature-plan folder that supplied the test context:

- active feature: `.plans/{feature_name}/testing-report.md`
- archived feature: `.plans/completed/{feature_name}/testing-report.md`

Include:

- tested flows
- command or request results
- side-effect verification results
- failures or blockers
- recommended fixes or next checks
- `.plans/STATE.md` status updates made as part of the testing pass

### 6) Sync durable state

When the user explicitly requested managed-plan finalization, update `.plans/STATE.md` in the same pass.

At minimum:

- mark the feature `tested` when the matrix passes and archive is still pending
- mark the feature `blocked` when validation failed or prerequisites are missing
- mark the feature `archived` after the plan moves to `.plans/completed/{feature_name}/`
- update the next recommended action and any blocker text another agent would need immediately

Only when the user explicitly requests managed-plan finalization after a successful pass:

- move the plan directory to `.plans/completed/{feature_name}/`
- keep `testing-report.md` with the archived plan directory
- update `.plans/STATE.md` and the smallest relevant parent planning doc in the same pass

When the testing pass fails or exposes a durable blocker in a managed plan, leave the plan active under `.plans/{feature_name}/` and record the blocker clearly.

## Safety rules

- Prefer read verification first.
- If setup writes are needed, scope them to explicit test records, fixtures, or temp outputs and clean them up.
- Never run broad destructive operations.
- Never run schema-changing commands in this skill.
- If a verification step could affect production-like data broadly, stop and ask.
