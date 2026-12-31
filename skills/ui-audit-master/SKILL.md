---
name: ui-audit-master
description: Full 6-section UI audit checklist (hierarchy, spacing/type/color, component states, flows/trust, mobile & TV dashboards, system governance). Use for comprehensive UI audits.
---

# UI Audit Master (6-Section Comprehensive Audit)

Master checklist combining Q-Yay's UI/UX rules (`anti-slop-ui`, `ui-color-and-spacing`, `ux-handoff-checklist`, `design-system-governance`, `file-upload-ux`, `mobile-app-feel-ui`, `perceived-performance-ux`, and `interactive-login-auth-ui`) plus **TV / big-screen dashboard** ergonomics.

## How to Run the Audit (No Code Edits Yet)

1. Mark every item **`Pass` / `Fail` / `N/A`** per screen with concrete screen evidence (screenshot, measured `px`, contrast ratio, or file/element name).
2. **Prioritize fixes**: (1) Task blockers -> (2) Trust, dark patterns & errors -> (3) Visual polish.
3. Present a **module-by-module fix blueprint** and wait for user approval before editing code.
4. **Zero vague advice**: Never write *"make it look nicer"* without naming the exact violated rule and screen evidence.

## A. Hierarchy & Decisions

- [ ] One primary CTA per screen, highest contrast and size; passes the **Blur Test** (`anti-slop-ui`).
- [ ] Hero info visible within **3 seconds**; 3-size type scale (`heading ~1.5x body`).
- [ ] **Hick's Law**: top ~3 common choices visible first, rest under *View all*.
- [ ] Single-select thresholds: `<= 5` radio/segmented upfront, `6-15` select, `> 15` searchable combobox.
- [ ] Conscious defaults: pre-selected radios/dropdowns reviewed for bias; top option != auto-selected default.
- [ ] Zero competing equal-weight primary buttons; destructive actions separated far from primary CTA.

## B. Spacing, Grid, Typography & Color

- [ ] `8px` main spacing (`4px` micro), `between-group >= 2x inside-group`, heading top > bottom margin.
- [ ] 12-column desktop grid + separate mobile grid (`16/24px` gutters); viewport meta, fluid `max-width`, `img { max-width: 100% }`, `box-sizing: border-box`.
- [ ] `line-height`: `1.5x` body, `1.1-1.25x` headings; left-aligned copy; `45-75ch` width; 1 font, max 2 weights.
- [ ] Semantic color: 2 base colors + 1 small accent; no pure `#000000` body text; brand red distinct from error; strong light/dark contrast.
- [ ] Concentric corner radius: `R_inner = R_outer - padding`.
- [ ] Single icon family, optically aligned, `48px` mobile tap target, labeled primary navigation.

## C. Components & States

- [ ] Variants defined as component properties; consistent component names and action verbs across screens.
- [ ] Inputs cover 5 states (`default/focus/filled/error/disabled`), persistent labels (never placeholder-only), mark `(Optional)` only, numeric `DD/MM/YYYY` birthdate.
- [ ] 3-state checkbox (`unchecked/checked/indeterminate`); toggle strictly for instant-apply settings.
- [ ] Modals `500-600px` desktop only for blocking choices; checkout modals ignore outside click; bottom sheets on mobile.
- [ ] Toast (transient) vs Banner (persistent) vs Modal (blocking); Tooltip (hover) vs Popover (click).
- [ ] Empty states explain status + next step; human-language errors state problem + cause + fix.
- [ ] Submit never silently disabled without explaining missing requirements.
- [ ] Badges != chips; breadcrumbs only for deep hierarchy; `...` menu not used for 1-2 actions; numeric input paired with precise sliders/steppers.
- [ ] Safe image aspect ratios/crops and locked proportional logos.

## D. Flows, Waiting & Trust

- [ ] Peak-End progress curves (never stuck at `99%`); skeleton for content shapes, spinner for brief unknowns.
- [ ] File uploads follow `file-upload-ux`: welcoming drop zone, `%` + ETA, in-place Retry/Cancel, independent queue, thumbnails, pre-upload validation.
- [ ] Irreversible actions use strong confirmation / swipe-to-confirm (+ WCAG tap/hold alternative); reversible actions use tap + Undo.
- [ ] OTP: auto-advance, backspace retreat, full paste, numeric keyboard, autocomplete, never re-displayed on success.
- [ ] Anti-dark-pattern checkout: zero pre-checked add-ons, honest total upfront, equal-friction decline, no instant second-1 promo pop-up.
- [ ] Post-submit waiting *journey* designed: honest status, ETA, notifications, context-carrying support shortcut.
- [ ] Pagination for search/compare; infinite scroll for passive feeds; helpful recent searches with clear button.

## E. Mobile & Big-Screen / TV Dashboards

- [ ] Thumb zone: primary CTA in bottom third on phones, targets `>= 44px` (`48px` icon taps), comfortable one-handed use.
- [ ] `150-300ms ease-out` micro-interactions strictly for state changes; honors `prefers-reduced-motion`.
- [ ] **TV / Big-Screen Dashboards**: body text **`>= 14px`**, key labels **`>= 18px`**, bottom panel padding **`>= 20px`**, panel height hugs content (zero clipping), high-contrast pills/icons; verify screenshots of every slide at **`1920x1080`**.
- [ ] Verified at mobile (`375px-390px`) and desktop (`1280px+`) with zero horizontal overflow, clipping, or overlapping buttons.

## F. System & Governance

- [ ] Shared tokens reused everywhere (no dozen near-duplicate blues/grays).
- [ ] Component library built around top primitives; page-pattern templates exist; docs stay synced with code.
- [ ] Cross-page consistency audited (not isolated components only).
- [ ] Usability test plan: **5 users per distinct role -> fix -> 5 fresh users**.
- [ ] Codebase handoff map available (`codegraph-local-indexing` Part B).

## Required Audit Output Format

1. **Top 5 findings** ranked by user impact.
2. **Section A-F table** (`Pass` / `Fail` / `N/A` + concrete evidence).
3. **Prioritized fix list** with module-by-module blueprint.
4. **Copy-paste fix prompt** per module awaiting owner approval.

## G. Failure & Recovery

Audit the path *after* failure, not only the happy path. Test in staging: go offline, trigger the load/action, reconnect, retry.

- [ ] Every "Coba Lagi" (Retry) actually recovers **content and styling** — a component that reappears unstyled (its CSS left behind after a failed dynamic import) is a Fail, not a pass.
- [ ] Lazy-loaded routes/components survive a dropped connection: first load fails gracefully, retry after reconnect succeeds without a full page reload where the platform supports it (e.g. Vite 8.4 re-fetches CSS on dynamic-import retry in supporting browsers).
- [ ] Failure message states three things: what happened, the next step, and whether user data is safe ("Periksa koneksi, lalu muat ulang halaman. Datamu tetap tersimpan.").
- [ ] No dead-end errors: every failure screen offers retry, reload, or a way back — never a bare error code.
