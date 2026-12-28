---
name: draggable-dashboard-grid
description: Build customizable modular dashboard grids where users drag widgets from a sidebar palette or rearrange cards while neighboring widgets spring smoothly out of the way and snap cleanly into grid slots. Use whenever the user asks for a draggable dashboard, customizable widget layout, snap-to-grid bento cards, FLIP reflow animations, or modular workspace views in vanilla HTML/CSS/JS or React.
---

# Draggable Snap-to-Grid Dashboard

Let users build their own dashboard view by dragging modular widgets into a responsive CSS Grid where neighboring cards smoothly spring aside (FLIP animation) and snap neatly into slots.

## When to Use

- Modular dashboards customizable by users (teacher, admin, analytics, personal workspace, or interactive bento grids).
- Drag-and-drop widget interactions with smooth spring reflow and snap-to-grid placement.
- Skip for static reports that users never rearrange.

## Core Component Architecture

| Component | Role | Technical Standard |
| :--- | :--- | :--- |
| **Responsive Grid Canvas** | Primary container for cards/widgets | CSS Grid (`display: grid; grid-template-columns: repeat(12, minmax(0, 1fr)); gap: 16px;`) with column spans per widget (`col-span-4`, `col-span-6`, `col-span-12`) |
| **Widget Palette / Dock** | Side panel listing draggable widgets | Sidebar/drawer with lightweight preview cards; dragging onto canvas spawns a widget instance (disable/mark unique widgets already placed) |
| **Pointer Drag Engine** | Unified mouse & touch dragging | Pointer Events (`pointerdown`, `pointermove`, `pointerup`, `setPointerCapture`) on drag handles; lift a floating clone (`position: fixed`, `scale(1.03)`, elevated shadow) |
| **FLIP Spring Reflow** | Smoothly moves sibling widgets out of the way | Capture `getBoundingClientRect()` of all siblings (**First**), move placeholder to target (**Last**), compute `dx/dy` and apply `transform: translate(dx, dy)` without transition (**Invert**), animate to `translate(0, 0)` with `cubic-bezier(0.22, 1.2, 0.36, 1)` (**Play**) |
| **Snap Placeholder (Ghost)** | Shows exact drop slot | Dashed slot (`border: 2px dashed`) matching dragged widget dimensions so drop target stays unambiguous before release |
| **Layout Persistence & Controls** | Saves user arrangement and prevents accidental drags | Persist ordered widget array (`[{ id, type, colSpan }]`) to `localStorage` or API; provide **Customize / Done** lock toggle and **Reset Default** |

## Implementation Workflow

1. **Define layout schema**: Store active widgets as a clean state array (`id`, `type`, `colSpan`, `rowSpan`) as the single source of truth.
2. **Build CSS Grid + explicit drag handle**: Put a grip handle (`::` / `grip`) in each widget header so internal buttons, links, and inputs remain clickable without triggering drag.
3. **Trigger FLIP reflow on target hover**: When the pointer crosses a sibling widget's midpoint, run FLIP so neighbors glide aside instead of jumping abruptly.
4. **Snap cleanly on `pointerup`**: Animate the floating card to the ghost placeholder coordinates, clear floating styles, and persist new state.
5. **Add safe edit controls & keyboard support**: Provide **Edit Layout** toggle (for production dashboards), **Remove/Hide widget**, **Reset Layout**, and keyboard reorder (`ArrowUp/Down/Left/Right` + `Space`).

## Gotchas

- **Mobile scrolling blocked when touching widgets**: Apply `touch-action: none` strictly on the **drag handle**, never the whole widget card.
- **Accidental text selection while dragging**: Add `user-select: none` on `body` during `.is-dragging` and remove it on `pointerup`.
- **FLIP broken by competing CSS `transform` transitions**: Disable card hover transforms while `.is-dragging` is active so they do not clash with FLIP calculations.
- **Palette drag stuck if dropped outside grid**: If drop lands outside the grid bounding box, animate back or cancel cleanly with no leftover ghost placeholder.
- **Broken layout on narrow mobile screens**: Below `768px`, collapse to a 1-column stack (`grid-template-columns: 1fr`) and prefer up/down reorder buttons over cramped 2D dragging.
