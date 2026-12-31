---
name: named-layout-patterns
description: Name the layout pattern in prompts instead of vague "make it cool" — bento grid, marquee, sticky stacking cards — with when to use each, prompt wording, and mobile/reduced-motion fallbacks. Use for landing page sections, feature blocks, logo/testimonial rows, and step-by-step storytelling.
---

# Named Layout Patterns

Vague prompts ("bikin keren" / "make it cool") make AI output the generic three-cards-in-a-row. Naming the layout pattern directs the result.

## The three patterns

### 1. Bento grid
Boxes of different sizes in one grid, like a bento lunchbox. Best for **feature sections** where items have unequal importance.
- Prompt: "Bikin bagian fitur jadi **bento grid**: satu kotak besar untuk fitur utama, kotak-kotak kecil untuk fitur pendukung, ukuran tidak seragam."
- Rules: one hero cell max; size encodes priority; keep gaps and corner radius consistent; every cell must earn its size with real content, never filler boxes.
- Mobile: collapse to single column, hero first; do not shrink the desktop grid proportionally.

### 2. Marquee
A row that scrolls continuously. Best for **logo strips and testimonials** — many equal items, ambient proof.
- Prompt: "Bikin baris logo/testimoni jadi **marquee** yang jalan terus, jeda saat di-hover/sentuh."
- Rules: duplicate the list for a seamless loop; pause on hover/touch and when off-screen; speed slow enough to read; fade edges instead of hard cuts.
- Accessibility: honor `prefers-reduced-motion` with a static wrapped row; content must also exist outside the animation for screen readers.

### 3. Sticky stacking cards
Cards pile on top of each other as you scroll, each sticking while the next covers it. Best for **step-by-step processes** and sequential storytelling.
- Prompt: "Bikin bagian langkah jadi **sticky stacking cards**: kartu menumpuk saat di-scroll, satu langkah per kartu."
- Rules: each card slightly offset/scaled so the stack edge stays visible; number the steps; total steps small (3-5) or the pile becomes a slog.
- Mobile: verify sticky offsets against the mobile browser chrome; provide a plain stacked list fallback if it janks.

## Choosing
| Content shape | Pattern |
| :--- | :--- |
| Features with one star | Bento grid |
| Many equal proofs (logos, quotes) | Marquee |
| Ordered steps / story beats | Sticky stacking cards |
| Equal features, no star | Plain grid is honest — do not force bento |

## Guardrails
- One named pattern per section; mixing all three on one page reads as a template demo.
- Pattern serves content hierarchy, never decorates empty content; no invented logos, testimonials, or numbers to fill cells.
- Pair with `anti-slop-ui` (hierarchy, spacing, type scale) and verify at mobile width before calling it done.
