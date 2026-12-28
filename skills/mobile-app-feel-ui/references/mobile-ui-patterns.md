# Mobile UI Patterns Quick Reference

Compact CSS and ergonomics cheat sheet companion for `mobile-app-feel-ui`.

## Safe-Area & Viewport Tokens

```css
:root {
  --safe-top: env(safe-area-inset-top, 0px);
  --safe-bottom: env(safe-area-inset-bottom, 0px);
  --nav-height: 60px;
}

.app-shell {
  min-height: 100dvh;
  padding-bottom: calc(var(--nav-height) + var(--safe-bottom) + 16px);
  overscroll-behavior-y: contain;
}
```

## Z-Index Layer Order

1. Sticky Header (`z-index: 40`)
2. Bottom Navigation (`z-index: 50`)
3. FAB / Speed Dial (`z-index: 55`)
4. Sheet Backdrop (`z-index: 60`)
5. Bottom Sheet (`z-index: 70`)
6. Toast (`z-index: 80`)

## Ergonomic Minimums

- Touch targets: `>= 44x44px` (primary CTA `48px` height).
- Minimum gap between adjacent touch buttons: `8px`.
- Respect `@media (prefers-reduced-motion: reduce)` for all transitions.
