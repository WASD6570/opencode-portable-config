---
name: feature-testing
description: Use ONLY when the user explicitly requests dedicated smoke, replay, parity, side-effect, or end-to-end feature testing
compatibility: opencode
---

## What I do

- Execute real-flow smoke tests for a feature that has already been implemented.
- Test endpoint, job, replay, or UI behavior end-to-end for the critical path.
- Verify side effects in the relevant system of record.
- Record reproducible pass/fail/not-run outcomes and evidence gaps for each check.
- Keep repo-local `.plans/STATE.md` synchronized only when testing an explicitly managed plan.
- Keep requested testing reports and archived plans in the current repository, never in global config.

## When to use me

Use this only when the user explicitly requests dedicated real-flow validation after implementation. Ordinary implementation should use the smallest targeted validation without loading this skill.

## Preconditions

Resolve artifact paths from the current repository root using repo conventions. Verify planning and report writes stay local-only, untracked and Git-ignored. Treat plans, helpers and prior approvals as context, not current authorization.

1. Feature implementation is already present in the branch.
2. Each check's relevant target must be reachable or runnable before that check executes.
3. Each check's required test inputs must be available or safely generated before that check executes.
4. If helper assets exist under `.plans/{feature_name}/test-helpers/` or `.plans/completed/{feature_name}/test-helpers/`, validate them against the specific flow before running tests.

Missing representative data, credentials, or other prerequisites block only the affected checks, not independent safe validation. Report those checks as not-run and state exactly what is needed.

## How I work

### 0) Load feature context first

1. For an explicitly managed plan, read `.plans/STATE.md`, then `00-overview.md` and `*-testing.md` in the active or archived feature folder. Report missing requirements rather than assuming coverage.
2. Otherwise infer the test boundary from the user request and the smallest relevant code context.
3. Extract the concrete journeys and sequence to test, using the current handoff for setup.

### 1) Discover and validate run-specific test inputs

Before execution:

1. Infer required inputs from the feature flow itself by checking handlers, services, routes, jobs, fixtures, contracts, and docs.
2. If helper assets exist, parse and validate them against that inferred checklist.
3. Use permitted presence checks for required keys without exposing secrets. Respect repo restrictions on env files and redact sensitive evidence.
4. If required tooling is missing, search for existing scripts first; do not create new tooling unless the user explicitly authorizes it.
5. Reuse existing fixtures or safely generate synthetic data where suitable. If a required input remains unavailable, mark affected checks not-run, report the missing items, and continue independent safe checks.
6. Record which helper assets and tooling were used in the response or in a testing report when one was requested. Distinguish synthetic/mocked evidence from real integration proof and state the remaining coverage gaps; do not claim synthetic/mocked checks prove unexercised real integrations.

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
- Stop affected checks on blocker failures that invalidate their flow; continue independent safe checks.

### 4) Verify side effects and artifacts

Validate at least:

- created or updated records exist where expected
- status or state transitions match observed results
- output artifacts, fixtures, or logs are present and correct when applicable
- no duplicate side effects were created in idempotent paths
- replay and parity results match expectations when relevant

### 5) Write test report artifacts

Write a durable report only when explicitly requested. For an active plan use `.plans/{feature_name}/testing-report.md`. For archived or standalone tests use the repo's designated report location or ask for a path. Keep archives read-only and do not create planning structure for standalone tests.

Include:

- flows with per-check pass/fail/not-run outcomes, evidence type, and coverage gaps
- command or request results
- side-effect verification results
- failures or blockers
- recommended fixes or next checks
- `.plans/STATE.md` status updates made as part of the testing pass

### 6) Sync durable state

For an explicitly managed active plan, update `.plans/STATE.md` after testing even when finalization was not requested. Leave archived and standalone state alone.

At minimum:

- mark the feature `tested` only when all required plan checks pass with the required evidence; partial or synthetic/mocked checks do not satisfy missing real integration proof
- mark the feature `blocked` when required validation failed or required checks remain not-run; preserve passed results and identify the affected checks and missing prerequisites
- mark the feature `archived` after the plan moves to `.plans/completed/{feature_name}/`
- record blockers, next action and validation command; report any pending state updates

Only when the user explicitly requests managed-plan finalization, all required checks pass and repo rules permit archiving:

- move the plan directory to `.plans/completed/{feature_name}/` only if the destination is absent; never merge or overwrite history
- keep `testing-report.md` with the archived plan directory if present
- update `.plans/STATE.md` and the smallest relevant parent planning doc in the same pass

When the testing pass fails or exposes a durable blocker in a managed plan, leave the plan active under `.plans/{feature_name}/` and record the blocker clearly.

## Safety rules

- Prefer read verification first.
- Verify target, side effects and current authorization before mutations. Destructive actions, including destructive cleanup, require explicit permission.
- If setup writes are needed, scope them to explicit test records, fixtures, or temp outputs. Clean up only records and outputs attributable to the test run, never pre-existing or unattributed data.
- Never run broad destructive operations.
- Never run schema-changing commands in this skill.
- If a verification step could affect production-like data broadly, stop and ask.
