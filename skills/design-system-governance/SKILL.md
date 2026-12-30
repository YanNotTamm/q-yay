---
name: design-system-governance
description: Build and govern scalable design systems (tokens, 45-75ch copy, component variants/states, toast vs banner vs modal, form defaults, docs). Use for UI libraries or consistency.
---

# Design System & Component Governance

A component library is only one-third of a design system; shared **rules, tokens, and state contracts** make up the rest. Build iteratively from the most-used primitives (`Button`, `Input`, `Card`) rather than waiting for a "complete" system.

## 1. Foundations (Supplement to `ui-color-and-spacing`)

- **Readable copy width & alignment**: Cap body text at **`45-75` characters per line** (`max-w-[65ch]`). Left-align UI text; avoid justified text (creates uneven word gaps).
- **Heading & media spacing**: Keep **top space above headings greater than bottom space** so headings attach visually to the content they introduce. Keep `image -> headline` gap larger than `headline -> body`.
- **Fixed buttons vs flexible table rows**: Lock button heights on the 8pt scale (`40px` / `48px`), but **never lock table row heights** so wrapped multi-line content never clips.
- **Avoid pure `#000000` body text**: Use a very dark neutral (e.g., `#0f172a` / `#18181b`) for calmer reading comfort; photo overlays can use a dark brand tint instead of pure black.
- **Optical icon rules**: One icon family across the product; `24px` icon box holds a `~18px` vector with breathing room and a **`48px` mobile tap area**. Optically adjust padding on icon+label buttons (`icon-side padding = normal padding - gap`).

## 2. Component States & Pattern Distinctions

| Topic | Mandatory Rule |
| :--- | :--- |
| **Variants as Properties** | Define `Button` (primary / outline / text / sizes) as **one component with props**, never detached duplicate copies |
| **5 Input States** | Cover `default`, `focus`, `filled`, `error`, and `disabled` (plus `hover` on desktop) |
| **3-State Checkbox** | Support `unchecked`, `checked`, and `indeterminate` (partial selection) |
| **Toast vs Banner vs Modal** | **Toast** = brief transient news; **Banner** = persistent page-level state; **Modal** = blocking decision required now |
| **Tooltip vs Popover** | **Tooltip** = brief hover explanation; **Popover** = click-triggered interactive content |
| **Modal Boundaries** | Cap desktop modals at **`500-600px`** width; **never** close checkout/form modals on outside backdrop click (risk of losing data) |
| **Disabled Submit Buttons** | Avoid silently disabling `Submit` when users cannot tell why; keep it clickable to reveal specific missing fields, or show exact unmet requirements upfront |
| **Toggle vs Checkbox** | **Toggle** = instant-apply setting; **Checkbox** = choice saved on form submit |
| **Badge vs Chip** | Distinguish numeric notification **badges** from category **chips** in color, placement, and meaning |
| **Kebab (`...`) Menus & Precision Inputs** | Never hide 1-2 actions inside a `...` menu (show them directly). Pair long-range sliders/steppers with an editable numeric input when precision matters |
| **Consistent Action Verbs** | Pick one label per action across the entire app (e.g., never alternate between *Continue*, *Next*, and *Proceed* for the same flow) |
| **Image Ratios & Logos** | Match image aspect ratio to context (wide for detail, square for thumbnails) with safe crop; always lock logo aspect ratio |

## 3. Form, Checkout & Product Attention Rules

- **Long registration forms**: Use progressive disclosure / multi-step flows rather than one intimidating wall of inputs.
- **Derived autofill**: Let one field prefill related fields (e.g., postal code -> city/province) while keeping them editable.
- **Top option != pre-selected default**: Sorting the most relevant option first helps scanning; pre-selecting it decides for the user. Verify pre-filled dropdowns consciously to prevent silent data errors.
- **Dropdown vs free text**: Use dropdowns only for standardized data; let users type free text when answers vary.
- **Birthdate input**: Prefer numeric **`DD/MM/YYYY`** input over a calendar picker for distant past dates.
- **High-security PIN keypads**: Banking/vault apps may randomize keypad digit order to deter shoulder-surfing/smudge patterns.
- **Attention ethics**: Never fire promo pop-ups on second 1 of a session; deliver value first. Place frequent mobile actions (like Search) in thumb-reachable bottom tabs, and always label navigation icons.

## 4. Governance & Consistency

1. **Page-pattern templates**: Standardize common layouts (list, detail, settings, checkout) so new pages never start from zero.
2. **Auto-synced documentation**: Generate token/component docs from code whenever possible so docs never drift stale.
3. **Audit across pages, not only components**: Two screens using the same components still look inconsistent if spacing, hierarchy, and page patterns diverge.

## Gotchas

- **Building fancy rare components first**: Start with `Button`, `Input`, `Card`, `Badge`, and `Modal` before charts or niche widgets.
- **Swapping action verbs mid-flow**: Calling the same button *Save* on step 1, *Confirm* on step 2, and *Done* on step 3 erodes trust.
