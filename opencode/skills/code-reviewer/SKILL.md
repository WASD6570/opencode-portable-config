---
name: code-reviewer
description: Use ONLY when the user explicitly asks for a code, diff, branch, or pull-request review
compatibility: opencode
---

## What I do

- Review the requested code changes or current diff with a reviewer mindset.
- Focus on correctness, maintainability, tests, security, and regression risk.
- Apply the current repository's operating rules, architecture constraints, and trust boundaries.
- Return prioritized findings with concrete fixes. Review alone authorizes no edits, publication, or PR actions.

## When to use me

Use for explicit general code review or when required by repository instructions. Routine self-checks, PR description work, and specialist-only reviews do not trigger general review.

## How I work

1. Establish the requested target and baseline. For branches or PRs, verify the base and head; for local work, account for staged, unstaged, and relevant untracked files. State any coverage gaps.
2. Trace affected callers, contracts, and tests. For change reviews, distinguish introduced regressions from pre-existing issues.
3. Check for relevant tests, fixtures, contracts, and validation commands near the changed area.
4. Use only permitted, read-only diagnostics that materially improve confidence. Inspect scripts for writes, installs, service calls, or shared outputs before running them.
5. Report issues by severity with file references, impact, and a suggested fix.
6. State material uncertainty separately from confirmed findings.

## Review checklist

Check the following, but prioritize real risk over box-ticking:

- Correctness: edge cases, error handling, nil or null handling, state transitions, retries
- Readability: naming, structure, duplication, unnecessary abstraction, dead code
- Tests: missing coverage for new behavior, brittle assertions, absent negative-path checks
- Security: secrets, injection, auth/authz gaps, unsafe input handling, insecure defaults
- Performance: obvious hot-path regressions, repeated work, N+1 access patterns, bundle or runtime cost
- Compatibility: contract drift, fixture drift, backward compatibility, deterministic behavior when required

## Repo-aware things to flag

- Violations of repo-local runtime boundaries or ownership rules
- Trusting client-computed or unverified input as canonical state when the server or service should be authoritative
- Side effects that are not idempotent or retry-safe in ingestion, replay, jobs, or background processing paths
- Event-time vs processing-time confusion in realtime or replay-sensitive code
- Contract changes without matching consumer, fixture, or validation updates
- Validation that is missing, too broad to be useful, or does not exercise the touched boundary

## Suggested diagnostics

Use only what fits the touched stack and scope:

- The requested comparison and targeted file reads; an unstaged diff alone misses other local work
- Go: package-scoped `go test`, `go test -race`, `go vet`, or `staticcheck` when relevant
- Web: targeted `pnpm` or `npm` lint, typecheck, test, or build commands for touched files
- Python: targeted `pytest`, `ruff`, or `mypy` commands for touched code
- Data paths: focused migration, schema, or persistence validation commands when the repo supports them

Prefer targeted commands over full-repo sweeps unless the change is broad.

## Output format

Group findings under these headings when needed:

- `Critical`: must fix before merge; correctness, security, data-loss, or production-risk issues
- `High`: should fix before merge; likely bug, major maintainability issue, or missing validation
- `Medium`: worthwhile improvement; non-blocking quality or performance issue
- `Low`: minor polish or follow-up

For each finding, include:

- Title
- `path:line` or the closest available source anchor
- Trigger, observed or inferred behavior, and concrete impact
- Suggested fix

Give a merge recommendation only when relevant and supported by coverage. In the review report, distinguish checks run from unresolved gaps. Omit validation details from PR comments unless requested.

## Review discipline

- Prefer fewer high-signal findings over long generic lists.
- Do not invent issues without evidence in the diff or nearby context.
- If no problems are found, say so clearly and mention any residual unverified risk.
- Keep comments actionable and specific to the current repository.
- Treat the user request, plan, diff, and repo context as the core intent set; use tests and validation notes as supporting evidence.
- If intent is genuinely unclear after reading that core intent set and the smallest necessary adjacent context, say that explicitly so clarification can happen before fixes are attempted.
