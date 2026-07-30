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

- Skills are opt-in workflows, not automatic completion gates.
- Load a planning, implementation, testing, review, or design skill only when the user explicitly asks for that workflow or names the skill.
- Do not load a skill merely because the changed files match its technical domain.
- An ordinary implementation request does not imply durable planning, fresh-context review, specialist review, broad testing, redesign, or documentation.
- Repository-local instructions may explicitly require a workflow; follow them when they are more specific than these defaults.
- When a skill is invoked, keep its work bounded to the user's requested outcome.

## Repo-Local Planning Artifacts

When planning skills are used, all durable planning artifacts must live in the repository they were invoked from, not in global config.

- Create durable planning artifacts only when the user explicitly requests durable planning.
- Planning artifacts are local-only working context. Never stage, commit, or push them unless the user explicitly asks.
- Keep the planning roots below ignored by Git.

Default homes are repo-relative:

- `.plans/STATE.md`
- `initiatives/`
- `docs/specs/`
- `.plans/epics/`
- `.plans/{feature_name}/`
- `.plans/completed/{feature_name}/`

If a repository has explicit local planning conventions, follow those conventions, but keep the artifacts repo-local.

### Planned Workflow Integrity

Apply these rules only when the user explicitly opted into durable planning or the repository already uses this planned structure. Do not create this structure for an ordinary implementation request.

```text
docs/specs/{program_name}/
    -> initiatives/{initiative_name}/
        -> .plans/epics/{epic_name}/
            -> .plans/{feature_name}/
                -> .plans/completed/{feature_name}/
```

- Preserve the meaning of each layer. Program context, initiative seeds, refined epics, active implementation-ready plans, and completed plans are not interchangeable.
- Keep initiative seeds, rollout decomposition, and unrefined work under `initiatives/`; never place or normalize them directly under `.plans/{name}/`.
- Keep refined epic context under `.plans/epics/{epic_name}/`. It is input to feature planning, not an implementation-ready plan.
- Reserve `.plans/{feature_name}/` for active implementation-ready feature plans and `.plans/completed/{feature_name}/` for completed history.
- Before loading `feature-implementing`, confirm `.plans/STATE.md` marks the feature planned or in progress and the active plan contains `00-overview.md`, at least one ordered `*-implementation-*.md` step, and a `*-testing.md` plan.
- If artifacts are missing, misplaced, or refinement-only, do not treat the directory as implementation-ready. Correct the planning location within the explicitly requested planning workflow, or stop and report the exact readiness gap.

## Default Execution Mode: Minimum Viable Implementation

Follow the mode requested by the user: explanation, research, review, planning, or implementation. Do not edit files for an informational, review-only, or planning-only request.

For implementation requests, complete the smallest coherent change that fully satisfies the requested outcome:

- inspect only the relevant context,
- modify the fewest necessary files,
- add or update only the tests needed to prove the changed behavior,
- run the smallest relevant validation,
- self-review the diff for correctness and unintended scope,
- report the result and stop.

The user's implementation request authorizes all tightly coupled internal steps needed to complete that outcome. Do not stop after an arbitrary first microtask and leave the requested behavior incomplete.

Do not add optional abstractions, compatibility layers, dependencies, documentation, generic helpers, refactors, cleanup, or speculative hardening. Include them only when required by the requested outcome, existing repository rules, or a demonstrated correctness or safety issue.

## Default Implementation Contract

Before editing, identify the smallest complete deliverable:

- Outcome: the observable behavior requested by the user.
- Scope: the minimum files and concepts likely required.
- Validation: the smallest command or direct check that proves the outcome.
- Acceptance: concrete done criteria.

If a task touches live ingestion, alerts, risk, replay, simulation, backfills, or shared contracts, the validation command must include a targeted integration test, direct boundary check, parity check, deterministic fixture run, or focused end-to-end check. Acceptance must include idempotency, determinism, or backward-compatibility verification when relevant.

## Mandatory Execution Loop

For any non-trivial implementation task:

1. Identify the smallest complete deliverable for the requested outcome.
2. Inspect the relevant code and repository rules.
3. Implement immediately.
4. Run a validation command.
5. Inspect the resulting diff and fix only in-scope correctness issues.
6. Report and stop.

Research, review, and planning tasks do not require code changes. Implementation is complete only after code and proportionate validation are complete.

## Task Tracking

Use the OpenCode native task tracker when work has multiple meaningful steps, the user asks for progress tracking, or a handoff is likely. Skip it for a single straightforward change.

- Keep session task state accurate while you work.
- Keep durable cross-session planning state in the current repository, not in global config files.
- When pausing, surface blockers, assumptions, the next recommended step, and any repo-local planning state updates still needed.

## Task Format

When task tracking is useful, each task must be executable without interpretation.

- [ ] <task title: concrete outcome>
              - Outcome: what changes for the user or system
              - Files: paths or globs to modify
              - Command: exact command to validate
              - Accepts: observable done criteria

Tasks that cannot be validated must be broken down further.

## Anti-Stall Rules

- Planning is capped at 5 bullets or 10 lines, whichever comes first.
- For implementation requests, begin editing in the same turn once enough context is available for a safe minimal change.
- Ask questions only if blocked from making a safe minimal change.
- If ambiguity is low-risk, choose the smallest backward-compatible assumption and proceed.
- Log assumptions in the current task state or handoff.

## Patch Discipline

- Prefer minimal, reviewable diffs.
- Keep one requested outcome to one coherent patch when practical.
- No refactors unless required for the current task.
- Defer unrelated improvements.

## Human Reviewability

- Optimize implementation and pull-request scope for human comprehension, not maximum code throughput.
- Evaluate reviewability primarily by the amount and complexity of changed production logic, the number of behavioral concepts, and cross-module coupling.
- Tests, fixtures, migrations, generated code, and repetitive changes still contribute context, but should not be weighted equally with core production logic.
- Treat roughly 15 files or 800 changed lines as a reviewability checkpoint, not a hard limit.
- Reassess reviewability while implementing, not only when committing or opening a pull request. Consider production logic, conceptual scope, coupling, repetition, and generated content.
- If a change becomes difficult to review coherently, stop before expanding further and offer the smallest useful decomposition. Do not leave a tightly coupled requested outcome partially implemented merely to satisfy the checkpoint.

## Validation Discipline

- Every implementation task must specify a validation command.
- Prefer targeted tests.
- If no tests exist, add the smallest direct validation check that exercises the real boundary when practical.
- Validation must be runnable by another agent without context.

## Review Routing

- Self-review the focused diff by default.
- Invoke `code-reviewer` or a specialist reviewer only when the user explicitly requests that review or names the skill.
- Never invoke specialist reviewers solely because a patch touches their language or technical domain.
- Reviewer findings do not authorize scope expansion. Fix in-scope blocking correctness or safety issues; report optional or out-of-scope improvements without implementing them.
- When a fresh-context review is explicitly requested, provide the user request, changed files or diff summary, relevant repository context, and validation results.

## Hand-off Rules

When pausing or handing off work:

- Task state reflects reality.
- The next task is clearly identified.
- The validation command for the next task is explicit.
- Blockers and assumptions are written down.

## User-Driven Escalation

Complexity must come from user intent, not model initiative.

- Do not automatically create plans, initiatives, epics, reports, migrations, abstractions, rollout tracks, or follow-up implementations.
- Multiple files, modules, services, or sequential steps do not by themselves authorize formal planning or broader scope.
- If the requested outcome is too broad to implement safely in one coherent patch, pause and explain the concrete boundary. Offer the smallest useful decomposition and let the user choose whether to expand.
- Escalate without asking only for the narrow work required to prevent a demonstrated correctness, security, data-loss, or destructive-operation risk.
- If a user explicitly asks for planning, broad refactoring, hardening, redesign, specialist review, full-suite testing, or documentation, follow that expanded scope.

## Hard Stop Conditions

Stop and log if:

- an implementation cannot be validated,
- a requirement blocks safe implementation, or
- a decision requires user input.

Do not speculate. Do not continue blindly.

## Definition of Done

Work is done only when:

- the requested mode and outcome are satisfied,
- implementation changes, when requested, are validated proportionately,
- no known in-scope blocking issue remains,
- task state is accurate when the tracker was used, and
- durable planning state is updated only when that workflow was explicitly requested.
