---
name: card-design-variants
description: Choose among 15 named card designs (simple, outline, accent, stacked, floating, split, fold, ticket, dashed, offset, glass, gradient, inset, cut-corner, glow) by content job, with restraint rules. Use for dashboard, list, pricing, event, and feature cards.
---

# Card Design Variants

Name the card type in the prompt; "make nice cards" produces one generic rounded rectangle everywhere. Fifteen named variants, grouped by job.

## Everyday structure
1. **Simple Card** — clean, minimal, soft shadow. Default for lists and dashboard tiles. If unsure, this.
2. **Outline Card** — border only, no fill/shadow. Light, focused; good for dense screens and selectable options (border thickens/colors when selected).
3. **Split Card** — header band + body. Organizes content visually; header carries title/status, body carries detail.
4. **Inset Card** — pressed-in feel (inner shadow). For wells: code blocks, empty states, drop zones at rest.
5. **Dashed Card** — dashed border. Subtle, flexible: placeholders, "add new" tiles, optional/empty slots. Never for real content that must look solid.

## Emphasis & hierarchy
6. **Accent Card** — colored edge bar. Highlights key content: priority, category color-coding, unread/urgent items.
7. **Floating Card** — lifted with strong colored shadow. Draws quick attention; reserve for the one hero/CTA card per screen.
8. **Glow Card** — soft outer glow. Makes one element stand out; dark themes and premium/featured tiers. Glow everywhere = glow nowhere.
9. **Gradient Card** — gradient header or wash. Adds energy and flow; brand moments, summary stats. Text on gradient must still pass contrast.
10. **Offset Card** — solid shadow offset behind. Depth and contrast, playful/neo-brutalist energy; pair with bold borders, not soft shadows.

## Meaning & metaphor
11. **Stacked Card** — visible layers behind. Shows hierarchy or groups: decks, collections, "3 more inside". Layers must be real (count matches).
12. **Ticket Card** — notched edges like a stub. Events, vouchers, offers, boarding-pass style summaries; put the code/QR in the stub zone.
13. **Fold Card** — folded corner. Creative touch: notes, documents, "new/updated" corner flag.
14. **Glass Card** — frosted translucent layer. Modern soft layer over imagery/gradients; needs a busy-enough backdrop to read as glass, and text contrast checked on the worst backdrop frame.
15. **Cut Corner Card** — clipped corners, geometric. Bold, technical, gaming/fintech energy; use consistently or not at all.

## Choosing
| Job | Card |
| :--- | :--- |
| Default tile/list | Simple |
| Selectable options, dense UI | Outline |
| Title + detail structure | Split |
| Priority/category flag | Accent |
| One hero per screen | Floating or Glow |
| Collection/deck | Stacked |
| Event/voucher/offer | Ticket |
| Add-new/placeholder | Dashed |
| Over photo/gradient | Glass |
| Brand energy | Gradient or Offset |

## Restraint rules
- **One expressive variant per screen** (floating/glow/gradient/offset/glass); everything else stays simple/outline/split. Fifteen types exist so you can pick one, not use fifteen.
- Same content type = same card type everywhere; a card's look must mean something stable.
- Shadows: one elevation system (see `ui-color-and-spacing`); colored shadows only on the emphasis card.
- Interactive cards need hover/press/focus states and a whole-card tap target >= 44px; decorative variants never replace affordance.
- Verify text contrast on gradient/glass/glow at mobile width; verify stacked/ticket notches do not clip content.
