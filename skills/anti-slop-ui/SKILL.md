---
name: anti-slop-ui
description: Anti-slop UI framework enforcing 6 rules (hierarchy, 8px spacing, 3-size type, semantic color, thumb zone, micro-interaction). Use when building or auditing web/mobile screens.
---

# Anti-Slop UI (6-Term Precision Prompt & Audit Framework)

Replace vague requests like *"make it look good"* with **6 concrete design terms** so AI-generated interfaces read clean, intentional, and production-ready on the first pass. **Mandatory gate**: Present a **blueprint first** and wait for approval before coding.

## When to Use

- Building a new web or mobile screen that must not look like generic AI output (e.g., purple gradients, equal-weight cards, cluttered icon rows).
- Auditing an existing UI screen to identify why it feels amateur or AI-generated.
- Pairs directly with `ui-color-and-spacing` (deep color/gap math), `ux-handoff-checklist` (UX laws/errors), `mobile-app-feel-ui` (phone patterns), and `premium-web-effects` (motion details).

## The 6 Core Anti-Slop UI Terms

| No | Term | Core Rule | Concrete Verification Check |
| :--- | :--- | :--- | :--- |
| 1 | **Visual Hierarchy** | **One screen, one hero.** The single most important fact is largest and boldest; secondary info steps down in clear order. If everything looks important, nothing is. | **3-second + Blur Test**: blur the screen so text is unreadable; the single primary CTA and hero info must still visibly stand out. |
| 2 | **Spacing System** | Every margin, padding, and gap uses multiples of **`8px`** (`8, 16, 24, 32`). Space **between groups** must be at least **`2x` the space inside a group** so grouping reads without extra divider lines. | Zero arbitrary values (`13px`, `19px`, `22px`); clean `inside < outside` rhythm. |
| 3 | **Type Scale** | Use strictly **3 font sizes** (**heading / body / caption**) with decisive jumps (never `15px` vs `16px`, which fail to read as hierarchy). Stick to **1 font family** and **max 2 weights**. | Count distinct `font-size` and `font-weight` values on the screen. |
| 4 | **Semantic Color** | Every color carries meaning: **2 base colors** (surface + brand) plus **1 small accent**. Action color is strictly for primary actions; **green = success**, **amber/yellow = warning**, **red = danger**. Light backgrounds require dark text and vice versa. | Zero decorative purple/rainbow gradients; WCAG contrast holds on light and dark surfaces. |
| 5 | **Thumb Zone** | Place the primary mobile action in the **bottom third** of the viewport. Every touch target is at least **`44x44px`** (`min-height: 48px` on primary CTAs & form inputs). Keep destructive actions **far from the thumb and separated from the primary CTA**. | Inspect at `375px` and `390px`: one-handed reach without accidental destructive taps. |
| 6 | **Micro-Interaction** | Keep interactions alive with subtle tactile press feedback and smooth **`150-300ms ease-out`** transitions. Animate **only to explain a state change**, never as pure decoration. | Check button press, focus, and state transition feedback; respect `prefers-reduced-motion`. |

## Explicit Anti-Slop Bans

- **No** generic purple/neon decorative gradients.
- **No** screens where every card, badge, or text block shares equal visual weight.
- **No** row of 4 identical oversized icon buttons competing for attention.
- **No** arbitrary spacing values or near-identical font sizes (`15px` vs `16px`).

## 6-Question Self-Audit (Run Before Marking Done)

Verify every item against mobile (`375px`/`390px`) and desktop (`1280px+`) screenshots and report concrete proof:

1. **Visual Hierarchy**: Where do eyes land in the first 3 seconds? Is there strictly 1 hero and 1 primary action?
2. **Spacing System**: Are all gaps multiples of `8px`, and is every inter-group gap `>= 2x` its intra-group gap?
3. **Type Scale**: Are there at most 3 distinct font sizes, 1 font family, and 2 weights?
4. **Semantic Color**: Are only 2 base colors + 1 small accent used, with status colors reserved strictly for states and zero decorative gradients?
5. **Thumb Zone**: Is the primary action in the bottom third on mobile, are all targets `>= 44px`, and are destructive buttons isolated?
6. **Micro-Interaction**: Do buttons/controls give `150-300ms ease-out` feedback strictly to communicate state changes?

## Ready-to-Use Prompts

### Prompt A: Build a New Non-Generic UI

```text
Build the UI for [screen/feature] aimed at [target user] without generic AI styling.
Present a blueprint first and wait for my approval before coding.
Enforce all 6 rules and cite concrete proof for each in your final reply:
(1) Visual hierarchy - [primary info] dominates with 1 primary action per screen; secondary info steps down cleanly (3-second eye test).
(2) Spacing system - every gap is a multiple of 8px, and between-group gaps are >= 2x inside-group gaps.
(3) Type scale - strictly 3 font sizes (heading/body/caption), 1 font family ([Inter]), max 2 weights.
(4) Semantic color - 2 base colors ([white + brand hex]) and 1 small accent ([accent hex]); action color strictly for primary actions, green=success, amber=warning, red=danger; zero decorative gradients; light backgrounds use dark text and vice versa.
(5) Thumb zone - primary action sits in the bottom third on mobile, touch targets >= 44px, destructive actions stay far from the primary CTA.
(6) Micro-interaction - subtle press feedback, 150-300ms ease-out transitions, animation only explains state changes.
Banned: generic purple gradients, equal-weight elements, 4 identical icon buttons in a row, random spacing or font sizes.
Verify screenshots at mobile and desktop widths, then self-audit all 6 rules one by one before finishing.
```

### Prompt B: Audit an Existing UI

```text
Audit [screen/file] against the 6 Anti-Slop UI rules without editing code yet:
(1) Visual hierarchy (3-second test, single hero & primary CTA),
(2) Spacing system (8px multiples, between-group >= 2x inside-group),
(3) Type scale (max 3 sizes, 1 font, max 2 weights),
(4) Semantic color (2 base + 1 small accent, status-only colors, no decorative gradients, readable contrast),
(5) Thumb zone (mobile bottom third, >= 44px targets, isolated destructive controls),
(6) Micro-interaction (press feedback, 150-300ms ease-out, state-change-only motion).
List each violation with exact file/element and the smallest fix, then wait for approval before applying edits.
```

## Gotchas

- **Using this skill as a rigid brand lock**: Replace the example font/hex placeholders (`[Inter]`, `[white + brand hex]`) with the project's actual design tokens.
- **Skipping the 3-second test on data-heavy screens**: Even dashboards need one dominant hero metric or primary table/action per viewport.
- **Over-animating to "feel premium"**: Bouncing icons or slow `600ms+` fades violate the `150-300ms ease-out` state-change rule.
- **Display headline exception**: On long-form marketing landing pages, a 4th oversized hero display size is acceptable while keeping app screens and cards strictly at 3 sizes.
