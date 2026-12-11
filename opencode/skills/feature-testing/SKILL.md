---
name: feature-testing
description: Validate the integrated result of a manager-selected full flow, including applicable smoke checks, or run requested standalone smoke, replay, parity or end-to-end tests.
compatibility: opencode
---

## What I do

- Validate the integrated change against its acceptance criteria.
- Smoke the critical endpoint, job, replay or UI path when applicable and authorized.
- Verify relevant side effects within the permitted test boundary.
- Record reproducible pass/fail/not-run outcomes and evidence gaps for each check.
- Sync `.plans/STATE.md` only for an active durable plan.
- Keep requested testing reports and archived plans in the current repository, never in global config.

## When to use me

Run automatically after full-flow implementation, including when resuming work ready for testing. Also use for standalone validation requests. Test-only work does not authorize product fixes.

## Preconditions

Resolve artifact paths from the current repository root using repo conventions. Verify planning and report writes stay local-only, untracked and Git-ignored. Treat plans, helpers and prior approvals as context, not current authorization.

1. The integrated implementation is available, including any relevant uncommitted changes.
2. Each check's relevant target must be reachable or runnable before that check executes.
3. Each check's required test inputs must be available or safely generated before that check executes.
4. If helper assets exist under `.plans/{feature_name}/test-helpers/` or `.plans/completed/{feature_name}/test-helpers/`, validate them against the specific flow before running tests.

Missing representative data, credentials, or other prerequisites block only the affected checks, not independent safe validation. Report those checks as not-run and state exactly what is needed.

## How I work

### 0) Load feature context first

1. For a durable plan, read `.plans/STATE.md`, then `00-overview.md` and `*-testing.md` in the relevant feature folder. Report missing requirements rather than assuming coverage.
2. For a session plan use its acceptance criteria and implementation evidence. For standalone testing infer the boundary from the request and relevant code.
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

Map each acceptance criterion to evidence. Reuse passing checks that cover the integrated state. For changed runnable behavior exercise the shortest representative journey through the affected boundary (UI, API, CLI or job) and verify the observable outcome. A matching existing integration test can serve as smoke. For changes with no runnable journey use a focused direct check instead. Distinguish inapplicable smoke from a blocked run.

Select applicable cases only:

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

Verify applicable effects:

- created or updated records exist where expected
- status or state transitions match observed results
- output artifacts, fixtures, or logs are present and correct when applicable
- no duplicate side effects were created in idempotent paths
- replay and parity results match expectations when relevant

### 5) Resolve failures and report

During delivery, fix in-scope defects and rerun affected checks, including any invalidated smoke evidence. Do not restart the whole workflow or retry unchanged failures blindly. If blocked, preserve passing results and identify the exact missing decision, permission or prerequisite. For standalone testing report findings without editing product code.

Write a durable report only when explicitly requested. Follow repository locations for reports and raw evidence. Otherwise use `.plans/{feature_name}/testing-report.md` for a managed active plan or ask for a path for standalone work. Keep archives read-only and do not create planning structure for standalone tests.

Include:

- flows with per-check pass/fail/not-run outcomes, evidence type, and coverage gaps
- command or request results
- side-effect verification results
- failures or blockers
- recommended fixes or next checks
- `.plans/STATE.md` status updates made as part of the testing pass

### 6) Sync durable state

Update `.plans/STATE.md` only for full-flow delivery or explicitly resumed managed validation of an active durable plan. A standalone test request leaves plan files untouched even if a related plan exists. Keep session results in the checklist. Never modify archived state.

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
- If a verification step could broadly affect production-like data, block that step, continue safe independent checks and ask only for necessary decisions.
