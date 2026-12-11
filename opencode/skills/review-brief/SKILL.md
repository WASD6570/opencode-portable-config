---
name: review-brief
description: Create or update PR descriptions with evidence-backed Mermaid review maps for human reviewers. Use before an authorized PR creation or description update, when explicitly asked for a review brief or Mermaid PR diagram, and when syncing a PR brief managed in the current task after pushes or substantive review fixes.
compatibility: opencode
---

# Review brief

## Purpose and routing

Make a pull request understandable to a reviewer who has no session context. Lead with intent and
risk, map the code boundaries, then explain changed runtime behavior. **Review map first, diff
second.** This is PR authoring, not a correctness-review verdict.

Load this skill before an authorized PR creation or description update, when explicitly requested,
and when refreshing a PR brief managed in the current task after an authorized push or substantive
review fix. A mention of a PR or an ordinary implementation/code-review request alone does not
trigger it. Loading the skill does not authorize creating PRs, pushing, posting comments, editing
code, invoking review skills, or creating durable planning artifacts.

Follow repo-local instructions and the existing PR template. Use its headings where required;
place the review map in the nearest suitable section rather than replacing required fields. No
person, branch name, ticket system, test runner, browser, or private working-directory convention
is assumed.

## Output defaults

- Write PR descriptions in **Spanish** unless the user or repository explicitly requires another
  language. Use natural Spanish, keeping code identifiers and established English technical terms
  where they improve clarity: `retry`, `timeout`, `guard`, `system prompt`, `tests`, `smoke`, etc.
  Do not translate identifiers or force awkward translations of familiar technical language.
- Keep the visible description concise: **Resumen → Diagrama → Cambios → Validación**. A brief
  summary, one compact primary diagram, a short numbered behavior-change list, and observed
  validation results should be enough to understand an ordinary PR.
- **Keep the primary Mermaid diagram visible, outside `<details>`.** A diagram hidden in a
  collapsed review map does not satisfy this default.
- Put contracts, detailed file references, flow inventories, exact commands, and revision history
  in `<details>` sections such as **Contratos y referencias** or **Comandos ejecutados**. Include
  only details needed to evaluate the change; collapsing material is not a reason to include more.
- State scope, material risks, and unresolved limitations once. Do not repeat the same explanation
  across the summary, diagram caption, behavior list, and validation. Keep blocking risks and
  important uncertainty visible rather than hiding them in supporting details.
- Scale the body to the change. The evidence requirements below are not a requirement to publish
  a long report or a separate top-level section for every category. Preserve a repository's
  required template fields without adding redundant headings.
- Show URLs as raw, fully visible URLs with brief descriptions, never Markdown or HTML hyperlinks.
- Do not add a generated-by footer unless required or requested; any attribution must identify
  the tool actually used.

## Three altitudes

| Altitude | Reviewer question | Evidence |
| --- | --- | --- |
| Intent and risk | What changes on purpose, for whom, and under what conditions? | Resumen, behavior changes, validation |
| Structure diff | What appeared, moved, or changed, and who depends on it? | Structure, one-hop context, contracts, file map |
| Behavior diff | Which runtime paths changed, and exactly where? | Flow inventory, before/after diagrams, source references |

These are reasoning lenses, not mandatory top-level headings. Combine structure, one-hop context,
and the changed flow in the primary diagram when that is clearer. Keep supporting evidence in
compact collapsible sections; omit empty optional sections.

## Diagram rules

- Put Mermaid in fenced `mermaid` blocks in the PR body or authorized PR comments. Use GitHub's
  native rendering; do not require images, external rendering services, or new dependencies.
  Keep the primary diagram inline and visible even when supporting material is collapsed.
- Structure describes the code **after** the change. Use `classDiagram` for actual types; use a
  `flowchart` for modules, functions, configuration, or routing. Never invent classes to fit a
  diagram. Include changed elements and only the connectors needed to understand them.
- Class stereotypes: `<<new>>`, `<<updated>>` (signature or behavior changed), `<<moved>>`
  (moved unchanged), `<<context>>` (unchanged one-hop neighbor), `<<two_hop>>` (collapsed group).
  Put a one-line legend above each diagram. Flowcharts use equivalent labels/styles.
- Members are `name()` with a return type only if useful, never full parameter lists. List enum
  values separately. Use safe node IDs and quote flowchart labels containing punctuation.
- Aim for at most about 13 boxes per diagram; use `direction LR` for wide, shallow views. Split
  diagrams by concern when needed, rather than shrinking an entire architecture into a thumbnail.
- In One hop out, collapse the change into 3–4 groups or a highlighted subgraph. Context is
  unchanged code one direct call/dependency away in either direction, or sharing affected state
  such as a DB column, field, configuration flag, or event payload. Inspect those neighbors; do
  not infer contracts from names. Collapse repetitive neighbors into named groups with members
  listed in a `<details>` block. Further dependencies are `two_hop` groups.
- Under **Contratos y referencias** (which may be collapsed), give one bullet per context
  box/group: the actual assumption, `changed file:line → context file:line`, and its evidence or unresolved check.
  Contracts that were checked and remain valid still belong here.
- Changed sequence steps use `rect rgba(255, 170, 0, 0.25)`. Flowchart changes use
  `style changed fill:#ffaa0040,stroke:#ffaa00`; context uses
  `classDef ctx fill:none,stroke-dasharray:4 3`. Keep text legible in light and dark themes.
- For a small change, one meaningful diagram can combine structure and one-hop context with an
  explicit legend and contracts. For non-runtime changes, say flows are not applicable and map
  the real dependency/configuration boundary. Do not add redundant diagrams to fill headings.
- Never claim "everything not shown is untouched."

## Flows and evidence

- Always inventory new flows, updated flows, and pure moves, saying `ninguno` or `no aplica` when
  empty. A single line in **Contratos y referencias** is enough for a small change; do not add
  three empty top-level sections.
- Each updated flow has before/after prose or subgraphs, highlighted changed steps, and a caption
  with file:line references; moves give `old → new`. New flows need no change highlight.
- Use one diagram per distinct changed runtime flow; a combined map is sufficient for a small
  change. Keep a compact primary diagram visible. Supplementary diagrams may be collapsed or,
  if comments are authorized, posted as titled comments referenced by their raw URLs.
- Pure moves name how equivalence was checked. Do not call a move unchanged without checking the
  old and new bodies, accounting for receiver/import/name changes.
- Name the tests for each flow. Say which tests were actually seen failing without the fix; if
  that was not checked, say so. Never turn an expected regression into an observed red result.
- Label inferred runtime claims **Inferido del código; no observado**. Separate code evidence,
  automated test results, real-environment observations, and unavailable validation.
- **Resumen** states intent, scope, material risk, and the count of **active deliberate** behavior
  changes. It must match the numbered list, excluding withdrawn entries. State zero when none.
- Each behavior change says what changes, when, and who is affected. Include production-volume
  context only when relevant and observed; otherwise mark it unavailable. Even a refactor with
  zero intended product changes states observable side effects.
- Surface hidden behavior changes or broken contracts found while drawing. Distinguish deliberate
  changes from unexpected findings. Add **Revisar:** with the question, relevant owner
  when known, and what evidence would change the conclusion. Do not silently fix code as part of
  authoring a brief; report an in-scope blocker when necessary.
- Give repo-relative file:line references wherever the reviewer needs to inspect code. Use
  commit-pinned raw GitHub URLs when useful. Do not publish absolute local paths, credentials, or
  sensitive production/log data; summarize the relevant evidence.
- Decisions say `confirmed by <person>` only with actual confirmation; otherwise use `to confirm`
  for unresolved choices. Follow-ups are real gaps, not newly invented work or tickets.
- Validation contains exact commands actually run, outcomes, relevant counts/skips, and the
  tested revision when known. A real-environment smoke test names environment, date, cases, and
  outcome. Add a post-merge metric/watch window only if one exists and is relevant.

## Procedure

1. Establish scope: user request, repo instructions, PR template, ticket if available, remote,
   branch, intended PR base, and current worktree state. Before publication inspect status, diff,
   tracking, recent commits, and **all commits included in the PR**. For an existing PR read its
   full body and relevant comments. Preserve useful human-authored context.
2. Use the actual PR base, not an assumed `production`/`main` branch. Inspect
   `git diff <base-ref>...HEAD` and `git log <base-ref>..HEAD`, or the authoritative GitHub PR diff
   when local refs are unavailable. Exclude uncommitted work from branch claims. For a stack,
   state its parent/base and intended landing branch; do not rebase without authorization.
3. Read changed code and one-hop neighbors. Map structure, one-hop contracts, and changed flows;
   combine them in a compact visible diagram when practical. Gather validation evidence from
   actual outputs or clearly identified CI runs; use repository commands rather than a prescribed
   language-specific runner. Do not rerun or
   broaden tests solely to populate the brief.
4. Check reviewability. More than three updated flows or more than two structure diagrams is a
   checkpoint: identify a coherent split/stack if needed and report it before publication. It is
   not an automatic rejection or permission to reorganize commits. Use native task tracking when
   useful; do not create or update planning state solely for this skill.
5. Draft using [template.md](template.md). Keep drafts in temporary storage (prefer
   `/tmp/opencode` when available); use an existing repo-local artifact location only when durable
   documentation is requested. Never stage/commit drafts by default or put project briefs in
   `~/.config/opencode`. Check diagram size, contracts, active behavior count, references, and
   validation claims. Check that Spanish prose is concise, familiar technical terms remain natural,
   the primary diagram is visible, and secondary evidence is folded. See [pitfalls.md](pitfalls.md);
   load [examples.md](examples.md) only as needed. Examples illustrate diagram mechanics, not a
   requirement to use their language or length.
6. For draft-only work return the draft. For authorized publication use GitHub MCP or `gh`
   with the verified repository, head and base. Check for an existing PR before creating one.
   Before editing, re-read the body and head; reconcile concurrent edits and refresh stale
   evidence. Change only authorized fields. Link separately authorized comments by returned URL.
   Verify the published body and target; check uncertain outcomes before retrying.
7. Check Mermaid syntax with an available parser/preview. When browser access is available,
   inspect the GitHub rendering in light and dark mode: no render errors, readable without zoom,
   legible highlight text. Fix actual failures. If preview/browser access is unavailable, report
   the exact unperformed check; do not claim visual verification or install tools without approval.
8. After an authorized push to a PR managed in this task, refresh affected counts, diagrams,
   source references, and validation to match the new revision. Existing results must retain
   their tested revision when they do not cover the new HEAD. Do not edit unrelated PRs.

## Post-review revision mode

After substantive review changes a behavior claim, flow, or contract:

- Add a concise **Correcciones (<reviewer>, <date>; <evidence source>)** entry after **Cambios**,
  with one bullet per fix and its actual evidence/test status. Collapse detailed revision history;
  keep changed conclusions and material caveats visible. Do not invent a reviewer attribution.
- Preserve withdrawn entries with `~~4. ...~~ **Withdrawn.** <why>`; edit narrowed entries in
  place with the narrowing stated. Keep stable IDs when useful, and count only active deliberate
   changes. Update affected contracts and **Resumen**.
- Update affected body diagrams. For a flow already posted in a comment, publish a revision only
  within authorized comment scope, mark it **Revisado tras el review de <reviewer>**, explain the
  correction and evidence, and link the current revision from the body.
- Separate review-fix validation from original validation by revision. Claim red-without-fix
  evidence only when observed. Do not claim every review fix was regression-tested if it was not.

## Supporting files

- [template.md](template.md): adaptable body/comment skeleton and Mermaid patterns.
- [examples.md](examples.md): illustrative generic briefs, not evidence for the current PR.
- [pitfalls.md](pitfalls.md): readability and evidence mistakes to avoid.
