---
name: frontend-design
description: Use ONLY for explicit visual design or styling work, including redesigns, branding and landing-page creation; not UI audits or behavior-only frontend work
license: Apache-2.0
---

Adapted from Anthropic's frontend-design skill; modified for opt-in routing, scoped design work and validation. See LICENSE.txt.

Match the requested deliverable. For design advice or concepts, respond without editing files. For implementation, keep changes within the requested surface and preserve existing behavior and accessibility unless the task calls for a change.

The user provides frontend requirements: a component, page, application, or interface to build. They may include context about the purpose, audience, or technical constraints.

## Design Thinking

Before coding, understand the context and choose an aesthetic direction proportionate to the user's requested creative freedom:

- Purpose: what problem does this interface solve and who uses it?
- Tone: pick a clear aesthetic direction and execute it with precision.
- Constraints: technical requirements, performance, accessibility, and any existing design system.
- Differentiation: decide what makes the interface memorable.

When implementation is requested, deliver working code that is:

- production-grade and functional
- visually striking and cohesive
- tailored to the actual context
- meticulously refined in detail

## Frontend aesthetics guidelines

Focus on:

- Typography: choose characterful fonts that fit the context; avoid generic defaults when the project allows it.
- Color and theme: commit to a cohesive visual direction and use CSS variables for consistency.
- Motion: use animation intentionally for high-impact moments; keep it meaningful and controlled.
- Spatial composition: use layout, asymmetry, overlap, density, and spacing deliberately.
- Backgrounds and details: create atmosphere with gradients, textures, patterns, shadows, borders, or other contextual effects.

Avoid generic AI-generated aesthetics such as overused font stacks, cliched purple-on-white palettes, predictable layouts, and interchangeable component patterns.

Do not increase implementation complexity solely for aesthetics. Use the simplest implementation that fulfills the requested visual direction.

Preserve existing design systems when the task is inside an established product rather than a greenfield artifact.

Reuse existing components, tokens, and assets before adding styles. Avoid unrequested dependencies, external font services, and unrelated redesigns. Check the changed layout at relevant sizes, keyboard focus, and reduced motion where applicable. Distinguish rendered observations from source-only checks.
