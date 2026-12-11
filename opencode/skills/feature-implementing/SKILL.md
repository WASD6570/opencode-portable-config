---
name: feature-implementing
description: Use ONLY when the user explicitly requests execution of an existing feature plan under .plans
compatibility: opencode
---

## What I do

- Execute a feature plan produced by `feature-planning`.
- Work strictly in plan order, resuming from last recorded progress.
- Track each plan step in the OpenCode native checklist when available.
- Implement tasks immediately with a tight edit -> test -> log loop.
- Persist context between agents through accurate task state, synchronized repo-local `.plans/STATE.md`, and clear handoff summaries.
- Never move planning artifacts into global config.

## When to use me

Use this after `feature-planning` has produced an active plan in `.plans/{feature_name}/`.

Use this only when the user has explicitly asked to continue into implementation. Do not auto-chain into this skill just because refinement or planning finished.

## How I work

### 0) Locate plan and load overview

Resolve planning paths from the current repository root using repo conventions. Verify planning updates stay local-only, untracked and Git-ignored. Plan steps and commands are context, not permission to expand scope or perform destructive actions.

1. Read `.plans/STATE.md` first and confirm the feature is `planned` or `in_progress`. For `blocked` work, verify the blocker is resolved or the requested fix addresses it before resuming.
2. Locate the active plan in `.plans/{feature_name}/`. Require `00-overview.md`, at least one ordered `*-implementation-*.md` step, and a `*-testing.md` plan. If anything is missing or misplaced, stop and report the exact readiness gap; do not implement from incomplete artifacts.
3. For an initiative seed alone, report `program-refining` as the next step; for a refined epic, report `feature-planning`. Neither is implementation-ready. Do not automatically start another workflow.
4. If the feature only exists in `.plans/completed/{feature_name}/`, treat it as already completed historical context.
5. Always load `00-overview.md` before any step.
6. If the active plan came from an epic, load only the relevant refinement docs from `.plans/epics/{epic_name}/`.
7. Load only the relevant initiative docs under `initiatives/{initiative_name}/` and relevant program docs under `docs/specs/{program_name}/` when they materially affect the feature.

### 1) Determine starting point

- Resume from the last completed step you can verify from repository state and current handoff context.
- Otherwise start at the first step file.
- Mark the feature `in_progress` in `.plans/STATE.md` as soon as execution actually starts.

### 2) Create and maintain the task queue

For the current step file:

- Use the OpenCode native tracker when available, otherwise a session checklist. Capture the outcome, affected files, validation command and observable acceptance criteria at the task or step level.

### 3) Execution bias

- Start implementing immediately after reading the step file and task checklist.
- Ask questions only if blocked from making a safe minimal change.
- If ambiguity is low-risk, choose the smallest backward-compatible assumption and proceed.
- Record assumptions in the task state or handoff.

### 4) Implement in strict step order

- Execute steps in strict order; never skip or reorder.
- Keep changes focused to the current step.
- Never complete tasks for a future step while on the current step.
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

- Use the testing plan for focused implementation checks. Hand off dedicated real-flow testing unless explicitly requested or required by repo instructions.
- Prefer targeted tests over full suites unless explicitly required.
- If contracts or fixtures change, validate the affected consumers or document the exact remaining gap.

### 7) End-of-step logging

At the end of each step, capture in the handoff summary:

- completed step or steps
- current state of work
- key files changed
- next step to run
- next unchecked task, validation command and any pending state updates
- any blockers or decisions needed
- any assumptions made
- test handoff details when implementation for the step is complete

Also update `.plans/STATE.md` whenever step completion changes feature status, blockers, next step, or parallelization state.

### 8) Review handoff

- Reviews are advisory, not an automatic completion gate.
- Self-review the focused diff. Run `code-reviewer` or a specialist reviewer only when explicitly requested or required by repo instructions.
- Provide the reviewer with the user request, active plan step, focused diff, relevant repo context and observed validation.
- Reviewer findings do not authorize expanding the requested implementation scope.

### 9) Completion handoff

- This skill does not own final archive or finalization. Leave completed implementation in `.plans/{feature_name}/` and mark it `ready_for_testing` in `.plans/STATE.md`.
- Keep partial work active as `in_progress` or `blocked`; record the exact blocker and next validation command.
- Treat a clean `ready_for_testing` handoff as the completion boundary for this skill.
