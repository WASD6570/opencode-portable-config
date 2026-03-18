---
name: feature-implementing
description: Execute a feature plan produced by feature-planning (execution-first with feature-driving task loop)
compatibility: opencode
---

## What I do

- Execute a feature plan produced by `feature-planning`.
- Work strictly in plan order, resuming from last recorded progress.
- Convert each plan step into an explicit OpenCode native task checklist.
- Implement tasks immediately with a tight edit -> test -> log loop.
- Persist context between agents through accurate task state, synchronized repo-local `plans/STATE.md`, and clear handoff summaries.
- Never move planning artifacts into global config.

## When to use me

Use this after `feature-planning` has produced an active plan in `plans/{feature_name}/`.

Use this only when the user has explicitly asked to continue into implementation. Do not auto-chain into this skill just because refinement or planning finished.

## How I work

### 0) Locate plan and load overview

1. Read `plans/STATE.md` first and confirm the active plan is actually ready to implement, in progress, or the next planned item.
2. Locate the active plan for the feature name in `plans/{feature_name}/`.
3. If the feature only exists in `plans/epics/{feature_name}/`, stop and refine it with `program-refining`, then `feature-planning`, before implementing.
4. If the feature only exists in `plans/completed/{feature_name}/`, treat it as already completed historical context.
5. Always load `00-overview.md` before any step.
6. If the active plan came from an epic, load only the relevant refinement docs from `plans/epics/{epic_name}/`.
7. Load only the relevant initiative docs under `initiatives/{initiative_name}/` and relevant program docs under `docs/specs/{program_name}/` when they materially affect the feature.

### 1) Determine starting point

- Resume from the last completed step you can verify from repository state and current handoff context.
- Otherwise start at the first step file.
- Mark the feature `in_progress` in `plans/STATE.md` as soon as execution actually starts.

### 2) Create and maintain the task queue

For the current step file:

- Create or update the OpenCode native task checklist as concrete, executable tasks derived from the step.
- The task tracker is the execution source of truth for the step.

Each task must include:

- Outcome: what changes for the system or user
- Files: paths or globs to modify
- Command: exact validation command
- Accepts: observable done criteria

### 3) Execution bias

- Start implementing immediately after reading the step file and task checklist.
- Planning cap: max 5 bullets or 10 lines of reasoning before editing files.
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

1. Pick the next unchecked task in the OpenCode native task tracker.
2. Implement only what that task requires.
3. Run the task's command.
4. If it fails, fix within scope and rerun the command.
5. Mark the task complete only when acceptance is met.

### 6) Validation

- Validate according to the testing plan when you reach it.
- Prefer targeted tests over full suites unless explicitly required.
- If contracts or fixtures change, validate the affected consumers or document the exact remaining gap.

### 7) End-of-step logging

At the end of each step, capture in the handoff summary:

- completed step or steps
- current state of work
- key files changed
- next step to run
- next unchecked task in the OpenCode native task tracker
- any blockers or decisions needed
- any assumptions made
- test handoff details when implementation for the step is complete

Also update `plans/STATE.md` whenever step completion changes feature status, blockers, next step, or parallelization state.

### 8) Mandatory review handoff

- After any code-changing implementation pass, launch the required fresh-context reviewer pass before considering the feature ready for testing or closure.
- Always run `code-reviewer`; add any required specialist reviewer based on the touched surface.
- Include the core intent set in the reviewer artifact bundle: user request, active plan step, changed files or diff summary, and relevant repo context.
- If findings are clear from the request, plan, diff, and repo context, fix them before handoff instead of deferring them.

### 9) Completion handoff

- This skill does not own final archive or finalization. Leave completed implementation in `plans/{feature_name}/` and mark it `ready_for_testing` in `plans/STATE.md`.
- Keep partially implemented or blocked work in `plans/{feature_name}/` until `feature-testing` archives the feature or records a blocker.
- Treat a clean `ready_for_testing` handoff as the completion boundary for this skill.
