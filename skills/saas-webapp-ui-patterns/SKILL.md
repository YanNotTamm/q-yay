---
name: saas-webapp-ui-patterns
description: Choose and implement the right SaaS and web application workspace patterns instead of misusing modals for everything. Use whenever the user asks to design or build a web app dashboard, admin panel, CRM, workspace, or mentions modal vs side drawer, bulk actions, inline edit, kanban board, data table, or icon tooltips.
---

# SaaS & Web App UI Patterns (Overlay & Workspace Architecture)

Prevent the most common web app UX mistake (using a blocking Modal when a Side Drawer or Inline Edit fits better) by matching each SaaS interaction to its right workspace pattern.

## When to Use

- Building SaaS web apps, admin panels, CRMs, project management tools, or internal ops dashboards.
- Deciding between **Modal vs Side Drawer**, or implementing **Bulk Actions**, **Inline Edit**, **Kanban Board**, **Data Table**, and **Tooltip**.
- For **Sidebars**, use `desktop-navigation-patterns`. For **Command Palette (`Cmd+K`)**, use `ui-selection-controls`.

## 7 SaaS Workspace & Overlay Patterns

| No | Pattern | Core Role | When to Use | Technical Standard |
| :--- | :--- | :--- | :--- | :--- |
| 1 | **Modal** | Confirm important/destructive decisions | Risky or blocking choices that must be resolved first (e.g., *"Delete Draft?"*, permanent deletion) | Keyboard focus trap, `Esc` dismiss (unless critical in-flight job), red destructive CTA with explicit verb (never generic "OK") |
| 2 | **Side Drawer** | View/edit details without leaving the page | Inspecting table row details, activity logs, or long edit forms while keeping parent list visible | Right slide-over (`width: 400-560px`), sticky header & save footer, outside click / `Esc` close preserving table scroll position |
| 3 | **Kanban Board** | Move work across workflow stages | Sales pipelines, ticket statuses, or staged production (*To Do -> In Progress -> Done*) | Clean horizontal column scrolling, card count per column, drag-and-drop + accessible button/menu status move alternative |
| 4 | **Data Table** | Sort, filter, and compare structured rows | Orders, transactions, users, or inventory with many columns | Sticky header, right-aligned numeric columns with `tabular-nums`, clear sort controls, pagination/cursor (see `ui-pagination-patterns`) |
| 5 | **Bulk Actions** | Update many selected rows at once | Deleting, updating status, or exporting 5-100 selected rows in one click | Show floating/contextual action bar only when `>= 1` checkbox is active, show selected count (`3 selected`), include *Clear selection* |
| 6 | **Tooltip** | Explain icon-only actions on hover/focus | Icon-only toolbar buttons or abbreviated metrics needing brief labels | Max 1 short line, appear on `:hover` and `:focus-visible`, never put links or forms inside tooltips |
| 7 | **Inline Edit** | Edit short text directly in place | Renaming document titles, task names, tags, or quick notes without opening a modal/page | Click text -> input in place, `Enter` saves, `Esc` cancels, subtle saved confirmation |

## Quick Formula: Modal vs Side Drawer vs Inline Edit

1. **Editing 1 small field (title/status)?** Use **Inline Edit** (zero context switch).
2. **Viewing/editing multi-field details while referencing the table?** Use **Side Drawer**.
3. **Must pause the user to confirm a crucial/destructive choice?** Use **Modal**.

## Gotchas

- **Using Modals for long detail forms**: Narrow scrolling modals feel cramped and break list context. Move to a **Side Drawer** or full page.
- **Showing disabled bulk action bars permanently**: Clutters toolbars with dead controls. Reveal **Bulk Actions** contextually only when items are checked.
- **Relying on Tooltips on touch devices**: Phones/tablets lack hover. Show inline labels directly or move details into a Bottom Sheet.
