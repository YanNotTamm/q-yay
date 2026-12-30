---
name: ui-selection-controls
description: Pick among 8 controls (segmented control, select, combobox, multi-select, autocomplete, action/context menu, Cmd+K). Use instead of defaulting to gray dropdowns.
---

# UI Selection Controls & Action Menus

Stop defaulting to a generic gray `<select>` box whenever a user says "make a dropdown". Match the control to option count and whether the user is picking a value or triggering an action.

## Quick Selection Formula

- **2-5 mutually exclusive options** -> **show all upfront** with a **Segmented Control** (do not hide behind a click).
- **5-15 options (pick 1 value)** -> use **Select**.
- **> 15 options (long list)** -> **let users type** with a **Combobox** or **Autocomplete**.
- **Triggering commands/actions (not picking form values)** -> use an **Action Menu (`...`)**, **Context Menu**, or **Command Palette (`Cmd+K` / `Ctrl+K`)**.

## 8 Selection & Action Components

| No | Component | Core Function | When to Use | Accessibility & Interaction Standard |
| :--- | :--- | :--- | :--- | :--- |
| 1 | **Select** | Pick 1 option from a short closed list | 5-15 fixed options (category, payment method, timezone) | Native `<select>` (lightweight) or custom `role="listbox"` with `ArrowUp/Down`, `Enter`, `Escape` |
| 2 | **Combobox** | Type to filter a long list and select a valid option | > 15 options (cities/states, countries, product catalog) | `role="combobox"` + `aria-expanded` + *"No results found"* empty state |
| 3 | **Multi-select** | Pick multiple items shown as chips/tags | Tag filters, recipients, multiple categories | Each chip has its own `x` button; `Backspace` on empty input removes last chip |
| 4 | **Autocomplete** | Dynamic suggestions appear while typing (free-text/async) | Address lookup, catalog search, API user lookup | Debounce `200-300ms`, lightweight loading/empty state, highlight matching substrings |
| 5 | **Segmented Control** | 2-5 mutually exclusive options all visible side by side | View switch (*List / Grid*), period (*Daily / Weekly / Monthly*), theme | Smooth sliding active pill; support `role="radiogroup"` or keyboard tabs |
| 6 | **Menu (Action Menu)** | Action list behind a three-dot (`...`) or action button | Per-row secondary actions (*Edit, Duplicate, Delete*) | `role="menu"` & `role="menuitem"`, separate destructive actions (red) below a divider at the bottom |
| 7 | **Context Menu** | Contextual menu on right-click (or mobile *long-press*) | Workspaces, file managers, canvases, advanced tables | Auto-clamp position inside viewport so menu never clips off right/bottom edges |
| 8 | **Command Palette** | Keyboard-first search & execution hub for all routes/actions | Productivity apps, admin dashboards, developer tools | Open with `Cmd+K` / `Ctrl+K` + visible header trigger, fuzzy search, right-aligned shortcut hints |

## Implementation Workflow

1. **Separate "Pick Value" vs "Run Action"**: Form data inputs come from groups 1-5; direct commands come from groups 6-8.
2. **Count options**: Apply the formula (`< 5` show all, `5-15` Select, `> 15` Combobox/Autocomplete).
3. **Ensure keyboard & mobile ergonomics**:
   - Keyboard: `ArrowUp/Down` moves highlight, `Enter` selects, `Escape` closes, outside click dismisses.
   - Mobile: render long `Select`, `Combobox`, or `Action Menu` lists as a **Bottom Sheet** (aligned with `mobile-app-feel-ui`).

## Context Menu UX Blueprint (5 Rules)

Right-click / context menus are small surfaces with strict ergonomics:

1. **Measure viewport space before opening (auto-flip)**: Never let a menu clip past screen edges. Near the bottom or right edge, flip opening upward or leftward, and flip submenus to the opposite side automatically.
2. **Group actions by intent**: Separate groups with subtle dividers (general actions -> edit actions -> **isolated `Delete` at the bottom in danger red**), keeping destructive choices far from frequent clicks.
3. **Safe triangle for submenus**: When moving the pointer diagonally toward a submenu, keep a forgiving triangular hover corridor plus a brief close delay so the submenu does not snap shut prematurely.
4. **Full keyboard navigation**: `ArrowUp`/`ArrowDown` move focus, `ArrowRight` opens submenu, `ArrowLeft` closes submenu, `Enter` executes, `Esc` closes and **restores focus to the trigger element**, and letter keys jump to matching actions (e.g., `D` for *Duplicate*).
5. **Mobile equivalent (long press -> Bottom Sheet)**: Phones have no right-click. Trigger a **Bottom Sheet** on long press with the same actions, `>= 48px` touch targets, danger action separated at the bottom, and swipe/backdrop dismiss.

Additional hygiene: never use a kebab (`...`) menu for only 1-2 actions (display them directly), use consistent action verbs with icons + visible text labels, and never hide a primary action solely inside a context menu.

## Gotchas

- **Hiding 2-3 options inside a Dropdown**: Forces 2 clicks for choices readable at a glance. Use a **Segmented Control**.
- **100+ items with no search input**: Forces endless scrolling in `<select>`. Switch to a searchable **Combobox**.
- **Using `<select>` for actions (Edit/Delete)**: Breaks screen-reader semantics and UX. Use an **Action Menu (`...`)**.
- **Hijacking right-click globally for Context Menu**: Restrict `oncontextmenu` strictly to target items (files/cards) so native browser context menus still work on normal text.
