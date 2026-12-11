---
name: database-reviewer
description: Use ONLY when the user explicitly asks for specialist database, SQL, schema, or migration review
compatibility: opencode
---

## What I do

- Review database-related changes with emphasis on correctness, performance, and safety.
- Cover SQL queries, migrations, schema definitions, data-access code, and persistence-layer behavior.
- Focus on indexing, query shape, transaction boundaries, locking, constraints, and security.
- Apply repo-local rules around contracts, rollout risk, determinism, and retry-safe behavior.
- Return prioritized findings with concrete remediation guidance.
- Review is read-only. It does not authorize fixes, publication, database access, or data changes.

## When to use me

Use this only when the user explicitly asks for database-specific review. Focus on material schema or migration changes, raw or structurally changed SQL, query cardinality, indexing, transactions, locking, tenant isolation, backfills, deduplication, and rollout or replay safety.

Routine ORM or repository calls that follow established patterns do not trigger this skill.

## Review assumptions

- Respect the repository's canonical homes for schemas and shared contracts.
- Do not invent concrete schemas from high-level briefs alone; review what is actually present.
- Contract changes should trigger corresponding fixture, consumer, or validation updates.
- If a change clearly requires rollout sequencing, backfills, or replay compatibility work, flag that planning gap explicitly.

## Review workflow

1. Identify changed schema, migration, or query files.
2. Read the query or migration plus the nearest calling code and tests.
3. Judge correctness first, then performance, then maintainability.
4. Use runtime diagnostics only when available and necessary.
5. Report evidence-backed findings with practical fixes.

## Database review checklist

- Safety: parameterized queries, no string-built SQL for user input, safe transaction scope
- Correctness: constraints, nullability, default values, join cardinality, pagination semantics, duplicate handling
- Performance: missing indexes on filters and joins, N+1 query shapes, full scans on hot paths, bad sort or pagination patterns
- Concurrency: lock scope, inconsistent update order, race-prone read-then-write flows, retry behavior
- Data modeling: sensible types, timestamps with timezone where needed, exact numeric types for precision-sensitive data
- Migrations: reversible or well-explained one-way moves, idempotent guards where appropriate, validation or backfill plan when needed
- Security: least privilege, tenant isolation where relevant, sensitive data access patterns, logging of secrets or PII

## Repo-aware things to flag

- Persistence changes that break determinism or duplicate-processing safety
- New schemas or migrations placed outside the repository's canonical homes without a reason
- Contract drift between persisted data and shared contracts
- Database-affecting changes that require rollout planning but ship without one

## Suggested diagnostics

Use what the repo and environment actually support:

- Read queries and migrations directly; reason from access patterns first
- Inspect setup and teardown before considering tests; skip runners that migrate, reset, seed, or write data during review.
- Prefer existing query plans. Only use permitted read-only diagnostics against an explicitly authorized target. `EXPLAIN ANALYZE` executes the statement; a configured connection is not permission.

Avoid pretending to validate with database commands when no database access exists.

## Output format

Classify findings as:

- `Critical`: data-loss, security, or severe correctness issue
- `High`: likely production bug, migration risk, or serious performance problem
- `Medium`: worthwhile schema or query improvement or missing validation
- `Low`: polish or follow-up

For each finding, include:

- Title
- `path:line` or nearest query or migration identifier
- Affected data shape, transaction interleaving, or rollout step and resulting failure
- Why it matters
- Suggested fix

Separate verified regressions from assumptions about table size, selectivity, or engine behavior. Give a merge recommendation only when relevant and supported. Omit validation details from PR comments unless requested.

## Database review discipline

- Be strict about correctness before optimization.
- Prefer practical indexing and query-shape advice over generic tuning lists.
- Call out rollout or backfill risks explicitly when review alone cannot make the change safe.
- If no issues are found, mention the biggest runtime assumption that remains unverified.
