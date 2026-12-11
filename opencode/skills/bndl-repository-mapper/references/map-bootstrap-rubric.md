# Public Map Bootstrap And Refinement Rubric

Use this rubric only after a revision-3 assessment passes the evidence gate or when resuming the narrowly defined revision-2 interrupted-bootstrap route. It translates supported cited conclusions into the public bndl repository map v1 and can refine one current valid map after explicit consent. The public CLI remains authoritative for scaffold, validation, matching, explanation, and audit; this rubric is not another schema, parser, or map-editing service.

## Eligibility And Trace Table

Build an in-memory trace table before assembling JSON. Each row contains, in order: candidate family, assessment claim IDs, exact citations, public map item, and cited representative paths. Role-class rows contain role class, assessment claim IDs, citations, declared role, fixed class, and representative paths.

Every emitted declaration, rule, override, reason, pattern, template, and exact path must be supported by at least one observed claim or one inferred claim that meets the two-file corroboration rule. Candidate prose without claim IDs, path-name-only hypotheses, unknowns, conflicting claims, inaccessible or stale evidence, and `No supported candidate` emit nothing.

Require at least one supported role rule or exact role override. The CLI accepts the minimal scaffold, but the mapper must not call an empty architecture document a successful translation. When no primary role is supported, keep map workflow state `blocked` and stop before scaffold or refinement proposal.

## Public Map V1 Boundary

Emit only these top-level keys in this order: `mapSchema`, `mapSchemaVersion`, `roles`, optional non-empty `roleClasses`, `flows`, `testRelationships`, `rules`, `overrides`. Use `bndl.repository-map` and version 1. Claim IDs, citations, capability prose, assessment state, confidence, identities, audit data, and human questions stay out of the map.

Use only lowercase public identifiers beginning with a letter and separated by `.`, `_`, or `-`. Derive them from repository-owned terms. If normalization merges distinct concepts or requires a naming decision, stop that item rather than inventing a suffix.

Translate candidate families as follows:

- Roles: declare each supported role in `roles`. Emit a `role` rule with `id`, `kind`, `priority`, `patterns`, optional `excludePatterns`, and `role`, or an exact override `role`. Require cited repository role terminology and a path convention. Never add a universal fallback role solely to cover census paths.
- Role class mappings: emit `roleClasses` only when at least one role-wide mapping is supported. Every key must reference a declared role and every value must be exactly `business`, `contract`, `technical`, `test`, `documentation`, or `boilerplate`. Keep the object partial, order keys by unsigned UTF-8 bytes, and leave unsupported or mixed roles unmapped.
- Flows: declare each supported flow in `flows`. Emit a `flow` rule with `id`, `kind`, `priority`, `patterns`, optional `excludePatterns`, `flow`, and `keyTemplate`, or exact override `flows` entries containing `flow` and `key`. Require a repeated path/capture convention tied to a supported representative flow; one narrative instance is insufficient.
- Generated conventions: emit a `generated` rule with `id`, `kind`, `priority`, `patterns`, optional `excludePatterns`, and boolean `generated`, or an exact override. Require generation configuration or marker evidence, not a directory name alone.
- Attention conventions: emit an `attention` rule with `id`, `kind`, `priority`, `patterns`, optional `excludePatterns`, public `level` (`low`, `normal`, or `high`), and concise cited `reason`, or an exact override containing `level` and `reason`. Do not manufacture risk scores or map generic complexity.
- Source/test relationships: declare the relationship in `testRelationships`. Emit paired `test` rules with `id`, `kind`, `priority`, `patterns`, optional `excludePatterns`, `relationship`, `side` (`source` or `test`), and `keyTemplate`, or exact override `tests` entries containing `relationship`, `side`, and `key`. Require supported source and test patterns and equal intended keys for at least one cited pair; otherwise emit neither side.
- Naming conventions: emit a `naming` rule with `id`, `kind`, `priority`, `patterns`, optional `excludePatterns`, and `nameTemplate`, or exact override `name`. Require a capture-backed repository naming convention, not model-authored display prose.
- Ignore candidates: emit an `ignore` rule with `id`, `kind`, `priority`, `patterns`, optional `excludePatterns`, and boolean `ignored`, or an exact override. Require direct repository policy or generated/vendor evidence. Never ignore uncertain, security, persistence, contract, or unmatched areas to reduce noise.
- Exact overrides: emit `id`, byte-exact safe `path`, and only the supported changed dimensions among `role`, `generated`, `attention`, `name`, `ignored`, `flows`, and `tests`. Use overrides only for cited exceptions that cannot honestly be expressed as a convention; never enumerate ordinary files as a substitute for rules.

Every declaration referenced by a rule or override must exist in its corresponding declaration array. Each pattern must describe the cited intended path set. Each capture referenced by `keyTemplate` or `nameTemplate` must be available from every pattern in that rule.

For every flow rule or override, prove that its key names one cited externally initiated operation or business outcome. Directory, namespace, subsystem, bounded-context, category, area, layer, and organizational-group captures may scope matching but cannot serve as capability keys by themselves. The same category repeated across aligned layers proves structure only. Representative cited paths must show that each emitted capture value distinguishes the intended operation or outcome across members. Differently named stages may share a key only through cited public patterns or exact entries that produce that intended value; otherwise keep the relationship unresolved rather than broadening to an area key.

Review class never creates a bundle or changes flow, test, symbol, or exact-override placement. Emit capability flow/test rules only for cited repeated conventions whose captures identify the intended capability instance. Use exact flow/test overrides only for cited exceptions, and never enumerate ordinary files or broaden patterns merely to replace symbol fallback or reduce `Unbundled`.

## Translation Completeness Gate

Before presenting a bootstrap candidate or refinement ledger, reconcile every supported trace row against the complete candidate and, during refinement, the preserved baseline. Require all of the following:

- every supported publicly expressible role convention has a declaration and role rule or exact override,
- every supported source/test convention has one declared relationship and both source and test rules or exact entries with equal intended keys,
- every supported flow has its declaration and every evidenced placement item,
- every supported review class has its declared-role mapping,
- and every baseline item outside the approved refinement ledger remains present without semantic normalization.

If a supported claim cannot be translated safely, revise the assessment decision to unresolved or blocked and state why before candidate presentation. A candidate missing any supported item is rejected before apply; never silently omit it from the candidate or final ledger.

## Existing-Map Entry And Proposal Gate

Ordinary refinement requires an explicit bndl map-refinement request, provider disclosure before source inspection, exact tool/census preflight, and a safe regular non-symlink `.bndl/map.json` under a safe real `.bndl` directory. Public status and a fresh public validation must both report supported map v1, `analysisReady: true`, and the same map ID. An invalid, unsupported, unsafe, or identity-ambiguous existing map stops without source inspection or writes; the mapper does not repair an already-invalid human map.

Retain the complete exact map and original assessment bytes plus census/status/validation identities in memory. The assessment may be absent or a safe regular file. A completed or revision-2 assessment is historical context only during refinement; every carried claim requires fresh citation verification in a new revision-3 draft. Do not confuse this route with interrupted initial bootstrap.

Require separate explicit authorization before creating or replacing `.bndl/assessment.md`. After one verified whole-file revision-3 write, retain those exact new assessment bytes as the apply precondition while keeping the prior bytes only as original baseline context. If assessment creation or replacement is not authorized, stop without either artifact change.

Before asking for map consent:

1. run baseline explanations for representative current items that a proposed change may overlap,
2. run baseline audit once and preserve every finding as advisory input,
3. inspect bounded fresh evidence,
4. build an ordered change ledger naming every added, replaced, or removed public item and each preserved unknown,
5. reconstruct a complete candidate from exact baseline bytes without normalizing untouched semantics,
6. present the baseline ID, complete ledger, representative paths, preserved unknowns, expected files written, and conditional-restore boundary,
7. and ask for one literal choice: `apply` or `stop`.

`stop` writes no candidate map. If assessment creation or replacement was not separately authorized, it writes no assessment either. A refinement request is not apply consent.

## Deterministic Construction

- Order declaration arrays by first supported appearance in `Candidate Map Concepts`.
- Order `roleClasses` keys by unsigned UTF-8 bytes and omit the object when it would be empty.
- Group rules by kind in this order: role, flow, generated, attention, test, naming, ignore. Preserve assessment order within each kind.
- Derive rule IDs as `<kind>-<repository-term>`. When a distinct descriptive ID cannot be derived without invention, stop that item.
- Start broad base rules at priority 0. Increase priority only for cited increasing specificity. Overlapping scalar writers use distinct priorities; a tie is allowed only for intentionally additive contributions that explanation verifies.
- Keep each `patterns` list in assessment order. Place `excludePatterns` immediately after `patterns` and keep its evidence order. Do not sort patterns when selected-capture meaning depends on order.
- Sort exact overrides by UTF-8 path bytes after their evidence-backed IDs are fixed.
- Serialize UTF-8 JSON with one trailing LF and no comments. Repeated construction from the same baseline bytes and trace table must be byte-identical, although file bytes need not equal the canonical map-ID serialization.

For refinement, preserve every baseline declaration, mapping, rule, override, priority, pattern order, and source order unless the approved ledger names that exact public item. Append new declarations after existing declarations in supported assessment order. Keep the complete `roleClasses` object in UTF-8 key order while retaining existing unsupported mappings as preserved configuration, not revalidated architecture. Append new rules after existing rules in fixed new-family order; never reorder existing same-priority rules. Sort newly added exact overrides by Git path byte order after existing overrides and never duplicate an exact path. Absence of fresh evidence never authorizes deletion.

Prefer appending a supported pattern to a compatible existing rule when the new path has the same contribution, priority semantics, captures, and exclusions. Do not create a separate same-contribution rule or exact override merely because one new file needs classification. A separate item requires cited semantics that cannot be represented by the existing rule, and its ledger must name that distinction.

For bootstrap, re-read the scaffolded regular file immediately before replacement. For refinement, immediately before mutation rerun status and validation and require the original baseline map ID; re-read the complete map and assessment and require exact baseline bytes; re-read every changed item's citations; and recheck non-following safe metadata. Require an edit primitive that rejects unless the complete expected baseline still matches and leaves either the old complete file or new complete candidate. If that guarantee is unavailable, stop rather than falling back to an unchecked write.

Assemble the full candidate in memory, compare every item to the trace table and approved ledger, perform one whole-file preconditioned replacement, and re-read the resulting bytes. Require exact candidate bytes before invoking the CLI. Do not stream sections, use shell interpolation, add a private field, or create a backup, lock, receipt, cache, or alternate map. Baseline or assessment drift, stale identities, changed citations, unsafe metadata, or an unknown edit result stops without overwrite and requires human inspection.

## Validation Checkpoints And Repairs

Before each candidate validation (excluding read-only baseline, pre-apply and restore checks), re-read the complete assessment, preserve every byte before the final handoff heading, replace only that final section, increment `Validation attempts used`, and set `Last validation result` to `pending`. The attempt is consumed even if execution or checkpointing is interrupted.

Require strict map-validation v1, tool version `0.1.0`, path `.bndl/map.json`, `analysisReady: true`, map schema version 1, and a lowercase SHA-256 map ID. Checkpoint `valid` and no issues, or `invalid` and each safe ordered issue's code, JSON-pointer path, and fixed message before deciding whether to repair.

A mechanical repair preserves the trace table, approved ledger, every untouched baseline semantic item, architectural meaning, and intended path match set. It may only correct malformed JSON or a duplicated key; remove an unsupported field absent from the public checklist; correct identifier spelling consistently without merging concepts; add an already-intended omitted declaration or correct its reference; or correct pattern/template syntax while preserving the exact cited representative matches.

An issue code never authorizes repair by itself. Stop if a fix would add or remove a concept, broaden or narrow intended paths, choose among competing roles/flows/tests, change attention or ignore meaning, invent an override, or reinterpret evidence.

> Map bootstrap stopped: validation requires architectural judgment. The candidate map is not accepted; review the recorded validation issues and assessment evidence before editing or retrying.

Allow the initial validation plus no more than two whole-file mechanical repair writes, each followed by validation. Total consumed attempts are 1, 2, or 3. Explicit resume uses only the recorded remaining budget and never resets it. A third invalid result stops with:

> Map bootstrap stopped after two mechanical repair attempts. The candidate map remains invalid; review the recorded validation issues before retrying.

Never delete or re-scaffold the map, reset it to the minimal document, or continue to explanation or audit while validation is invalid.

For a failed refinement candidate, re-read the complete current map and restore exact baseline bytes only when the current bytes equal the mapper's exact current candidate or expected repair bytes and the same preconditioned complete-replacement guarantee is available. Revalidate the restored baseline and require its original map ID. Leave the revision-3 assessment pending with the failure and restore result, then stop without another proposal.

If current bytes differ from both exact mapper-owned states, do not restore or overwrite concurrent or unknown content. Cancellation and interruption use the same rule on resume: rerun preflight and continue only when complete bytes and recorded state exactly identify a reconstructable baseline or candidate; otherwise stop for human review.

## Representative Explanation Gate

After validation succeeds, explain at least one cited included path for every added or replaced rule, every added or replaced exact override path, every new role-class pair, one cited source and one cited test path for each changed test relationship, every overlap whose winner may change, and at least one unaffected incumbent path per touched rule family. Bootstrap still explains every emitted rule and override.

Require strict map-explanation v1, tool version `0.1.0`, path `.bndl/map.json`, map schema version 1, the current validated map ID, the exact echoed path, and the intended effective, excluded, shadowed, override, and resolved contributions. Require `resolvedConventions.reviewClass` to equal the mapped fixed class or `null`. Repeating the same path must produce byte-identical JSON.

If any representative path disagrees with the trace table, stop for human judgment. Do not reproduce matcher logic, broaden patterns, add catch-all roles, invent exclusions, or add an override solely to make explanation pass.

## Advisory Audit

Run candidate audit once only after all explanation checks pass. Require strict map-audit v1, tool version `0.1.0`, path `.bndl/map.json`, `analysisReady: true`, current map version and map ID, census v1 and the preflight census ID, matching `HEAD` and root tree, consistent summary counts, and complete recognized findings.

Preserve every finding's code, subject, basis, affected path count, and evidence paths in meaning. The recognized families are `UNSUPPORTED_CENSUS_ENTRY`, `UNMATCHED_PRIMARY_ROLE`, `RULE_MATCHES_NO_PATH`, `OVERRIDE_MATCHES_NO_PATH`, `RULE_FULLY_SHADOWED`, `CONFLICTING_RULE_OVERLAP`, `RULE_MATCHES_ALL_PATHS`, and `CAPTURE_CONVENTION_UNREALIZED`.

Do not rank, suppress, waive, summarize away evidence paths, or edit the map in response. In refinement, compare the complete baseline and candidate audit reports by finding code, subject, basis, affected count, and evidence paths. Every added subject or changed count/path set must trace to the approved ledger and be disclosed; an unexplained delta stops completion. Do not treat an explained new finding as automatic rollback unless it exposes an explanation or identity failure. Validation success remains machine readiness even with findings. A command, identity, or shape failure leaves map workflow state `pending` and reports that validation may have succeeded but final audit verification did not.

## Final Assessment And Response

After audit succeeds, replace only the final assessment section. Record map workflow state `completed`, operation `bootstrap` or `refinement`, baseline and final candidate map IDs, ordered applied change ledger, preserved existing-but-unverified items, total validation attempts, the valid result, `analysis-ready`, current map schema and ID, audit census ID, all representative explanation paths, complete baseline/candidate audit results, exactly the files written, and any failed-candidate restore result. Preserve unknowns and uninspected areas. Completion is neither approval nor a finding waiver.

Use these response headings in exact order:

1. `Advisory Audit Findings`: every code and affected subject/count, with evidence paths available; use `none` only for an empty complete report.
2. `Machine Readiness`: validation result, map schema and ID, and that validation alone establishes analysis readiness.
3. `Unresolved Human Decisions`: retained unknowns, competing evidence, and broad or overlap choices; never claim approval.
4. `Evidence And Inspection Gaps`: census limits, current-content disclaimer, and uninspected areas.
5. `Files Written`: repository-relative assessment and map paths, operation and baseline/candidate identities, applied ledger, restore status, plus the absence of other repository, Git, or configuration effects.
6. `Next Actions`: review the map and findings, follow the user's stated commit policy, and do not invoke analysis from the mapper. If committing is deferred, state that both artifacts remain local without recommending a commit. Never present machine validation or bounded evidence as proof of repository-wide architectural completeness.
