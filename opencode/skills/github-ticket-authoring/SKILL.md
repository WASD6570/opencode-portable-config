---
name: github-ticket-authoring
description: Use only for explicit requests to draft, create, rewrite, reconcile or clean up GitHub issues or tickets using repository evidence.
compatibility: opencode
---

## What I do

- Turn a product request, implementation, pull request, or stale issue into a clear GitHub ticket.
- Inspect the repository before writing so the ticket matches the actual architecture, terminology, and current behavior.
- Support work described before implementation and work documented after implementation.
- Reconcile old tickets when the implementation changed direction, including migrations from an earlier product or technical model.
- Write in the requested language using natural product and engineering language rather than literal translation.
- Create or update the GitHub issue only after the user approves the proposed ticket summary or draft.

## When to use me

Use this skill only when the user explicitly asks to draft, create, rewrite, standardize, reconcile, or clean up one or more GitHub tickets.

Typical triggers include:

- "Create a ticket for this feature."
- "Write the issue before we implement it."
- "Document what we implemented in a ticket."
- "Rewrite this stale ticket to match the current code."
- "Clean up these project tickets."

Do not use this skill for ordinary implementation, feature planning, code review, release notes, or casual discussion about a possible ticket.

## Non-negotiable approval gate

For draft-only requests return the actual draft, without a publication prompt. For requested issue or project changes, present a concise, evidence-backed summary for approval unless the immediate-create exception below applies.

GitHub mutations include:

- creating or editing an issue
- closing or reopening an issue
- adding a comment, label, assignee, milestone, issue type, or relationship
- changing a project field or project status

The approval summary must state:

- proposed title and purpose
- whether the ticket is new, rewritten, completed, or superseded
- material differences between the request, current ticket, and repository behavior
- proposed GitHub actions
- unresolved assumptions or product decisions

Do not mutate GitHub until the user explicitly approves. If the user explicitly asks to skip review and create immediately in the same request, that counts as approval, but still perform the repository and duplicate checks first.

## Operating modes

### Before implementation

Use this mode when the desired behavior does not exist yet.

1. Establish the current baseline from code, tests, docs, configuration, routes, and nearby domain language.
2. Search for existing issues and pull requests to avoid duplicate or contradictory work.
3. Separate the desired outcome from suggested implementation details.
4. Record known architectural boundaries that materially constrain the solution.
5. Write acceptance criteria as observable behavior, including important failure, authorization, idempotency, compatibility, or operational cases.
6. Identify product decisions that cannot be inferred from the repository instead of inventing them.

The ticket should describe what must become true. Prescribe internal structure only when the repository already requires it or the constraint is essential for safety or compatibility.

### After implementation

Use this mode when code or a pull request already contains the behavior.

1. Inspect the implemented flow and its tests before drafting the ticket.
2. Identify the actual user-visible behavior, internal boundaries, and important deviations from the original idea.
3. Link the relevant pull requests, commits, tests, or files when available.
4. Write acceptance criteria that the implementation demonstrably satisfies.
5. Do not claim externally configured work, production readiness, or operational completion without evidence.
6. Put real remaining gaps in separate follow-up scope rather than describing them as complete.

The ticket must document what was actually implemented, not reconstruct an idealized design after the fact.

### Reconcile or clean up existing tickets

Use this mode for stale issues, changed product direction, or a project backlog audit.

Classify each ticket as one of:

- implemented as written
- implemented differently
- partially implemented and still relevant
- superseded or obsolete
- not implemented
- requires a product decision

For each ticket, compare the original objective and acceptance criteria with repository and pull-request evidence. Recommend one action:

- close as completed
- close as not planned or superseded
- retain and rewrite
- retain unchanged
- hold for a product decision

When rewriting, preserve useful intent while removing assumptions that no longer match the system. Keep the issue open and use a project status that reflects the remaining work, not the age of the ticket.

## Repository scouting

Inspect only the context needed to make the ticket accurate, but do not rely on filenames or ticket titles alone.

Check, as relevant:

- repository instructions and architecture documentation
- routes, entry points, handlers, services, models, schema, configuration, and UI
- tests that prove current behavior and edge cases
- git history and merged pull requests
- related open and closed issues
- operational docs, runbooks, feature flags, and deployment constraints
- existing terminology in the product and codebase

For broad audits, delegate independent read-only ranges when useful and available. Require concrete issue, pull-request, and file evidence.

Evidence discipline:

- Prefer code and tests over assumptions based on issue status.
- Treat project statuses such as `In review` as workflow metadata, not proof of implementation.
- Distinguish repository evidence from Stripe Dashboard, cloud configuration, manual operations, or other external state.
- If issue-to-PR links are absent, say that the relationship is inferred rather than authoritative.
- Never invent completion evidence.

## GitHub preparation

Before proposing a mutation:

1. Confirm the target owner, repository, and project when they are not already clear.
2. Search open and closed issues for duplicates or prior decisions.
3. Inspect issue templates, labels, issue types, project fields, and naming conventions when relevant.
4. Read the full existing issue body and comments before rewriting or closing it.
5. Identify linked or mentioning pull requests and commits.
6. Preserve useful labels and metadata unless the user approved changing them.

After approval:

1. Recheck the target and approved scope. If the issue changed materially or a write outcome is uncertain, reconcile before writing or retrying.
2. Apply only approved actions. Prefer existing labels; creating a label requires specific approval.
3. Close with GitHub's `completed` reason for delivered work or `not_planned` for superseded work.
4. Add a closing comment only if approved, explaining the evidence or replacement behavior.
5. Verify the final issue state, title, labels, and project status.
6. Report exactly what changed and any action that could not be completed.

## Writing tickets in natural language

Match the language requested by the user or established by the target project.

For Spanish tickets:

- Write directly in natural Spanish; do not translate an English template sentence by sentence.
- Prefer concise verbs and concrete outcomes over formal or bureaucratic phrasing.
- Keep technical anglicisms when they are the normal team vocabulary, such as `Checkout`, `webhook`, `billing`, `self-service`, `runbook`, `replay`, `rollback`, `Price`, `invoice`, `payload`, and `owner`.
- Use a Spanish term when it is clearer in context, such as `reembolso`, `disputa`, `cobro`, `acreditación`, `equipo`, or `suscripción`.
- Avoid switching between synonyms for the same domain concept inside one ticket.
- Reuse the product wording already present in the UI and neighboring issues.

Do not force every ticket into identical prose. The structure should be consistent, but the text should fit the actual problem.

## Default ticket structure

Use only the sections that add information:

```markdown
## Objetivo
One short paragraph describing the outcome.

## Contexto actual
What exists today and why the work is needed.

## Alcance
- Concrete responsibility or behavior.
- Important boundary or dependency.

## Fuera de alcance
- Explicit exclusions only when they prevent scope confusion.

## Criterios de aceptación
- [ ] Observable result.
- [ ] Important negative, authorization, or failure case.
- [ ] Required test or operational evidence.

## Decisiones pendientes
- Product or operational questions that cannot be inferred.
```

For after-implementation tickets, `Contexto actual` may be replaced with `Implementación realizada` and include pull-request or code evidence.

## Quality checks

Before presenting the approval summary, verify that:

- the title names the outcome rather than a vague activity
- the body agrees with current code and product terminology
- acceptance criteria are observable and testable
- completed behavior and remaining work are clearly separated
- auth, failure handling, idempotency, data ownership, and operational recovery are included when relevant
- no external setup is marked complete without evidence
- the ticket does not require a specific implementation without a demonstrated reason
- the proposed labels and project status support filtering and accurately reflect the work
- the prose reads naturally in the target language

## Output format before approval

Keep the approval request concise:

```markdown
## Proposed ticket
Title: ...
Mode: before implementation | after implementation | rewrite | close
Purpose: ...
Evidence: ...
Important changes or assumptions: ...
GitHub actions after approval: ...
```

For multiple tickets, use a compact table with one row per issue and group shared actions. Provide full rewritten bodies only when the user asks to review them or when wording is the main decision.

## Boundaries

- Ticket authoring is not authorization to change application code.
- Do not create durable planning artifacts unless the user separately requests a planning workflow.
- Do not close or rewrite adjacent tickets merely because they appear related.
- Do not broaden a cleanup from one project or label to the whole repository without approval.
- Stop and ask when product policy, external configuration, ownership, or closure reason cannot be established safely.
