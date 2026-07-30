---
name: web-design-guidelines
description: Use ONLY when the user explicitly asks to review UI, accessibility, design, UX, or web-interface best practices
metadata:
  author: vercel
  version: "1.1.0"
  argument-hint: <file-or-pattern>
---

# Web Interface Guidelines

Review files for compliance with Web Interface Guidelines.

## How It Works

1. Read the specified files, or prompt the user for files or patterns.
2. Apply only rules relevant to the requested audit and inspected UI surface; do not expand a targeted review into a redesign or general performance project.
3. Output findings in terse `file:line` format.

## Rules (Embedded Local Spec)

### Accessibility

- Icon-only buttons need `aria-label`
- Form controls need `<label>` or `aria-label`
- Interactive elements need keyboard handlers
- `<button>` for actions, `<a>` or `<Link>` for navigation
- Images need `alt`
- Decorative icons need `aria-hidden="true"`
- Async updates need `aria-live="polite"`
- Use semantic HTML before ARIA
- Headings should be hierarchical and main content should have a skip link
- Heading anchors should have `scroll-margin-top`

### Focus States

- Interactive elements need visible focus styles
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
- Flex children need `min-w-0` to allow truncation
- Handle empty states gracefully
- Anticipate short, average, and very long user content

### Images

- `<img>` needs explicit `width` and `height`
- Below-fold images should be lazy-loaded
- Above-fold critical images should be prioritized

### Performance

- Large lists should be virtualized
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

- Inputs with `value` need `onChange`, or use `defaultValue`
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
- images without dimensions
- large arrays rendered without virtualization
- form inputs without labels
- icon buttons without `aria-label`
- hardcoded date or number formats
- `autoFocus` without clear justification

## Output Format

Group by file. Use `file:line` format. State issue plus location. Skip explanation unless the fix is non-obvious. If a file is clean, say `pass`.
