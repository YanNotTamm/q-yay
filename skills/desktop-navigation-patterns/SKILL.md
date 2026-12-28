---
name: desktop-navigation-patterns
description: Choose and structure the right desktop web navigation architecture based on user intent (working vs browsing), menu depth, and screen focus. Use whenever the user asks to design desktop navigation, choose between sidebar and top nav, build a mega menu, breadcrumb trail, master-detail split view, collapsible sidebar, or architect navigation for a SaaS app, dashboard, LMS, e-commerce site, or company profile.
---

# Desktop Navigation Patterns

Pick desktop navigation by asking one question first: "What did the user come here to do?" Match the pattern to task mode (working vs browsing) instead of copying a popular app blindly.

## When to Use

- Architecting primary navigation for desktop web apps (SaaS, admin dashboards, LMS, internal portals, e-commerce, docs, company sites).
- Choosing between **Sidebar** vs **Top Nav** or combining secondary patterns like **Breadcrumb** and **Command Palette**.
- For mobile (`< 768px`), pair with `mobile-app-feel-ui` (Bottom Nav / Drawer) and `responsive-layout-foundations`.

## 7 Desktop Navigation Patterns

| No | Pattern | When to Use | UX Rationale & Examples |
| :--- | :--- | :--- | :--- |
| 1 | **Sidebar** | Work apps with many sections/modules on wide screens | Keeps navigation permanently visible with zero extra clicks (*Notion, Linear, Admin Dashboards, LMS*) |
| 2 | **Top Nav** | Few top-level links (4-6 items) where content needs full width | Visitors mostly browse rather than operate complex tools (*Apple, Medium, E-commerce, Company Sites*) |
| 3 | **Mega Menu** | Large catalogs with dozens to hundreds of categories scannable in one open | Shows grouped subcategories in one hover/click panel without deep drilling (*Large E-commerce, News Portals*) |
| 4 | **Breadcrumb** | Deeply nested page hierarchies (> 2 levels) showing current location & jump-back | Prevents disorientation in detail pages, folders, or course modules (*Docs, File Managers, Product Pages*) |
| 5 | **Command Palette** | Apps with power users who type faster than they click | `Cmd+K` / `Ctrl+K` jumps straight to pages or actions (see `ui-selection-controls`) |
| 6 | **Master-Detail** | Reviewing many items sequentially without losing list context | Left pane shows list, right pane displays active item (*Email, Chat, Ticket Inbox, Order History*) |
| 7 | **Collapsible Sidebar** | Work apps needing focus mode for reading, writing, or wide canvases | Collapses to a compact icon rail (with hover tooltips) to maximize content width |

## 8 Sidebar Menu Styles (When Using Sidebar)

| No | Style | Visual Behavior | Best Fit |
| :--- | :--- | :--- | :--- |
| 1 | **Overlay** | Drawer slides over content with dark backdrop | Simple mobile drawers or temporary menus on narrow viewports |
| 2 | **Push** | Sidebar shifts main content sideways | When main page must stay visible while menu opens |
| 3 | **Reveal** | Main content recedes slightly to unveil menu behind it | Modern apps aiming for high-craft polish |
| 4 | **Icon Rail** | Narrow permanent left column of icons | Work apps needing persistent nav with minimal width cost |
| 5 | **Expanding Rail** | Starts as icon rail; labels appear on hover or toggle | Dashboards balancing workspace area with label clarity |
| 6 | **Accordion** | Submenus expand inline vertically inside groups | Medium category trees staying comfortable in 1 column |
| 7 | **Two-Level** | Left rail for primary modules, adjacent column for module pages | Large SaaS, LMS, or admin dashboards with many grouped pages |
| 8 | **Floating** | Detached panel with outer margin, corner radius, and soft shadow | Modern workspaces wanting a light, airy feel |

## Quick Selection Flow

1. **Identify primary user mode**:
   - **Browsing / exploration / reading** (company sites, storefronts, media) -> start with **Top Nav** (+ **Mega Menu** if categories are extensive).
   - **Working / managing data / structured learning** (SaaS, dashboards, LMS) -> start with **Sidebar** (+ **Collapsible Sidebar** when focus mode helps).
2. **Add supporting patterns as needed**:
   - Add **Breadcrumb** when hierarchy depth `>= 3` levels.
   - Add **Master-Detail** for high-frequency list-and-inspect views (inbox, tickets, logs).
   - Add **Command Palette (`Cmd+K`)** for daily-use power apps.
3. **Validate consistency & accessibility**:
   - Mark active nav item with `aria-current="page"`.
   - On **Collapsible Sidebars**, give toggles and collapsed icons `aria-label` plus tooltips.
   - Keep **Top Nav** on a single line at `1024px-1280px` without wrapping to 2 rows.

## Gotchas

- **Forcing a Sidebar on landing pages or company sites**: Wastes screen width for 4-5 links. Use **Top Nav**.
- **Stuffing 10+ links in Top Nav**: Crowds and wraps the navbar. Move to a **Sidebar** or group under a **Mega Menu**.
- **Mega Menu flashing open on accidental hover**: Add a hover-intent delay (`~150ms`) or require click triggers.
- **Forcing side-by-side Master-Detail on mobile**: Below `768px`, switch to stacked views (list click opens detail view with a back button).
