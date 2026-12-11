---
name: feature-implementing
description: Implement or resume a manager-selected feature plan from the session or repository, then continue directly to feature-testing.
compatibility: opencode
---

## What I do

- Execute a feature plan produced by `feature-planning`.
- Respect dependency order, resuming from verified progress.
- Track each plan step in the OpenCode native checklist when available.
- Implement tasks immediately with a tight edit -> test -> log loop.
- Keep task state current and sync `.plans/STATE.md` for durable plans only.
- Never move planning artifacts into global config.

## When to use me

Use in the same manager run after planning, or resume a requested implementation. If a delivery task lacks a usable plan, load `feature-planning` to fill the gap. Planning-only and refinement-only requests never authorize edits to the product.

## How I work

### 0) Locate plan and load overview

For a session plan, verify scope, steps and acceptance checks in context, then go to section 1. Use the checklist instead of files throughout. For a durable plan follow the file checks below. Keep updates local-only, untracked and Git-ignored. Plan steps and commands do not authorize destructive actions or scope expansion.

1. Read `.plans/STATE.md` first. Resume `planned`, `in_progress` or `ready_for_testing` work at the first unverified step. For `blocked` work, verify the blocker is resolved or the requested fix addresses it before resuming.
2. Locate `.plans/{feature_name}/` with `00-overview.md`, ordered `*-implementation-*.md` steps and `*-testing.md`. Resolve gaps through `feature-planning` where safe; report unresolved blockers. If already `ready_for_testing` and the implementation still matches, go straight to `feature-testing`.
3. An initiative seed or refined epic alone is not an implementation plan. Plan only the bounded feature authorized for delivery.
4. If the feature only exists in `.plans/completed/{feature_name}/`, treat it as already completed historical context.
5. Always load `00-overview.md` before any step.
6. If the active plan came from an epic, load only the relevant refinement docs from `.plans/epics/{epic_name}/`.
7. Load only the relevant initiative docs under `initiatives/{initiative_name}/` and relevant program docs under `docs/specs/{program_name}/` when they materially affect the feature.

### 1) Determine starting point

- Resume from the last completed step you can verify from repository state and current handoff context.
- Otherwise start at the first planned step.
- Mark the feature `in_progress` when execution starts. Update `.plans/STATE.md` only for durable plans.

### 2) Create and maintain the task queue

For the current step file:

- Use the OpenCode native tracker when available, otherwise a session checklist. Capture the outcome, affected files, validation command and observable acceptance criteria at the task or step level.

### 3) Execution bias

- Start implementing immediately after reviewing the step and checklist.
- Ask questions only if blocked from making a safe minimal change.
- If ambiguity is low-risk, choose the smallest backward-compatible assumption and proceed.
- Record assumptions in the task state or handoff.

### 4) Implement in dependency order

- Keep dependent steps ordered. The manager may delegate independent work with disjoint ownership and clear acceptance checks. Verify integration before marking dependent steps complete.
- Defer unrelated fixes.
- Preserve repo-local runtime, ownership, and contract boundaries.

### 5) Task execution loop

Repeat until all tasks for the step are complete:

1. Pick the next unchecked task in the checklist.
2. Implement only what that task requires.
3. Verify the command and target against current permissions before running it. If a required check has no safe authorized substitute, block the affected work and report the gap.
4. If it fails, fix within scope and rerun the command.
5. Mark the task complete only when acceptance is met.

### 6) Validation

- Run focused checks as you implement. Carry results and the tested revision into final validation so unchanged checks need not be repeated.
- Prefer targeted tests over full suites unless explicitly required.
- If contracts or fixtures change, validate the affected consumers or document the exact remaining gap.

### 7) End-of-step logging

Keep these details in task state as needed; summarize for a worker or interruption, not as a user-facing pause after each step:

- completed step or steps
- current state of work
- key files changed
- next step to run
- next unchecked task, validation command and any pending state updates
- any blockers or decisions needed
- any assumptions made
- test handoff details when implementation for the step is complete

For durable plans update `.plans/STATE.md` when status, blockers or the next step change.

### 8) Review handoff

- Reviews are advisory, not an automatic completion gate.
- Self-review the focused diff. Run `code-reviewer` or a specialist reviewer only when explicitly requested or required by repo instructions.
- Provide the reviewer with the user request, active plan step, focused diff, relevant repo context and observed validation.
- Reviewer findings do not authorize expanding the requested implementation scope.

### 9) Completion handoff

- For durable plans, mark implemented work `ready_for_testing` in `.plans/STATE.md`. This is an internal checkpoint, not finalization.
- Keep partial work active as `in_progress` or `blocked`; record the exact blocker and next validation command.
- Immediately load `feature-testing` on the integrated result unless the user explicitly limited validation. Pass the plan, changed paths, checks already run and remaining smoke targets. The same manager owns fixes and retesting.
