---
name: ui-color-and-spacing
description: 4 UI color levels, 60-30-10, tinted neutrals, 8pt spacing, line-height half-leading, text-box trim, concentric radius, shadows, and tabular-nums. Use for palette/spacing polish.
---

# UI Color Levels & 8pt Spacing System

Make any interface look intentional and tidy without changing its content by limiting competing colors and enforcing one consistent 8pt spacing scale.

## When to Use

- Choosing an initial color palette for apps, dashboards, landing pages, or design systems.
- Cleaning up cluttered screens with too many competing colors or cramped/uneven spacing.
- Preventing brand colors (e.g., red, green, yellow) from clashing with `error`, `success`, or `warning` states.

## Part A: 4 UI Color Levels

Core principle: *"Number of colors = number of things you ask the user to notice."*

| Level | Color Scheme | Character & When to Use | Balance Rule |
| :--- | :--- | :--- | :--- |
| **01** | **1 Color (Monochrome + Neutral)** | Calm, premium, editorial, or minimal fintech | Build hierarchy via light/dark contrast, typography, and shades of one primary hue |
| **02** | **2 Colors (Brand + Action)** | Safest and most memorable for most products | 1 brand identity hue, 1 high-contrast hue reserved for primary CTA |
| **03** | **3 Colors (60-30-10 Ratio)** | Expressive consumer apps or feature-rich dashboards | **60%** neutral surfaces, **30%** secondary/supporting hue, **10%** accent/CTA (never let the 10% take over) |
| **04** | **3+ Colors (Multi-Function)** | Analytics, category tags, or complex collaboration tools | Allow > 3 hues only when each color has **exactly one fixed meaning** (e.g., chart/category codes, never random decoration) |

### Mandatory Semantic Color Rule (No Brand Clash)

- **Do not let brand colors hijack status colors**: `error` (red), `success` (green), and `warning` (amber/yellow) are system signals, not decorative accents.
- **If brand color overlaps a status color** (e.g., red brand): shift error hue/shade distinctly, and **always distinguish via icon + shape + explicit text label** (never color alone).

### 5-Step Color Cleanup Procedure

For feature-complete dashboards/apps that look visually noisy (rainbow buttons, rainbow charts, mismatched grays):

1. **Pull all buttons to 1 primary color**: Apply brand color strictly to 1 primary action (e.g., `+ New Order`) and active tab; make all secondary buttons neutral gray.
2. **Make charts monochromatic**: Convert rainbow bar charts into shades of one primary hue, highlighting only the peak/focus bar in the darkest shade.
3. **Unify gray temperature (*Tinted Neutrals*)**: Never mix warm/cream grays with cool blue grays. Add a subtle tint of the primary brand hue to all neutral card surfaces and buttons so the screen coheres.
4. **Replace heavy table gridlines with subtle surfaces**: Strip dark box gridlines and use soft zebra striping or whisper-thin horizontal dividers.
5. **Reserve red strictly for problems**: Never use red for normal badges (move `"New"` to brand/neutral). For error alerts (e.g., `Payment failed`), avoid loud solid red banners; use a clean surface with a crisp **red icon**.

## Part B: 6 UI Spacing & Radius Rules (8pt System)

| No | Rule | Technical Standard | Visual Impact |
| :--- | :--- | :--- | :--- |
| 1 | **One Scale (8pt Grid)** | Use multiples of 8 (`8px, 16px, 24px, 32px, 48px`; `4px` only for micro icon-text gaps). Drop arbitrary numbers like `13px`, `19px`, or `27px` | Immediate vertical and horizontal rhythm |
| 2 | **Group by Proximity** | Tight gap inside groups (`8px` or `12px`), wider gap between groups (`24px` or `32px`) | Users perceive relationships without extra divider lines |
| 3 | **Single Left Alignment Axis** | Headings, paragraphs, cards, and actions in a column share one crisp left edge | Eyes scan straight down without snagging |
| 4 | **Even Card Padding** | Match padding on all 4 sides (`padding: 16px` or `24px`, not uneven top/right/bottom/left) | Cards feel balanced, sturdy, and intentional |
| 5 | **Thumb Clearance (Touch Ergonomics)** | Primary button height `48px` (min `44px`), gap between adjacent buttons `>= 8px` (`8px` or `12px`) | Prevents *fat-finger* mis-taps on phones |
| 6 | **Concentric Corner Radius** | Outer card and inner image/element must **not** share the same radius: **`R_inner = R_outer - padding`** (e.g., `24px` card, `8px` padding -> `16px` inner image) | Corners stay concentric with zero awkward diagonal gap |

### Worked card recipe (8pt)
A messy card with feeling-based gaps (13 / 10 / 19) cleans up to: card padding **16**, title-to-description **8**, description-to-button **24**, button height **48**. Audit any card by reading its four numbers; if none is a multiple of 8, it was spaced by feeling.
- **8 vs 4:** start with multiples of 8 (6 choices, hard to go wrong). Drop to 4 only for micro pairs like icon + small text where 8 feels too far. A full 4pt scale doubles the choices (12) and demands discipline; adopt it deliberately, not by drift.

### Visual hierarchy & the blur test
Hierarchy means deciding what is seen first: the primary action gets the most contrasting color and the largest size; secondary actions stay present but muted (marketplace product pages: Chat and Cart sit quiet, Buy Now burns). All buttons same color and size = no primary action, and users mis-tap.
- **Blur test:** blur the frame (Figma layer blur, or squint / shrink to thumbnail). Text should become unreadable while the primary button still reads as the obvious hotspot. If you cannot tell which button is primary while blurred, fix color and size before anything else. Familiarity blindness makes this check necessary — you have stared at your own screen too long to judge it fresh.
- One primary per screen section; two burning buttons cancel each other out.

## Part C: 3 Micro-Polish Details (Cheap -> Premium)

The exact same layout looks cheap or premium based on three micro-details (alongside *Tinted Neutrals* and *Concentric Corner Radius*):

1. **Softer Shadows**: Use light, wide, softly layered `box-shadow` (4-10% opacity, generous blur and soft y-offset), never harsh black smudges.
2. **Formatted Numbers & Currency**: Always include thousand separators, consistent 2 decimals, and slightly smaller/muted cents (e.g., `$12,480.50`, `-$4.50`, `+$2,500.00`, not `$12480.5` or `-4.5`). Apply `font-variant-numeric: tabular-nums` so numeric columns align vertically.
3. **One Uniform Icon Set (No Emoji)**: Lock to one icon family (Lucide, Tabler, or Heroicons) with consistent size and stroke width; never mix system emojis as UI/navigation icons.

## Part D: Precision Gap Rules, Invisible Line-Height & Anti-Ghost Padding

Even when spacing tokens follow the 8pt scale, UI blocks still look unevenly spaced if you ignore invisible font *half-leading* or misapply proximity grouping.

1. **`inside < outside` Proximity Ratio**: Keep gaps inside a single content group tight (e.g., `8px` between title, subtitle, and price in a product card) and gaps outside to neighboring sections clearly wider (e.g., `24px` to the product image or primary CTA button).
2. **Invisible `line-height` Half-Leading Math**: Every line of text carries invisible vertical space above and below glyphs equal to **`half-leading = (line-height - font-size) / 2`**.
   - Example: A `24px` heading with `32px` line-height adds **`4px`** below it; `16px` body text with `24px` line-height adds **`4px`** above it. A CSS `gap: 8px` therefore renders as **`8 + 4 + 4 = 16px`** visually.
   - Fix: Trim half-leading with modern CSS `text-box: trim-both cap alphabetic;` (or subtract the combined half-leading from the gap when optical precision is required).
3. **Exception - Uniform Lists Need Even Rhythm**: Do **not** force inside/outside grouping on repeating uniform lists, settings rows, or table rows. Give every item identical vertical spacing (e.g., `12px, 12px, 12px, 12px`) so eyes scan smoothly without artificial clusters.
4. **Designer-to-Dev Button & Badge Handoff (Zero Ghost Padding)**:
   - In Figma: enable **`Vertical trim -> Cap height to baseline`** on button/badge text styles.
   - In CSS: use progressive enhancement with a safe `line-height: 1` fallback so labels sit optically centered without vertical ghost padding:

```css
.btn,
.badge {
  line-height: 1;
}

@supports (text-box: trim-both cap alphabetic) {
  .btn,
  .badge {
    text-box: trim-both cap alphabetic;
  }
}
```

5. **Recommended `line-height` Ratios (WCAG Readability)**:
   - **Body paragraphs**: **`1.5x` (`150%`)** of font size (e.g., `16px / 24px` — meets WCAG readability guidance without cramped or broken lines).
   - **Large headings**: tighten to **`1.1-1.25x`** (e.g., `32px` heading at `150%` splits visually into disconnected lines).
6. **Why `8pt` Beats `10pt`**: `10 / 2 = 5 -> * 1.5x = 7.5px` (blurry half-pixel on 1.5x displays), whereas `8 / 2 = 4 -> * 1.5x = 6px` stays crisp integer pixels across common DPI scales.

## Implementation Workflow

1. **Define CSS tokens in `:root`**: Set spacing scale (`--space-1: 4px`, `--space-2: 8px`, `--space-4: 16px`, `--space-6: 24px`, `--space-8: 32px`) and color tokens (60% neutral, 30% secondary, 10% accent, plus separate `--color-error`, `--color-success`, `--color-warning`).
2. **Audit color dominance**: Confirm the 10% accent appears strictly on primary CTAs, active indicators, and key highlights.
3. **Fix spacing before decoration**: Align margins, even out 4-side card padding, separate groups with `24px` vs `8px` internal gaps, and verify button height (`48px`) and gap (`>= 8px`).

## Gotchas

- **10% accent leaking everywhere**: As screens grow, teams put accent color on headers, badges, icons, and buttons simultaneously. Pull it back to primary focus only.
- **Clashing arbitrary spacing values**: Mixing `10px`, `14px`, `18px`, and `22px` feels subtly "off". Lock to multiples of 8.
- **Adjacent buttons touching (`gap: 0-4px`)**: Causes frequent mis-taps on phones. Enforce `gap >= 8px` and `44-48px` target height.
- **Mixing gray temperatures (warm vs cool)**: Cream cards next to cool blue buttons look muddy. Derive all neutrals from one brand hue tint.
- **Rainbow charts for one metric**: Different colors per weekday obscure peaks. Use one-hue shading and highlight only the peak value.
- **Ignoring `line-height` half-leading between heading and body**: Setting `gap: 8px` between `24/32` and `16/24` text produces `16px` perceived space. Account for `(line-height - font-size) / 2` or apply `text-box: trim-both cap alphabetic;`.
