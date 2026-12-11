# Assessment Evidence Rubric

Use the complete successful census as the committed path inventory, then inspect only bounded current readable content. The census proves committed presence and topology; it does not prove current behavior.

## Evidence Classes

- **Observed**: directly stated or implemented in readable content. Cite at least one precise content line. A path name or census entry alone can establish existence or type, not behavior.
- **Inferred**: an architectural conclusion not directly stated. Cite at least two distinct repository files, including at least one implementation or content line, and explain why those sources support the conclusion. Two path names are not corroboration.
- **Unknown / Human Decision**: missing, contradictory, inaccessible, or multiply plausible evidence. Preserve the competing evidence and ask one concrete question instead of selecting a default.
- **Census-only fact**: committed presence, entry kind, size, or topology. Cite the repository-relative path followed by `(census)` and invent no line number.

Use stable local labels `[O1]`, `[I1]`, `[F1]`, `[C1]`, `[R1]`, and `[U1]` for observed, inferred, flow, capability, role-class, and unknown claims. They are human navigation inside the assessment only and must not be copied into a map.

Content citations are backticked repository-relative `path:line` or `path:start-end` references. Every cited path must occur in the census, and every cited line must have been read during this session. Explain what the evidence proves without reproducing large source bodies. Never reproduce a secret or credential value.

## Selection Order

Selection describes repository-wide architecture at the committed `HEAD`, not the current branch name, pull request, or changed-file inventory. Review context may prioritize a path only when inspected evidence suggests a real architecture change; it must not narrow the assessment or optimize bundle output for one diff.

1. Applicable repository instructions and architecture or decision documentation.
2. Root, workspace, and package manifests; lock metadata; build and test configuration.
3. Generation configuration and generated-file markers, without reading generated bodies.
4. Representative implementation entry points and external or persistence boundaries.
5. At least two source/test pairs when tests exist.
6. End-to-end flows selected from corroborated entry points.

Do not follow symlinks, descend into gitlinks, read binary or credential-like files, execute repository code, install dependencies, run tests or builds, or fetch additional content.

## Inspection Budget

- Pause at the first soft checkpoint: 20 distinct text files or 6,000 read lines.
- At that checkpoint, list missing categories and flow stages, then spend the remainder only on the highest-value gaps.
- Stop at the first hard limit: 40 distinct text files or 12,000 read lines.
- Read at most 2,000 lines from one file; select relevant sections of larger files.
- Record generated bodies, symlinks, gitlinks, binary files, credential-like files, and all remaining path groups as uninspected.

The inspection index lists every read source, selection reason, lines inspected, and claims supported. `Uninspected Areas` is always non-empty and includes census-only coverage and the possibility that current readable content differs from the committed census. Never describe the source review as exhaustive.

## Representative Flow Bar

A supported representative flow includes all of:

- an entry point or trigger,
- an orchestration or domain transition,
- a side effect, persistence, external boundary, or returned output,
- at least three stage citations,
- and at least two distinct files.

Name each stage and distinguish observed transitions from inferred transitions. A directory layout is not a flow. When no flow meets the bar within the budget, say so explicitly and ask a concrete human question.

## Business-Capability Evidence Bar

A supported business capability includes all of:

- a repository-owned capability name or an explicit naming decision,
- one cited entry/trigger or externally initiated operation,
- one cited business/domain decision or state transition, or an explicit unknown when no domain transition is supportable,
- one cited output, persistence, event, external integration, or returned result,
- at least three stage citations across at least two files,
- observed versus inferred transitions,
- and a distinction between runtime placement evidence and descriptive architecture context.

The representative-flow bar remains necessary but does not prove a repeated flow convention. One capability instance can support a cited exact flow override when genuinely exceptional, but it cannot become a path pattern without repeated convention evidence. If no business transition is supportable, describe the repository as technically structured but capability-unknown rather than relabeling orchestration, controllers, jobs, or handlers as business logic.

A capability flow key identifies one cited externally initiated operation or business outcome. A directory, namespace, subsystem, bounded context, category, area, layer, or organizational grouping may scope a pattern, but it is not by itself a capability-instance key. Repetition of the same category segment across structurally aligned layers proves structural alignment, not operation identity. Accept a captured key only when representative cited paths prove that the resulting value distinguishes the intended operation or outcome across its stages. When one capability uses differently named entry and callback stages, use only cited public patterns or exact flow/test exceptions that produce the one intended key; otherwise leave the relationship unresolved instead of broadening it to an area key.

## Review-Class Evidence

| Class | Required evidence | Explicit exclusions |
| --- | --- | --- |
| `business` | Domain policy, business decision, business state transition, calculation, eligibility, or outcome implemented by the role | Entry routing, serialization, persistence mechanics, generic orchestration, or framework naming alone |
| `contract` | Externally or cross-boundary consumed API/interface, event/message, schema, migration/database contract, or compatibility-bearing configuration | Every type, DTO, configuration file, or database implementation by default |
| `technical` | Persistence implementation, external integration, deployment/runtime infrastructure, observability, transport, framework adapter, or technical orchestration | Business policy merely because it depends on infrastructure |
| `test` | Executable verification, test fixture/factory, assertion support, or test-only harness | Production validation logic or examples solely because they resemble tests |
| `documentation` | User, architecture, operations, example, migration guide, or changelog material | Inline implementation comments and generated reference output by default |
| `boilerplate` | Narrowly mechanical generated projection, registration glue, repetitive scaffold, or framework-required shell with no supported business, contract, or technical responsibility | Configuration, migrations, adapters, service providers, or small files merely because they are declarative or repetitive |

Security, compliance, and risk are attention evidence. Test subtype, persistence technology, integration type, and deployment layer remain repository roles within their fixed class. Generated state does not imply `boilerplate`.

`roleClasses` classifies a final resolved role, not an individual path. Inspect representative files matched by a role, record counterexamples and uninspected coverage, and omit the pair when evidence is mixed or incomplete. A narrower repository role/rule split is eligible only when cited evidence supports the split and representative public map explanations can prove the intended path sets; never split a role merely to remove `Unclassified` output.

Never infer a review class from a role identifier, path spelling, framework term, test relationship, generated flag, source symbol, current analyzer output, or audit finding. Those facts may select content to inspect but are not classification evidence.

## Candidate Map Concepts

Discuss these public concept families in prose only: roles, role class mappings, flows, generated conventions, attention conventions, source/test relationships, naming conventions, ignore candidates, and exact override candidates. Cite supporting claim IDs and representative inspected paths for each family or write `No supported candidate`. Do not emit JSON, private fields, presets, catch-all patterns, validation claims, or analysis-readiness claims.

## Bootstrap Evidence Gate

Before marking map bootstrap `pending`, establish an in-memory trace from each candidate family to assessment claim IDs, citations, a supported public map item, and cited representative paths. Every item requires an observed claim or a properly corroborated inferred claim. Unknown, contradictory, stale, inaccessible, path-name-only, or uncited claims produce no item.

Reconcile the complete supported trace table against the candidate before presentation. Every supported publicly expressible role convention must have its declaration and role rule or override; every supported source/test convention must have one declaration plus both sides with equal intended keys; every supported flow must have its declaration and complete evidenced placement items; and every supported review class must have its role mapping. If any supported claim cannot be translated safely, change it to unresolved or blocked with a reason. Never silently omit a supported item.

The candidate must support at least one primary role rule or exact role override. Role class mappings are optional and partial; every proposed pair requires cited representative role-wide evidence, and unsupported roles remain unclassified. A flow narrative without a repeated path/capture convention produces no flow rule. Source/test candidates require both supported sides and representative paths whose derived keys are intended to be equal. Generated, attention, ignore, naming, and exact-override candidates require direct evidence for the emitted meaning; never use one to hide uncertainty or reduce audit findings.

## Existing-Map Evidence Discipline

In explicit refinement mode, separate current validated map facts, fresh repository evidence, advisory audit findings, and historical assessment prose. Existing configuration describes what is configured but does not prove repository architecture. Historical citations must be re-read before reuse, and audit findings never authorize an edit.

Untouched existing items can remain without fresh endorsement. Label them `preserved existing configuration, not revalidated as an architectural claim` when relevant, and do not turn their existence into an observed claim.

Describe a refinement as bounded whenever its fresh inspection covers only selected architecture areas. Never call a bounded refinement a rebuild, comprehensive reassessment, or proof that the complete repository map is architecturally correct. Public validation proves machine-readable readiness, not evidence completeness.

## Status And Handoff

Use `complete` only when mandatory guidance and configuration categories were inspected, every architectural claim meets its evidence class, and at least one flow meets the representative-flow bar. Otherwise use `incomplete` and identify the blocking evidence or decisions.

Use map workflow state `blocked` for an incomplete assessment or when no primary role is supportable. Use `pending` only for a complete assessment whose supported trace table is eligible for public map translation. Use `completed` only after the public validation, representative explanation, and audit workflow finishes; it is not approval and does not clear unknowns or findings.

The initial assessment handoff records zero validation attempts, all map/explanation/audit results as `not-run`, exactly which repository files were written, that the assessment is human reasoning rather than bndl or analyzer input, and that no Git stage or commit occurred. Later map checkpoints may replace only the final assessment section while preserving all evidence and claim text.
