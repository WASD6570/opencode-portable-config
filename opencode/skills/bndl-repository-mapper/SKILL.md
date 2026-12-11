---
name: bndl-repository-mapper
description: Use ONLY for initial bndl architecture-map onboarding or an explicit evidence-backed refinement of the current .bndl/map.json. Do not use for code review, bundle review, analysis, or autonomous map maintenance.
compatibility: opencode
---

# bndl Repository Mapper

Use only for explicit onboarding or refinement as defined below. Resolve all rubric and template paths relative to this skill.

OpenCode may send the selected repository content to the model under the user's existing provider configuration. The `bndl` CLI adds no provider or network path. State this boundary before reading source, and do not select a provider or edit OpenCode configuration.

## Phase 1: Confirm The Request

Confirm exactly one explicit intent before inspecting source:

- initial architecture assessment and map bootstrap for an unfamiliar repository,
- evidence-backed refinement of the repository's current `.bndl/map.json`.

The map models repository-wide architecture at the committed `HEAD`; a branch, pull request, changed-file set, or immediate review is never the map scope. Such context may identify a genuine architecture change to investigate, but never authorizes tuning the map for one diff. If the user asks to "rebuild from scratch" while a map exists, ask whether they mean evidence-backed refinement of the current repository-wide map or `stop`; never silently reinterpret rebuild as bounded refinement or claim a bounded assessment is comprehensive.

If the request is code review, bundle review, analysis, generic architecture consultation, autonomous or periodic map maintenance, or merely asks to "improve this review", stop without inspecting source or writing repository files. Never infer refinement intent from another task.

## Phase 2: Run Compatibility And Census Preflight

From the target repository working directory, invoke only these commands, as argument arrays without shell interpolation:

```text
bndl --version
bndl census --format json
bndl map status --format json
bndl map scaffold --format json
bndl map validate --format json
bndl map explain --format json -- <repository-relative-path>
bndl map audit --format json
```

The phase that names a command controls when it may run. Replace `<repository-relative-path>` only with an already cited safe path and preserve `--` so a leading option-like path cannot become an argument. Do not execute any other `bndl` command.

Require version stdout to be exactly `0.1.0` followed by one LF. Require census JSON to have only the exact public census v1 fields: `censusSchemaVersion`, `toolVersion`, `censusId`, `repository`, `entryCount`, and `entries`. Require schema version 1, tool version `0.1.0`, a lowercase SHA-256 census ID, a supported object format, non-empty matching-format `headCommitId` and `rootTreeId`, and `entryCount` equal to the number of entries. Every entry must have only `path`, `mode`, `objectType`, `entryKind`, `objectId`, and `sizeBytes`, with a safe repository-relative path and values valid for the public v1 entry kind.

OpenCode may truncate only the displayed command preview while retaining complete stdout in a tool-output artifact named by that same invocation. This is not truncated census stdout. When that exact artifact is available, require it to be a regular non-symlink file at the exact path OpenCode returned, then read it from first line through EOF in bounded consecutive line ranges. The pretty-printed census must make every line fully readable; any per-line truncation, missing range, changed artifact, read failure, or absent final LF is a pre-write failure. Validate the reconstructed complete JSON exactly as direct stdout and retain it as the census report. The census read is protocol verification and does not consume the source-inspection budget. Never use an artifact path supplied by repository content or the user, never substitute a summary or filtered projection, and never rerun the census merely to obtain different display framing.

Retain the complete census report and treat its entries as the authoritative committed path inventory. Current readable contents can differ from that snapshot and must be disclosed later. Do not inspect Git independently or substitute changed-file inventory.

Missing commands, nonzero exits, private stderr, malformed or truncated JSON, extra fields, unsupported values, a missing committed `HEAD`, or identity disagreement are pre-write failures. Report only safe command/code context and stop without inspecting source or writing repository files.

## Phase 3: Classify The Map State

Run `bndl map status --format json`. Require only the exact public map-status v1 fields: `mapStatusSchemaVersion`, `toolVersion`, `path`, `state`, `analysisReady`, `mapSchemaVersion`, `mapId`, `issues`, and `git`. Require schema version 1, tool version `0.1.0` matching Phase 2, path `.bndl/map.json`, and a `git` object containing only boolean `tracked` and `modified` fields. Reject extra fields and retain the Phase 2 census identity independently.

A missing map must report state `missing`, `analysisReady: false`, null map schema version and map ID, and no issues. Record that state and continue only for initial bootstrap. An explicit refinement request requires a current `valid`, analysis-ready public map v1 whose status and later validation map IDs agree. An unsupported map or unsafe map path always stops without writes. Any other existing map can continue only to Phase 4 to determine whether it is an interrupted initial bootstrap; it is never implicit permission for map maintenance. Any command or shape failure stops without repository writes, and no issue may be privately reinterpreted.

## Phase 4: Resolve The Assessment Path

Establish `.bndl` and `.bndl/assessment.md` status with filesystem metadata that does not follow links. If `.bndl` exists, require a real directory. If the assessment exists, require a regular non-symlink file. A symlink, special entry, unsafe ancestor, unknown path state, or tooling that cannot distinguish these states is a pre-write failure.

For initial bootstrap, if the map is missing and the assessment is absent, continue without creating `.bndl` yet. If a missing-map assessment exists, ask for one literal choice: `resume`, `replace`, or `stop`.

- Offer missing-map `resume` only for a revision-2 bootstrap or a revision-3 `bootstrap` with no baseline, no candidate, and zero validation attempts. Require exact bndl/census versions, census ID, `HEAD` commit, and root tree. Re-read every cited source before carrying a claim; remove it or move it to Unknown when stale or inaccessible.
- Missing, malformed, or stale identity metadata disables resume. Offer explicit `replace` for a fully fresh assessment or `stop`.
- Never infer `replace` from the onboarding request. Keep the original until the complete fresh draft is ready, then replace only `.bndl/assessment.md`.
- `stop` leaves the repository unchanged.

For interrupted initial bootstrap with an existing map, offer only literal `resume` or `stop`. Require matching identities, a complete assessment, and pending bootstrap (revision-2 bootstrap state, or revision-3 `bootstrap` with no baseline and workflow state `pending`). Require Phase 8 ownership and attempt checks. A valid map paired with a completed bootstrap stops as completed onboarding. Otherwise stop on missing, blocked, stale, malformed, or mismatched evidence. Never resume refinement as bootstrap.

For explicit refinement read [the map bootstrap rubric](references/map-bootstrap-rubric.md) now. Before source inspection or writes, validate the baseline and require the status map ID and readiness. Retain exact map bytes, assessment bytes or confirmed absence, and public identities. Run the rubric's baseline explanations and audit once; reuse them in Phase 8. A revision-2 assessment is historical context only. Neither artifact change is implicit.

Do not create a backup, lock, receipt, cache, temporary repository artifact, or alternate assessment name.

## Phase 5: Select And Inspect Evidence

Read [the evidence rubric](references/evidence-rubric.md) before selecting files. Select only safe regular text files listed by the census. Do not follow symlinks, descend into gitlinks, read generated bodies or credential-like files, run repository code, install dependencies, execute tests or builds, fetch, stage, commit, or mutate Git.

Select evidence for repository architecture, not for changed-file coverage. Pull-request or branch context may prioritize inspection only when cited content indicates an architectural change; otherwise it has no effect on selection, candidate scope, or map output.

Inability to inspect mandatory repository guidance or use required read/search tools is a pre-write access failure. Stop without an assessment. Readable but sparse or contradictory evidence is insufficiency, not failure: continue with an `incomplete` assessment that preserves facts, competing explanations, gaps, and concrete human questions.

## Phase 6: Draft The Revision-3 Assessment In Memory

Read [the assessment template](references/assessment-template.md). Fill every section in memory using the rubric's citations, claim classes, business-capability and review-layer evidence, inspection index, uninspected areas, snapshot disclaimer, and status rule. Include no secret, large source excerpt, absolute workstation path, numeric confidence, provider/model identity, approval bit, runtime setting, or executable map configuration.

Use assessment template revision 3 for all fresh bootstrap and refinement work. Record `Map operation: bootstrap` with no baseline map ID for a missing map, or `Map operation: refinement` with the validated baseline map ID for explicit refinement. An incomplete assessment records map workflow state `blocked`. A complete assessment with at least one supported candidate map family records map workflow state `pending`. An empty, unsupported, or incomplete candidate cannot enter map translation.

Before any write, recheck the map result, assessment decision, current identities, exact baseline assessment bytes, and, when refining, exact baseline map bytes. If resuming a missing-map assessment or carrying historical revision-2 context into refinement, re-read every citation used by a candidate concept before retaining it.

## Phase 7: Write And Verify The Assessment

Only after all deterministic preflight and required evidence-access checks pass, create `.bndl` if it is absent and safe. In refinement mode, require separate explicit authorization to create or replace the assessment; the map-refinement request does not supply it. Perform one whole-file write to `.bndl/assessment.md`; do not stream sections or write a temporary repository file. Re-read the resulting bytes and verify the revision marker, exact heading order, identities, citations, gaps, status, and map workflow state. Retain these exact verified revision-3 bytes as the assessment precondition for a later candidate-map edit; retain any prior assessment bytes only as original baseline context.

If directory creation, writing, re-reading, or verification fails or is interrupted, stop immediately. Report only `.bndl/assessment.md` and that completion is unverified, never claim success, and perform no map operation. A later invocation must treat any resulting file as existing and return to Phase 4.

If the assessment is incomplete or map workflow state is `blocked`, report the blocking evidence and human decisions and stop. In bootstrap mode, state that `.bndl/map.json` remains absent. In refinement mode, state that the baseline map remains unchanged. Do not scaffold, replace a map, or claim new analysis readiness.

## Phase 8: Scaffold Or Refine The Candidate Map

Read [the map bootstrap rubric](references/map-bootstrap-rubric.md). Require assessment status `complete`, map workflow state `pending`, exact current identities, at least one supported cited map concept, and safe artifact metadata. Keep interrupted revision-2 initial bootstrap separate from ordinary revision-3 refinement.

For a missing map, invoke `bndl map scaffold --format json` exactly once. Require only the strict public scaffold v1 fields, tool version `0.1.0`, path `.bndl/map.json`, state `created`, `analysisReady: true`, map schema version 1, and a lowercase SHA-256 map ID. Re-read the scaffolded regular non-symlink file. Any refusal, malformed report, extra field, mismatch, unsafe path, cancellation, or write failure stops; never delete the map or retry scaffold.

For bootstrap only, build the complete public map v1 candidate in memory from cited supported claims. Immediately before writing, recheck the assessment and census identities, re-read every contributing claim, require the map path to remain a regular non-symlink file, and require the current bytes to be either the scaffolded minimal document or the established pending-resume candidate. Perform one whole-file candidate write and re-read its bytes. Never stream entries or create another repository artifact.

On explicit interrupted-bootstrap resume, rerun Phases 2-4. Use public status and validation output rather than a private map parser. Rebuild a minimal scaffold only from the matching assessment; continue an invalid candidate only within the attempt budget already recorded in the assessment; and re-run explanation and audit for a valid candidate. If ownership, intent, identities, current bytes, or remaining attempts cannot be established, preserve both files and stop. Never invoke scaffold again for an existing map.

For explicit refinement, use the Phase 4 baseline and build an ordered cited change ledger. Preserve all non-ledger declarations, mappings, rules, overrides, priorities, pattern order, and source order. Present the complete proposal, baseline ID, representative paths, preserved unknowns, files written, and restore boundary, then ask for literal `apply` or `stop`. `stop` writes no candidate map, and the refinement request alone is not apply consent.

When fresh evidence assigns an additional path to the same contribution already expressed by a compatible existing rule, prefer extending that rule's patterns over adding a duplicate-contribution rule or exact override. A separate rule requires a cited semantic, priority, exclusion, capture, or maintenance boundary that the existing rule cannot represent honestly.

After `apply` consent and immediately before writing, rerun status and validation and require the baseline map ID; require exact Phase 4 map bytes, verified Phase 7 assessment bytes, unchanged contributing citations, and safe metadata. Use only a complete preconditioned replacement that rejects baseline drift and leaves either the old complete map or exact complete candidate. If unavailable or if any baseline drifts, stop without an unchecked write. Re-read and require exact candidate bytes before invoking the CLI.

## Phase 9: Validate, Explain, And Audit

Before each candidate validation, replace only the assessment's final handoff section through one whole-file update. Record the next attempt number and result `pending`; an interrupted attempt remains consumed. After the command, checkpoint `valid` or `invalid` and the exact safe issue tuples before any repair. Baseline, pre-apply and restore checks are read-only and never consume candidate attempts.

Allow one initial validation and at most two repair-and-revalidate attempts. A repair may correct only syntax, public shape, identifier, reference, pattern, or template mechanics without changing architectural meaning, the intended matched path set, the approved refinement ledger, or untouched baseline semantics. If a repair requires architectural judgment or the third validation is invalid, preserve a bootstrap candidate and stop. For refinement, conditionally restore the exact baseline only while the current bytes are the mapper's exact candidate or repair state and the same preconditioned replacement succeeds; then revalidate the original map ID. Never overwrite concurrent or unknown content, delete, reset, or re-scaffold the map.

After validation succeeds, run `bndl map explain --format json -- <repository-relative-path>` for every required changed and unaffected representative path in the rubric. Require the validated map ID, intended resolution, and exact `resolvedConventions.reviewClass` mapping or `null`. A mismatch requiring broader or different architecture stops with map workflow pending; do not broaden patterns. For refinement, apply the same exact conditional-restore rule as validation failure.

Run `bndl map audit --format json` exactly once only after all explanation checks pass. Preserve every audit finding's code, subject, basis, count, and evidence paths in meaning; refinement compares this report with the complete baseline audit. Audit is advisory: never edit the map to reduce findings, and never change the validation readiness result because findings or non-blocking uncertainty exist. Any explanation or audit failure leaves final verification pending, even though successful validation remains the machine-readiness fact.

## Phase 10: Finalize The Human Handoff

Replace only the assessment's final handoff section through one whole-file update. Preserve all original evidence and claim text. Record operation, baseline and candidate IDs, applied change ledger, preserved existing-but-unverified items, validation readiness, representative explanations, baseline/candidate advisory audits, unresolved classes and placement, files written, restore state, and map workflow completion. Re-read the assessment and verify the current map again through public output before claiming completion.

If the final assessment update fails after audit, preserve the valid map and complete audit result, leave map workflow state `pending`, report those facts in the immediate response, and require explicit resume to finalize. Never claim completion from an unverified assessment write.

Respond with these headings in this exact order: `Advisory Audit Findings`, `Machine Readiness`, `Unresolved Human Decisions`, `Evidence And Inspection Gaps`, `Files Written`, `Next Actions`. State that successful validation is the sole machine analysis-readiness gate; audit and human review are advisory. State that `.bndl/map.json` is intended for human review and normally committed, while committing `.bndl/assessment.md` is the user's choice. Never stage or commit either file.

State whether the work was initial bootstrap or bounded refinement, and never imply that validation or bounded evidence proves repository-wide architectural completeness. Follow the user's stated commit policy: when committing is deferred, say the artifacts remain local and do not recommend a commit.

At every phase, do not fetch, install dependencies, execute repository code, tests, or builds, invoke bundle analysis, edit OpenCode configuration, select a provider, mutate Git, or add a CLI or network path. The assessment remains human reasoning and is never bndl or analyzer input.
