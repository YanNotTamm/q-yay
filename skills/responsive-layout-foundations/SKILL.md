---
name: responsive-layout-foundations
description: Enforce rock-solid responsive web layout foundations so pages render cleanly on phones, tablets, and wide monitors without forced zooming or horizontal overflow. Use whenever building any new web page, fixing mobile layout overflow, setting up responsive grids/navigation, or writing media queries, container queries, and fluid typography.
---

# Responsive Layout Foundations (Viewport to Container Queries)

Build responsive pages from one unified codebase where no element exceeds its viewport or container width, layering modern CSS layout primitives on top of three non-negotiable foundations.

## When to Use

- Building any new HTML/CSS/React page to render cleanly across phones (`375px-390px`), tablets, and wide desktops.
- Fixing clipped mobile views, forced zoom/tiny text, or unintended horizontal scrolling.
- Baseline foundation before layering `mobile-app-feel-ui` or `premium-web-effects`.

## Layer 1: 3 Mandatory Foundations (Anti-Overflow)

1. **Viewport Meta Tag**:
   - Always include in `<head>`: `<meta name="viewport" content="width=device-width, initial-scale=1">`
   - Without it, mobile browsers fake a `~980px` viewport and shrink the page. `initial-scale=1` preserves 1:1 scaling in portrait and landscape.
2. **Fluid Container + `border-box`**:
   - Set `*, *::before, *::after { box-sizing: border-box; }` so padding and borders never push elements beyond `100%`.
   - Never hardcode fixed widths (`width: 1200px`). Use:
     `width: 100%; max-width: 1200px; margin-inline: auto; padding-inline: clamp(1rem, 4vw, 2rem);`
3. **Responsive Media**:
   - Apply globally: `img, picture, video, canvas, svg { display: block; max-width: 100%; height: auto; }`
   - For uniform cards, pair `aspect-ratio` + `object-fit: cover` to avoid distortion and prevent *Cumulative Layout Shift (CLS)*.

## Layer 2: Modern Responsive Architecture

| Layer | CSS Technique | When to Use | Ready-to-Use Pattern |
| :--- | :--- | :--- | :--- |
| **Macro Layout (Screen)** | Mobile-First `@media (min-width: ...)` | Switching full page structure (hamburger drawer -> top navbar; 1-column -> sidebar + content) | Default CSS for mobile; expand at `640px`, `768px`, `1024px`, `1280px` where content warrants |
| **Intrinsic Grid** | `auto-fit` + `minmax(min(...))` | Card grids that adapt column count with minimal breakpoints | `grid-template-columns: repeat(auto-fit, minmax(min(280px, 100%), 1fr));` |
| **Micro Layout (Component)** | Container Queries (`@container`) | Reusable components (product cards, widgets) adapting to parent container width (sidebar vs main), not screen width | Parent: `container-type: inline-size;` then `@container (min-width: 420px) { .card { display: flex; } }` |
| **Fluid Typography** | `clamp(min, preferred, max)` | Smoothly scaling headings/spacing without abrupt breakpoint jumps | `font-size: clamp(1.75rem, 1.2rem + 2.5vw, 3rem);` (keep `rem` in the preferred term to preserve 200% zoom per WCAG 1.4.4) |
| **Device & Preference** | Capability & User Queries | Separating touch vs pointer and honoring accessibility preferences | `@media (hover: hover) and (pointer: fine)` for hover effects; `@media (prefers-reduced-motion: reduce)` for heavy motion |

## Verification Workflow

1. **Verify foundations**: Confirm `<meta name="viewport">`, `box-sizing: border-box`, `max-width` containers, and `max-width: 100%` media.
2. **Test 3 critical widths**: Inspect `375px` (small phone), `768px` (tablet), and `1440px` (wide desktop).
3. **Assert zero horizontal overflow**: Verify `document.documentElement.scrollWidth <= window.innerWidth` at every breakpoint.
4. **Verify 200% zoom**: Confirm text stays readable with zero overlap at 200% browser zoom.

## Gotchas

- **Blocking user zoom in meta viewport**: Never add `user-scalable=no` or `maximum-scale=1` — it breaks accessibility for low-vision users.
- **Flex/Grid children overflowing right edge**: Flex/Grid items default to `min-width: auto`. Add `min-width: 0` on children containing long text, URLs, or code blocks so they wrap cleanly.
- **Masking overflow with `overflow-x: hidden` on `body`**: Breaks `position: sticky`. Use `overflow-x: clip` as a safety net while still fixing the overflowing element.
- **Wide data tables on phones**: Wrap tables in `<div style="overflow-x: auto">` so only the table scrolls horizontally, or switch to stacked cards on mobile.
