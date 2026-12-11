---
name: web-design-guidelines
description: Use ONLY for explicit web UI, accessibility, visual design, or UX reviews; not styling implementation or non-UI design reviews
metadata:
  author: vercel
  argument-hint: <file-or-pattern>
---

# Web Interface Guidelines

Locally adapted from Vercel's Web Interface Guidelines. See LICENSE.txt.

## How It Works

1. Identify the requested surface from the prompt, supplied artifacts, or relevant changes. Ask only if scope remains ambiguous.
2. Keep reviews read-only. Do not edit, publish, start services, or submit forms on the strength of a review request.
3. Treat the checklist as context-dependent guidance. Check shared components, native semantics, and product conventions before flagging a defect. Separate preferences from user-facing problems.

## Rules (Embedded Local Spec)

### Accessibility

- Icon-only buttons need an accessible name, including via hidden text or `aria-labelledby`
- Form controls need accessible names; prefer visible associated labels
- Verify keyboard operation; native controls generally need no custom key handlers
- `<button>` for actions, `<a>` or `<Link>` for navigation
- Provide meaningful alternatives for informative images and empty `alt` for decorative `<img>` elements
- Keep decorative icons out of the accessibility tree
- Announce important status changes when needed; avoid redundant live regions
- Check contrast, zoom and reflow, and cues beyond color alone
- Use semantic HTML before ARIA
- Headings should be hierarchical and main content should have a skip link
- Heading anchors should have `scroll-margin-top`

### Focus States

- Interactive elements need visible focus styles
- Check logical focus order and modal focus containment, dismissal, and restoration
- Never remove outlines without a clear replacement
- Use `:focus-visible` over `:focus` when possible
- Use `:focus-within` for compound controls

### Forms

- Inputs need `autocomplete` and meaningful `name`
- Use correct `type` and `inputmode`
- Never block paste
- Labels should be clickable
- Disable spellcheck on emails, codes, and usernames where appropriate
- Checkbox and radio labels should share a single hit target with the control
- Submit button stays enabled until request starts; spinner during request
- Errors should be inline and focus the first error on submit
- Placeholders end with an ellipsis and show example pattern

### Animation

- Honor `prefers-reduced-motion`
- Animate `transform` and `opacity` where possible
- Never use `transition: all`
- Set a correct `transform-origin`
- Animations should be interruptible

### Typography

- Use typographic ellipsis, not three dots
- Use curly quotes when the typography system supports them
- Use non-breaking spaces for locked units or brand tokens where needed
- Loading states end with ellipsis
- Use tabular numerals for aligned number columns
- Balance heading text when the stack supports it

### Content Handling

- Text containers must handle long content
- Check flex minimum sizing when content overflows; `min-width: 0` can allow shrinking
- Handle empty states gracefully
- Anticipate short, average, and very long user content

### Images

- Reserve image space with dimensions or a stable aspect ratio to prevent layout shifts
- Below-fold images should be lazy-loaded
- Above-fold critical images should be prioritized

### Performance

- Consider virtualization only for demonstrated rendering costs; account for keyboard navigation and find-in-page
- Avoid layout reads in render
- Batch DOM reads and writes
- Prefer cheap or uncontrolled inputs when possible
- Preconnect to important asset domains
- Preload critical fonts and use `font-display: swap`

### Navigation and State

- URL should reflect important UI state where appropriate
- Links should use real link elements
- Deep-link stateful UI where it materially improves usability
- Destructive actions need confirmation or undo

### Touch and Interaction

- Use `touch-action: manipulation`
- Set `-webkit-tap-highlight-color` intentionally
- Use `overscroll-behavior: contain` in modals and drawers
- During drag, disable text selection and inert dragged elements when needed
- Use `autoFocus` sparingly

### Safe Areas and Layout

- Full-bleed layouts should respect safe-area insets
- Avoid unwanted scrollbars
- Prefer flex or grid over JS measurement for layout

### Locale and i18n

- Dates and times should use `Intl.DateTimeFormat`
- Numbers and currency should use `Intl.NumberFormat`
- Detect language via browser or request signals, not IP

### Hydration Safety

- In React, verify editable controlled fields update correctly; distinguish intentionally read-only and uncontrolled fields
- Guard date and time rendering against hydration mismatch
- Use `suppressHydrationWarning` only where truly needed

### Hover and Interactive States

- Buttons and links need hover state
- Hover, active, and focus states should be more prominent than rest state

### Content and Copy

- Prefer active voice
- Use Title Case for headings and buttons when the product style supports it
- Use numerals for counts
- Prefer specific button labels
- Error messages should include the next step
- Use second person and concise phrasing

### Anti-patterns

- `user-scalable=no` or `maximum-scale=1`
- `onPaste` with `preventDefault`
- `transition: all`
- `outline: none` without a replacement
- click-driven navigation without a real link element
- clickable `<div>` or `<span>` instead of a button
- images causing unexpected layout shifts
- form inputs without labels
- icon buttons without accessible names
- hardcoded date or number formats
- `autoFocus` without clear justification

## Output Format

Lead with the most consequential findings. Give `file:line` or a visible component and state, the user impact, and a focused correction. Distinguish observed behavior from source inference and untested interactions. If none are found, say so once for the inspected scope; do not infer full accessibility compliance.
