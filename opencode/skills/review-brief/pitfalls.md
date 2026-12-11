# Review brief pitfalls

These lessons are adapted from the backup. They guide authoring; they are not evidence about the
current repository or a requirement to reproduce the original project's workflow.

## Turning a PR description into a report

Do not expose every evidence category as a separate top-level section. Default to a concise
Spanish body: **Resumen → Diagrama → Cambios → Validación**. Put contracts, detailed references,
commands, and history in small `<details>` sections, without repeating the visible conclusions.
Keep material risk and uncertainty visible.

## Hiding the diagram while shortening the body

**The primary Mermaid diagram must remain visible, outside `<details>`.** Collapse supporting
contracts or commands, not the entire review map. A reviewer should see the change without first
expanding a section.

## Translating technical terms awkwardly

Use natural Spanish, preserving identifiers and English technical terms where they are clearer
(`retry`, `timeout`, `guard`, `system prompt`, `tests`, `smoke`). Do not switch the whole body to
English just because the code and tooling use English. Follow an explicitly requested language.

## Too many boxes render as a thumbnail

A combined structure/context map can become unreadable at GitHub's column width.
**Aim for about 13 boxes per diagram. Separate Structure and One hop out for larger changes;
collapse the changed area into 3–4 groups in the context view.**

## Full signatures make boxes too wide

Parameter lists and long labels force diagrams to shrink. **Use `name()` and only meaningful
return types. List enum values separately; use short labels and source references outside boxes.**

## Opaque highlight fails in dark mode

Light highlight backgrounds can hide light text. **Use translucent sequence highlights and
flowchart fills. Check actual rendering in light and dark mode when available; syntax parsing
alone does not prove legibility. Report an unavailable visual check.**

## "Everything not shown is untouched"

That claim gives a new reviewer no way to spot broken assumptions. Showing the entire application
is the opposite failure. **Use mechanically bounded one-hop context and explicit contracts, with
named groups for repetitive or further dependencies. Read the relevant code.**

## Stale behavior counts and source references

Counts and line numbers drift as fixes land. **Recount active deliberate changes after each edit,
exclude withdrawn entries, refresh references, and keep validation tied to its tested revision.**

## Code inference presented as observation

An external API may return an error without saving state even if its response looks like a saved
entity. Rating or processing the response could then use stale data. **Label unobserved claims
"Inferred from code, not observed". Use real evidence when available; never invent production
counts, smoke results, or tests that were seen red.**

## Silent rewrites after review

Removing a challenged claim makes the next reviewer rediscover what changed. **Use Review fixes,
strike through withdrawn entries, explain narrowed claims, update contracts, and label revised
flow comments with the correction and evidence.**

## Copying source-project conventions globally

A hardcoded base, ticket directory, custom CLI, reviewer name, or assistant footer can make a
brief wrong before the reviewer opens the diff. **Discover the actual base and repository
conventions, use observed commands and temporary drafts, and record confirmation only when given.**

## Turning PR authoring into unrequested work

Drawing a map may reveal missing tests or a possible split. **Surface the concrete gap without
automatically editing code, creating tickets/plans, broadening validation, or publishing comments
outside the authorized PR task.**
