---
name: saas-webapp-ui-patterns
description: 8 SaaS workspace patterns: modal vs drawer, kanban, data table, bulk actions, tooltip, inline edit, and onboarding checklists. Use for dashboards, CRMs, or admin UIs.
---

# SaaS & Web App UI Patterns (Overlay, Workspace & Onboarding Architecture)

Prevent the most common web app UX mistakes (using a blocking Modal when a Side Drawer or Inline Edit fits better, or dropping new users into a blank dashboard) by matching each SaaS interaction to its right workspace pattern.

## When to Use

- Building SaaS web apps, admin panels, CRMs, project management tools, or internal ops dashboards.
- Deciding between **Modal vs Side Drawer**, or implementing **Bulk Actions**, **Inline Edit**, **Kanban Board**, **Data Table**, **Tooltip**, and **Empty-State Onboarding (Setup Checklist & Product Tours)**.
- For **Sidebars**, use `desktop-navigation-patterns`. For **Command Palette (`Cmd+K`)**, use `ui-selection-controls`.

## 8 SaaS Workspace, Overlay & Onboarding Patterns

| No | Pattern | Core Role | When to Use | Technical Standard |
| :--- | :--- | :--- | :--- | :--- |
| 1 | **Modal** | Confirm important/destructive decisions | Risky or blocking choices that must be resolved first (e.g., *"Delete Draft?"*, permanent deletion) | Keyboard focus trap, `Esc` dismiss (unless critical in-flight job), red destructive CTA with explicit verb (never generic "OK") |
| 2 | **Side Drawer** | View/edit details without leaving the page | Inspecting table row details, activity logs, or long edit forms while keeping parent list visible | Right slide-over (`width: 400-560px`), sticky header & save footer, outside click / `Esc` close preserving table scroll position |
| 3 | **Kanban Board** | Move work across workflow stages | Sales pipelines, ticket statuses, or staged production (*To Do -> In Progress -> Done*) | Clean horizontal column scrolling, card count per column, drag-and-drop + accessible button/menu status move alternative |
| 4 | **Data Table** | Sort, filter, and compare structured rows | Orders, transactions, users, or inventory with many columns | Sticky header, right-aligned numeric columns with `tabular-nums`, clear sort controls, pagination/cursor (see `ui-pagination-patterns`) |
| 5 | **Bulk Actions** | Update many selected rows at once | Deleting, updating status, or exporting 5-100 selected rows in one click | Show floating/contextual action bar only when `>= 1` checkbox is active, show selected count (`3 selected`), include *Clear selection* |
| 6 | **Tooltip** | Explain icon-only actions on hover/focus | Icon-only toolbar buttons or abbreviated metrics needing brief labels | Max 1 short line, appear on `:hover` and `:focus-visible`, never put links or forms inside tooltips |
| 7 | **Inline Edit** | Edit short text directly in place | Renaming document titles, task names, tags, or quick notes without opening a modal/page | Click text -> input in place, `Enter` saves, `Esc` cancels, subtle saved confirmation |
| 8 | **Empty-State Onboarding** | Guide first-time users to their first real outcome | New workspaces with zero data instead of a blank screen or dead *"No data yet"* box | In-dashboard Setup Checklist (endowed first step + single highlighted `Next` CTA + progress counter) or lightweight guided tour |

## Pattern #8 Deep Dive: Empty-State Onboarding Checklist & Tour Libraries

Never drop a brand-new user into an empty dashboard with zero guidance. Build an **in-dashboard Setup Checklist** with 5 required parts:

1. **Outcome-oriented headline**: Name the result the user gets (e.g., *"Launch your first workspace in 3 minutes"*), not generic *"Getting Started"*.
2. **Progress counter**: Display `X of Y done` plus a slim progress bar.
3. **Pre-checked first step (*Endowed Progress*)**: Start at `1 of 4 done` (e.g., *"Create your account"* already checked) so users feel immediate momentum.
4. **Single highlighted `Next` step**: Visually emphasize only the next uncompleted step with one direct action CTA button (e.g., *"Connect store"* or *"Invite teammate"*).
5. **Dismissible & persisted state**: Provide a clear *Dismiss / Hide checklist* button and persist completion/dismissal state in the database (or `localStorage` for demos) so it never reappears annoyingly.

### Recommended Onboarding & Product Tour Libraries

| Tool / Library | Official Site | License | Best For & Guardrail |
| :--- | :--- | :--- | :--- |
| **Driver.js** | `https://driverjs.com` | **MIT** | **Recommended default**: ~5KB zero-dependency spotlight & step tours for modern web apps |
| **Shepherd.js** | `https://shepherdjs.dev` | **MIT** | Complex multi-step, multi-route guided tours with customizable Floating UI positioning |
| **Midone UI** | `https://midone-ui.com` | Commercial / UI Kit | Ready-made SaaS dashboard setup checklist and empty-state onboarding UI patterns |
| **Intro.js** | `https://introjs.com` | **AGPL-3.0 / Commercial** | Mature step-by-step tour library; **closed-source commercial SaaS must purchase a commercial license** (otherwise choose MIT **Driver.js** or **Shepherd.js**) |

## Quick Formula: Modal vs Side Drawer vs Inline Edit

1. **Editing 1 small field (title/status)?** Use **Inline Edit** (zero context switch).
2. **Viewing/editing multi-field details while referencing the table?** Use **Side Drawer**.
3. **Must pause the user to confirm a crucial/destructive choice?** Use **Modal**.

## Settings Screen in 4 Steps
A plain settings list becomes clear with four moves:
1. **Sections.** Nine rows in one list are hard to scan; group them under section titles.
2. **Values in the row.** Show the current value right in the row ("English"), so nobody opens Language just to check.
3. **Arrows mean navigation.** A chevron says "this row opens a screen"; without it, rows that navigate and rows that act look identical.
4. **Danger is not a screen.** Delete account is a risky action, not a destination: red, at the very bottom, no arrow. Same logic for Log out — an action, so no arrow; style it as an action, separated from navigation rows.

## Gotchas

- **Using Modals for long detail forms**: Narrow scrolling modals feel cramped and break list context. Move to a **Side Drawer** or full page.
- **Showing disabled bulk action bars permanently**: Clutters toolbars with dead controls. Reveal **Bulk Actions** contextually only when items are checked.
- **Relying on Tooltips on touch devices**: Phones/tablets lack hover. Show inline labels directly or move details into a Bottom Sheet.
- **Forcing an unskippable 10-step product tour on first login**: Users immediately click away. Keep tours to 3-5 steps with a visible `Skip` button, or use a self-paced Setup Checklist instead.
- **Ignoring Intro.js AGPL-3.0 license terms**: Shipping Intro.js in a proprietary commercial SaaS without a commercial license violates AGPL-3.0. Default to MIT-licensed **Driver.js** or **Shepherd.js**.
