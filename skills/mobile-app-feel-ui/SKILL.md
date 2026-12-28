---
name: mobile-app-feel-ui
description: Design and build mobile-first web interfaces that feel like native apps instead of long desktop web pages. Use whenever the user asks to build or improve a mobile web app, PWA, mobile UI, responsive phone layout, or mentions app-like interactions such as bottom sheet, bottom navigation, scroll snap, swipe to dismiss, pull to refresh, skeleton loading, floating action button (FAB), sticky header, toast, mobile stepper, speed dial, or hub-and-spoke launcher.
---

# Mobile App-Feel UI

Turn standard responsive web pages into native-feeling mobile experiences using explicit mobile interaction patterns instead of generic stacked CSS.

## When to Use

- Web apps, catalogs, storefronts, dashboards, or PWAs used primarily on phones.
- Mobile views that feel like "long desktop pages" and need native app ergonomics.
- Any mention of bottom sheet, bottom navigation, scroll snap, swipe to dismiss, pull to refresh, skeleton loading, floating action button (FAB), sticky header, toast, stepper, speed dial, or hub-and-spoke.
- Skip for desktop-only apps (e.g., complex IDEs, wide spreadsheets) unless a mobile view is explicitly requested.

## 12 Core Mobile UI Patterns

Pick only the patterns suited to the screen's goal (do not cram every pattern onto one page):

| No | Pattern | When to Use | Technical Standard |
| :--- | :--- | :--- | :--- |
| 1 | **Bottom Sheet** | Item details, filters, quick options, cart/checkout on phones (replaces hard-to-reach center modals) | `fixed bottom-0` panel with top `border-radius`, top drag handle, dark backdrop, `transform: translateY()` transition, dismiss via backdrop click or swipe down |
| 2 | **Bottom Navigation** | Primary navigation with 3-5 core destinations | `fixed bottom-0` bar (`56-64px` height) + `padding-bottom: env(safe-area-inset-bottom)`, icon + short label, clear active state, plus matching `padding-bottom` on main content |
| 3 | **Scroll Snap** | Product carousels, promo banners, horizontal category cards, onboarding slides | `overflow-x: auto; scroll-snap-type: x mandatory; -webkit-overflow-scrolling: touch;` with `scroll-snap-align: start` or `center`; hide coarse mobile scrollbars |
| 4 | **Swipe to Dismiss** | Dismissing toasts/notifications, deleting list/cart rows, closing bottom sheets | Pointer/Touch Events (`pointerdown`, `pointermove`, `pointerup`) with 30-40% drag threshold + spring snap-back if released early |
| 5 | **Pull to Refresh** | Feeds, order lists, or dynamic data needing manual refresh | Trigger pull only when `scrollTop === 0`, show rubber-band spinner/arrow resistance, run reload callback, and reset smoothly |
| 6 | **Skeleton Loading** | Transitions while API data, images, or product lists load | Render content-shaped placeholders with subtle shimmer `@keyframes` to prevent *Cumulative Layout Shift (CLS)* instead of a centered spinner |
| 7 | **Floating Action Button (FAB)** | One dominant primary action (add item, quick order, cart, chat) | `fixed` bottom-right above Bottom Nav (`bottom: calc(76px + env(safe-area-inset-bottom))`), `>= 56x56px`, clear shadow, max 1 FAB per screen |
| 8 | **Sticky Header** | Page title, back button, search, or category tabs staying visible on scroll | `position: sticky; top: 0; z-index: 40;` with translucent surface + `backdrop-filter: blur(12px)` and subtle bottom border |
| 9 | **Toast** | Non-blocking quick confirmation ("Saved", "Link copied", or *Undo*) | `role="status"` floating above Bottom Nav for 3-5s, swipe-dismissible; never use for critical errors requiring extended user action |
| 10 | **Stepper** | Breaking long mobile forms (checkout, signup, applications) into steps | Show compact progress (e.g., `Step 2 of 4`), preserve state across steps, keep one focused topic per screen |
| 11 | **Speed Dial** | Expanding 1 primary FAB into 2-4 related quick actions (Note / Photo / Task) | Reveal vertical action buttons upward with clear text labels + light backdrop on tap; cap at 4 actions |
| 12 | **Hub & Spoke** | *Superapp* home screens or independent multi-service launchers (Pay, Scan, Bills, History) | Clean 3-4 column icon grid on Home opening independent flows with clear back navigation to the Hub |

## Implementation Workflow

1. **Audit screen purpose**: Classify the screen (feed, catalog, detail, form, or dashboard) and pick the 3-5 best-fit patterns above.
2. **Set navigation & safe areas**: Add Sticky Header and Bottom Navigation (if multi-page) with `env(safe-area-inset-top)` and `env(safe-area-inset-bottom)` to clear notches and OS gesture bars.
3. **Place primary actions in the thumb zone**: Replace stiff mobile modals/dropdowns with Bottom Sheets; use Scroll Snap for horizontal card strips; add a FAB only for a single dominant action.
4. **Add feedback & loading states**: Include Skeleton Loading for async regions, Swipe to Dismiss for dismissible rows/toasts, and Pull to Refresh only on dynamic feeds/lists.
5. **Validate mobile ergonomics**:
   - All touch targets (buttons, tabs, drag handles) `>= 44x44px`.
   - Zero unintended horizontal overflow at `375px` and `390px` viewports.
   - Respect `@media (prefers-reduced-motion: reduce)` for transitions and shimmer.
   - Verify z-index order: `Sticky Header < Bottom Navigation < FAB < Backdrop < Bottom Sheet < Toast`.

## Deep Reference

- Read [`references/mobile-ui-patterns.md`](references/mobile-ui-patterns.md) for safe-area CSS tokens, z-index layer order, and ergonomic minimums.

## Gotchas

- **Stacking too many patterns on one screen**: Crowds the UI. Pick only what fits the screen's job.
- **Pull-to-Refresh fighting the browser**: Mobile Chrome/Safari include native pull-to-refresh. Apply `overscroll-behavior-y: contain` on the scroll container when implementing custom pull-to-refresh.
- **Bottom content obscured by Bottom Nav or FAB**: Always add `padding-bottom` on the main container at least matching Bottom Nav height + safe-area inset.
- **Background scroll leak while Bottom Sheet is open**: Lock `body` scroll (`overflow: hidden`) while the sheet is active.
- **`100vh` jumping on mobile browsers**: Use `100dvh` (*dynamic viewport height*) so layouts do not clip behind collapsing address bars.
