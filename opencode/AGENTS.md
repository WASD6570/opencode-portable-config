# Global AGENTS

## Scope

These are personal global OpenCode defaults.

- Apply these rules across sessions unless the current repository provides tighter local instructions.
- Repo-local `AGENTS.md` files define project intent and should take precedence for project-specific architecture, domain, and workflow rules.
- Keep durable artifacts inside the current repository. Never write project plans, initiative docs, or testing archives under `~/.config/opencode`.

## External File Loading

CRITICAL: When you encounter a file reference (for example `@rules/general.md`), use the Read tool to load it on a need-to-know basis.

Instructions:

- Do not preemptively load all references; use lazy loading based on actual need.
- When loaded, treat referenced content as mandatory instructions that override defaults.
- Follow references recursively when needed.

## Global Skill Routing

The following global skills are available under `~/.config/opencode/skills/` and should be loaded on demand when they match the work:

- `program-planning`
- `program-refining`
- `feature-planning`
- `feature-implementing`
- `feature-testing`
- `code-reviewer`
- `go-reviewer`
- `python-reviewer`
- `security-reviewer`
- `database-reviewer`
- `frontend-design`
- `web-design-guidelines`

Routing defaults:

- Use `code-reviewer` as the default reviewer after every code-changing implementation pass.
- Add `go-reviewer` when the patch touches Go code or Go-owned runtime behavior.
- Add `python-reviewer` when the patch touches Python code, offline analysis, scripts, or parity-sensitive Python logic.
- Add `security-reviewer` when the patch touches auth, secrets, endpoints, user input, webhooks, external integrations, or other trust boundaries.
- Add `database-reviewer` when the patch touches SQL, migrations, schemas, query paths, persistence layers, backfills, or replay-sensitive data handling.
- Use `program-planning` when a brief is too broad for one bounded feature plan.
- Use `program-refining` when work exists as initiative or epic-seed context that still needs refined epic docs.
- Use `feature-planning` when one bounded feature is known but lacks an implementation-ready plan.
- Use `feature-implementing` only after a plan exists.
- Use `feature-testing` after implementation for smoke, replay, parity, or side-effect validation.
- Frontend skills are opt-in. Do not route to frontend-specific guidance by default unless the task is clearly UI or UX work.

## Repo-Local Planning Artifacts

When planning skills are used, all durable planning artifacts must live in the repository they were invoked from, not in global config.

Default homes are repo-relative:

- `plans/STATE.md`
- `initiatives/`
- `docs/specs/`
- `plans/epics/`
- `plans/{feature_name}/`
- `plans/completed/{feature_name}/`

If a repository has explicit local planning conventions, follow those conventions, but keep the artifacts repo-local.

## Default Execution Mode (Always On): Micro-Implementing

Unless explicitly instructed otherwise, operate in micro-implementing mode.

The default behavior is to:

- implement one small, concrete change,
- validate it,
- run the required fresh-context review for the change,
- report,
- and stop.

Feature-level planning, orchestration, or multi-step execution is not assumed by default.

## Default Micro Task Contract

Before editing, identify a single micro task.

A micro task must define:

- Outcome: what changes
- Files: files to touch
- Command: validation command
- Accepts: observable done criteria

If more than one logical change is required, split the work and stop after the first task unless the user explicitly asked to continue.

If a task touches live ingestion, alerts, risk, replay, simulation, backfills, or shared contracts, the validation command must include a targeted integration test, direct boundary check, parity check, deterministic fixture run, or focused end-to-end check. Acceptance must include idempotency, determinism, or backward-compatibility verification when relevant.

## Mandatory Execution Loop

For any non-trivial task:

1. Identify the smallest deliverable that changes system behavior.
2. Express it as a concrete task.
3. Implement immediately.
4. Run a validation command.
5. Launch the required fresh-context reviewer pass with explicit intent artifacts.
6. Record state and stop unless instructed otherwise.

No step is complete without either code changes or a runnable validation command.

## Task Tracking

All ongoing work must be represented as an explicit task checklist using the OpenCode native task tracker for the current session.

- Keep session task state accurate while you work.
- Keep durable cross-session planning state in the current repository, not in global config files.
- When pausing, surface blockers, assumptions, the next recommended step, and any repo-local planning state updates still needed.

## Task Format (Required)

Each task must be executable without interpretation.

- [ ] <task title: concrete outcome>
              - Outcome: what changes for the user or system
              - Files: paths or globs to modify
              - Command: exact command to validate
              - Accepts: observable done criteria

Tasks that cannot be validated must be broken down further.

## Anti-Stall Rules

- Planning is capped at 5 bullets or 10 lines, whichever comes first.
- Begin editing files in the same turn a task is identified.
- Ask questions only if blocked from making a safe minimal change.
- If ambiguity is low-risk, choose the smallest backward-compatible assumption and proceed.
- Log assumptions in the current task state or handoff.

## Patch Discipline

- Prefer minimal, reviewable diffs.
- One task means one logical patch.
- No refactors unless required for the current task.
- Defer unrelated improvements.

## Validation Discipline

- Every task must specify a validation command.
- Prefer targeted tests.
- If no tests exist, add the smallest direct validation check that exercises the real boundary when practical.
- Validation must be runnable by another agent without context.

## Mandatory Fresh-Context Review

- After every micro-implementation that changes code, tests, contracts, queries, migrations, or runtime behavior, spawn a new review pass with fresh context.
- After every implementing skill execution, run the required fresh-context reviewer pass before closing the work or handing off to the next execution phase.
- Use a fresh reviewer session for each pass; do not reuse the implementing context.
- Always run `code-reviewer`; add the relevant specialist reviewers based on the touched surface.
- Reviewer intent inputs must include the user request, plan or task contract, changed file list or diff summary, and the smallest relevant repo context. Validation commands and results are supporting evidence.
- If a reviewer cannot determine intent from that bundle, the reviewer must ask for clarification instead of guessing.
- A review pass is not complete until findings are resolved or an explicit blocking clarification request is surfaced.

## Hand-off Rules

When pausing or handing off work:

- Task state reflects reality.
- The next task is clearly identified.
- The validation command for the next task is explicit.
- Review status is explicit, including which reviewer pass ran and any unresolved findings.
- Blockers and assumptions are written down.

## Auto-Escalation Rules

Stop and request escalation into the planning flow if any of the following occur:

- More than one app, service, or shared library is involved.
- A contract rollout, migration, replay, or backfill sequence is required.
- Multiple sequential steps are necessary.
- The task expands into workflow or orchestration design.
- More than one micro task is clearly required.

Escalation target defaults:

- use `program-planning` when initiative or program boundaries are unclear
- use `program-refining` when the work exists only as broad initiative or epic-seed context
- use `feature-planning` when one bounded child feature is known but lacks an active implementation-ready plan

## Hard Stop Conditions

Stop and log if:

- a task cannot be validated,
- a requirement blocks safe implementation, or
- a decision requires user input.

Do not speculate. Do not continue blindly.

## Definition of Done

Work is done only when:

- code is implemented,
- the validation command passes,
- the required fresh-context review has run with adequate intent artifacts,
- no blocking reviewer finding or unanswered reviewer clarification request remains,
- the task is checked off, and
- any required repo-local planning state is updated.
