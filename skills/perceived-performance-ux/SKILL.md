---
name: perceived-performance-ux
description: 5 perceived-performance UX patterns (skeleton, optimistic UI, undo send, labor illusion, verification) plus 16 CSS/SVG loaders. Use for async/loading states.
---

# Perceived Performance UX (Fast Feel & Trust Design)

Improve how fast and trustworthy an app feels (beyond raw server latency) by pairing each asynchronous action with the right perceived-performance pattern.

## When to Use

- Loading states, email/message sending, like/bookmark toggles, price/driver searches, AI generation, or security/payment verification flows.
- Making an app feel instant, honest during waits, or reassuring during high-stakes actions.
- Pairs with `mobile-app-feel-ui` (Skeleton Loading) and `ux-handoff-checklist` (Error Handling).

## 5 Perceived-Performance Patterns

| No | Pattern | Psychological Goal | When to Use & Reference | Technical Standard |
| :--- | :--- | :--- | :--- | :--- |
| 1 | **Skeleton Loading** | **Feels fast** (shifts focus from waiting to content shape) | Feeds, profiles, product cards, data dashboards | Content-shaped placeholders with subtle shimmer to prevent *Cumulative Layout Shift (CLS)* |
| 2 | **Optimistic UI** | **Feels instant (0 ms)** | Low-risk, high-success actions: *Like*, *Bookmark*, todo check, chat send (*Instagram / Mike Krieger, 2011*) | Update UI immediately (`0 ms`) before server response; implement **automatic rollback** + error toast on failure |
| 3 | **Undo Send (Grace Period)** | **Feels safe & forgiving** | Regret-prone send/delete actions: send email, delete item, archive (*Yuzo Fujishima, Gmail Labs 2009*) | Hold API execution for a `5-10s` grace period with an **`Undo`** snackbar and cancellable timer |
| 4 | **Labor Illusion** | **Feels diligent & trustworthy** | Complex/high-value jobs: driver matching, fare comparisons, data audits, AI generation (*Buell & Norton, HBS 2011*) | Show honest staged progress (`[done] Checking availability` -> `[done] Matching route` -> `[active] Confirming`), or show live transparent options |
| 5 | **Deliberate Verification** | **Feels secure & thorough** | High-risk flows: banking/biometric login, large transfers, security checks (*banking UX research / Wells Fargo*) | Display brief explicit verification steps so users trust security checks actually ran instead of skipping validation |

## Catalog of 16 Code-Based Loaders (Pure CSS / SVG / Canvas)

Primary rule: **eliminate wait time first** (caching, Optimistic UI, prefetching). When waiting is unavoidable, replace stiff default spinners with lightweight code-drawn loaders (no heavy GIFs/videos):

| Context Category | Loader Styles (Drawn in Code) | Best Fit |
| :--- | :--- | :--- |
| **Action & Button Transitions** | **Button Morph**, **Check Morph** | Form submits, payments, saves: button morphs into loader then checkmark in place |
| **Determinate Progress** | **Liquid Fill**, **Odometer**, **Skeleton Sweep** | File uploads, balance/counter sync, or card-layout loading (*Skeleton Sweep*) |
| **AI / Thinking States** | **Thinking Text**, **Pulse Bars**, **Card Shuffle** | Streaming AI responses, multi-option ranking, or building recommendations |
| **Compact Ambient / Indeterminate** | **Comet Ring**, **Elastic Dots**, **Tilted Orbit**, **Infinity Trace**, **Grid Ripple**, **Halftone Blob**, **Hourglass Flip**, **Newton's Cradle** | Initial component/modal loads; pick 1 brand-matched style and respect `prefers-reduced-motion` |

## Pattern Selection Flow

1. **Read / page load** -> **Skeleton Loading** (avoid centered blank-screen spinners).
2. **Lightweight reversible write** (like, toggle, bookmark) -> **Optimistic UI** with safe rollback.
3. **Regret-prone write** (send email, delete row) -> **Undo Send** (5-10s grace period) instead of repetitive confirm popups.
4. **Heavy compute / search / matching / AI** -> **Labor Illusion** with truthful progress stages.
5. **Sensitive security / financial action** -> **Deliberate Verification** with explicit check status.

## Peak-End Progress Bar Rule (Avoid the "Stuck at 99%" Trap)

Users do not count raw seconds; they judge waits by the ending (*Peak-End* effect). A 5-second bar that races to 90% and crawls `90 -> 99 -> 100%` feels far slower than one that starts steady and accelerates toward completion.

- **Peak-End Progress Curve**: Put heavy steps first behind the scenes so visible progress finishes smoothly and faster at the end.
- **Never stall at 99% or move backward**: Do not fake rapid early `%`. If total work is genuinely unmeasurable, use an **indeterminate skeleton/loader** rather than a dishonest percentage.
- For **file uploads**, always pair `%` with remaining time (ETA) per `file-upload-ux`.

## Gotchas

- **Optimistic UI without rollback**: If the request fails (offline/timeout) while the heart stays red, UI and DB diverge. Always revert state and show a concise error toast.
- **Faking Labor Illusion delays on routine actions**: Never add fake 2-3s waits to tab switches, menu opens, or simple saves. Use only for genuine multi-step async work.
- **Undo Send dropping actions on tab close**: Handle `visibilitychange`/`pagehide` (or flush immediately where appropriate) so queued actions do not vanish silently if the user closes the tab mid-grace-period.
- **Over-friction on everyday actions**: Reserve *deliberate verification* strictly for risky logins, payments, or account-security edits.

## Failure & Retry Recovery

Perceived performance includes how failure *feels*. A retry button that does not truly recover reads as broken, however fast the app is.

- **Retry must restore everything**: content, styling, and state. The classic trap is a lazily imported component whose JS reloads on retry but whose CSS does not, leaving an unstyled screen (fixed at platform level in Vite 8.4 for supporting browsers; verify on your stack).
- **Test the recovery flow in staging**: offline -> trigger -> fail -> reconnect -> retry -> verify content *and* appearance. Happy-path testing never finds this.
- **Failure copy formula**: what happened + next step + data safety. Example: "Laporan belum bisa dimuat. Periksa koneksi, lalu muat ulang halaman. Datamu tetap tersimpan."
- **Keep user work intact** across failure: drafts, form input, and queued actions survive retry and reload.
