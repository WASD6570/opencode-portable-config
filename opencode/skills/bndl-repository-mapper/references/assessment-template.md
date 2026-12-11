# bndl Repository Assessment

## Assessment Metadata

- Assessment template revision: 3
- Assessment status: complete | incomplete
- Repository root: .
- bndl tool version: 0.1.0
- Census schema version: 1
- Census ID: sha256:<64 lowercase hex>
- HEAD commit: <40 or 64 lowercase hex>
- Root tree: <40 or 64 lowercase hex>
- Current content note: The census describes the committed HEAD snapshot; cited content was read from the current worktree and may differ.

## Repository Guidance Consulted

List every applicable repository instruction or architecture decision document inspected. Use observed claim labels and precise citations. If mandatory guidance could not be inspected, stop before writing this assessment.

## Census Coverage And Snapshot Limits

Record the census entry count, object format, committed coverage used for selection, skipped entry kinds, and the current-content limitation. Do not claim exhaustive source review.

## Build, Test, Package, Workspace, And Generation Entry Points

Record each inspected category as an observed claim with content citations. Mark absent, unread, generated, or uninspected categories explicitly.

## Observed Architecture

- [O1] <Claim directly stated or implemented by readable content>. Evidence: `path/to/file:line-line`.

## Inferred Architecture

- [I1] <Conclusion and why the cited evidence supports the inference>. Evidence: `path/a:line`, `path/b:line-line`.

Use at least two distinct repository files for every inferred claim. If the evidence does not support an inference, put the issue under Unknowns instead.

## Representative Flows

- [F1] Entry/trigger: <stage>. Evidence: `path/a:line`. Orchestration/domain: <stage>. Evidence: `path/b:line`. Side effect/output: <stage>. Evidence: `path/c:line`.

A supported flow needs three cited stages across at least two files. Otherwise state that no representative flow met the evidence bar and add a concrete human question under Unknowns.

## Business Capabilities And Review Layers

For each supported capability, record a repository-owned capability name or an explicit naming decision; cited entry/trigger, business/domain transition, contract/interface, technical side-effect or integration, source/test, documentation, and narrowly mechanical glue evidence when present; observed versus inferred transitions; unresolved boundaries; and candidate flow, test, or exact-placement implications. A supported capability needs at least three stage citations across at least two files, including an entry/trigger, a business/domain transition or explicit unknown, and an output, persistence, event, integration, or returned result.

Record candidate role-wide review classes only when representative cited content consistently supports one of `business`, `contract`, `technical`, `test`, `documentation`, or `boilerplate`. Record counterexamples and uninspected coverage. Path names, role identifiers, frameworks, generated state, test relationships, source symbols, analyzer output, and audit findings are not classification evidence.

## Candidate Map Concepts

For each family, cite supported assessment claim IDs and cited representative paths or write `No supported candidate`. Keep this prose-only and emit no JSON, broad default, private field, or executable instruction.

- Roles:
- Role class mappings:
- Flows:
- Generated conventions:
- Attention conventions:
- Source/test relationships:
- Naming conventions:
- Ignore candidates:
- Exact override candidates:

## Unknowns And Human Decisions

- [U1] <Missing, inaccessible, contradictory, or competing evidence>. Evidence: `path/a:line`, `path/b:line`. Human decision: <one concrete question>.

Do not choose a framework or convention merely to complete this section.

## Inspection Index

- `<repository-relative path>`: selected because <reason>; lines inspected <line range or count>; supports <claim IDs or category>.

List every source read in this assessment session. Do not include a generated body, symlink, gitlink, binary, or credential-like file as inspected content.

## Uninspected Areas

List known uninspected categories or path groups and why each was not read. This section cannot be empty or say `none`; include census-only coverage and readable-worktree snapshot limitations at minimum.

## Assessment Status And Map Handoff

- Assessment status: complete | incomplete
- Blocking evidence or human decisions: <value>
- Map operation: bootstrap | refinement
- Baseline map ID: not-applicable | sha256:<64 lowercase hex>
- Supported change ledger: none | <ordered claim IDs and public map item identifiers>
- Map workflow state: blocked | pending | completed
- Validation attempts used: 0 | 1 | 2 | 3
- Last validation result: not-run | pending | invalid | valid
- Last validation issues: not-run | none | <ordered code, JSON-pointer path, and fixed message tuples>
- Machine readiness: not-ready | analysis-ready
- Map schema version: not-run | 1
- Final candidate map ID: not-run | sha256:<64 lowercase hex>
- Census ID used by audit: not-run | sha256:<64 lowercase hex>
- Representative explanation paths: not-run | <repository-relative paths>
- Audit result: not-run | complete
- Audit finding count: not-run | <nonnegative integer>
- Audit finding codes: not-run | none | <ordered codes>
- Files written: <repository-relative paths>
- Runtime boundary: this assessment is human reasoning and is not bndl or analyzer input
- Git boundary: no Git stage or commit occurred
