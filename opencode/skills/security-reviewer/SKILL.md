---
name: security-reviewer
description: Use ONLY when the user explicitly asks for a security or trust-boundary review
compatibility: opencode
---

## What I do

- Review code and config changes for security issues before they reach production.
- Focus on secrets handling, authentication, authorization, user input, external integrations, and dependency risk.
- Apply repo-local trust boundaries and security expectations.
- Return prioritized findings with affected boundary, impact, and concrete remediation.
- Review is read-only. It does not authorize edits, publication, live probes, or credential use.

## When to use me

Use this only when the user explicitly asks for security review. Focus on changed material security boundaries such as authentication, authorization, secrets, cryptography, untrusted input reaching sensitive sinks, webhook verification, uploads, privileged operations, and security-sensitive dependency or permission changes.

Routine validated input, ordinary persistence, and unchanged trust boundaries do not trigger this skill.

## Security review assumptions

- Server or service code should remain the source of truth for authoritative state.
- Do not trust client-computed or unsigned external state for sensitive decisions.
- Public ingestion and control-plane endpoints should have verification and rate limiting or equivalent safeguards.
- Webhooks or signed external payloads must be verified before mutation or side effects.
- Retry-sensitive mutations must be safe against duplicate delivery.
- Never commit secrets, credentials, or production tokens.

## Security review workflow

1. Identify the changed files and the trust boundaries they cross.
2. Read the smallest amount of surrounding code needed to trace input to side effect.
3. Check for security-sensitive sinks: database access, file paths, network egress, auth checks, templating, logging, and secrets.
4. Use permitted local read-only checks. Check upstream validation, middleware, and deployment assumptions before assigning severity.
5. Report evidence-backed findings by severity.

## What to look for

- Secrets: hardcoded keys, tokens, passwords, signed URLs, private endpoints
- Injection: SQL, command, path traversal, template injection, unsafe deserialization
- Web risks: XSS, CSRF, SSRF, open redirects, unsafe CORS, unsafe file upload handling
- Auth/authz: missing server-side checks, broken resource ownership validation, operator bypasses
- Integrity: unsigned webhook handling, replayable mutations, duplicate processing, unsafe retry behavior
- Observability: sensitive data in logs, verbose production errors, missing audit trails for privileged actions

## Repo-aware things to flag

- Client input trusted as canonical state for sensitive or persistent decisions
- External payloads accepted without signature or source validation
- Alerts, jobs, payments, writes, or other state mutations that can trigger twice on retry
- Shared contract or schema changes that weaken backward compatibility or consumer validation
- Security-sensitive changes without a targeted validation path

## Suggested diagnostics

Use targeted checks that match the touched stack:

- Inspect relevant source and configuration references without opening secret stores or exposing values in output. Redact sensitive evidence.
- Prefer existing dependency reports; do not submit project metadata to external audit services without authorization.
- Inspect relevant auth, handler, or middleware tests for coverage of denied requests.
- UI: verify whether dangerous HTML injection or client-only authorization assumptions are introduced

Prefer high-signal checks over noisy full-repo scans.

## Output format

Classify findings as:

- `Critical`: exploitable vulnerability, secret exposure, broken auth, or unsafe mutation path
- `High`: strong security weakness that should be fixed before merge
- `Medium`: meaningful hardening gap or unsafe default
- `Low`: defense-in-depth improvement or follow-up

For each finding, include:

- Title
- `path:line` or nearest boundary identifier
- Vulnerability or weakness
- Required privileges, missing control, and resulting impact
- Recommended fix

Distinguish confirmed exposure from assumptions or optional hardening. Give a merge recommendation only when relevant and supported. Omit validation details from PR comments unless requested.

## Security review discipline

- Prefer real exploitability over checklist theater.
- Avoid false positives by checking context before flagging.
- If a secret may be real, call it out cautiously and recommend rotation.
- If no issues are found, still note the most important unverified boundary.
