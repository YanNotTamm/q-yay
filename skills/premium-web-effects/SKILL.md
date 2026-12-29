---
name: premium-web-effects
description: 16 micro-interactions, scroll pinning, 8 CSS button styles, and Vanta.js/Rough Notation/Lottie guidance. Use to polish landing pages without bloated AI slop.
---

# Premium Web Effects & Visual Polish (Anti AI Slop)

Upgrade static, generic AI-generated web pages into high-craft interactive experiences using deliberate micro-interactions and selective visual libraries rather than vague "make it look cool" prompts.

## When to Use

- Landing pages, portfolios, SaaS marketing sites, or company profiles that need refined, living interactivity.
- Fixing plain, stiff, or generic AI-generated websites.
- Any mention of these 16 effects or 3 visual libraries (`Vanta.js`, `Rough Notation`, `Lottie`).
- Avoid over-animating critical transaction forms or dense data tables where motion slows users down.
- For full 6-act film-like scroll narratives where scroll acts as the camera, route to `../cinematic-scroll-storytelling/SKILL.md` instead of stacking isolated effects.

## 16 Core Micro-Interaction, Tactile & Scroll-Storytelling Effects

Apply selectively (typically 3-5 effects per page) so interfaces feel refined and stay fast:

| No | Effect | Visual Role | Technical Standard |
| :--- | :--- | :--- | :--- |
| 1 | **Magnetic Button** | Primary CTA subtly drifts toward nearby cursor | Compute cursor offset from button center (`getBoundingClientRect`), shift max `6-12px` via `transform: translate(dx, dy)` smoothly, reset to `(0, 0)` on `mouseleave` |
| 2 | **Spotlight Card** | Soft radial glow tracks pointer and illuminates card border | Update `--mouse-x` and `--mouse-y` CSS vars on `mousemove`; render `radial-gradient(circle at var(--mouse-x) var(--mouse-y), ...)` on overlay/border wrapper |
| 3 | **Tilt Card** | Subtle 3D tilt following cursor | Use `perspective(1000px) rotateX(...) rotateY(...)` capped at `6-10deg`, reset smoothly on `mouseleave` |
| 4 | **Scroll Reveal** | Content, cards, and text fade/slide in on viewport entry | `IntersectionObserver` (`threshold: 0.15`, unobserve once) transitioning `opacity: 0; transform: translateY(20px)` to `opacity: 1; transform: translateY(0)` with subtle stagger (`60-90ms`) |
| 5 | **Sticky Header (Shrinking)** | Navbar pins to top and condenses with blur on scroll | Toggle `.is-scrolled` when `window.scrollY > 24` to tighten vertical padding, add `backdrop-filter: blur(12px)`, and show subtle border/shadow |
| 6 | **Hover Feedback** | Instant tactile response on buttons, cards, and links | Fast transition (`150-220ms cubic-bezier(0.22, 1, 0.36, 1)`) on `transform: translateY(-2px)`, border/color shift, or arrow icon nudging `translateX(3px)` |
| 7 | **Dropdown Menu** | Clean, accessible animated nav dropdown | Animate `opacity`, `transform: translateY(-6px) scale(0.98)`, and `visibility`; close on outside click and `Escape`; toggle `aria-expanded` |
| 8 | **Custom Cursor** | Dot/ring cursor gliding smoothly and expanding on clickable targets | Fixed `pointer-events: none` element interpolated via `requestAnimationFrame` (*lerp*), reacting to `a, button, [data-cursor]`; disable completely on touch devices |
| 9 | **Smooth Scrolling** | Fluid section-to-section navigation | Enable `html { scroll-behavior: smooth; }` with `scroll-margin-top` on target sections so headings clear Sticky Headers |
| 10 | **Back to Top Button** | Compact button in bottom corner to return to top | Show only after `window.scrollY > 400` with `opacity`/`translateY` transition; click calls `window.scrollTo({ top: 0, behavior: 'smooth' })` |
| 11 | **Scroll Pinning (Scrollytelling)** | Locks one section on screen while scroll distance drives step progress (`01 -> 02 -> 03`) | **GSAP ScrollTrigger** (`pin: true, scrub: true`) or tall wrapper + `position: sticky; top: 0; height: 100dvh;` with progress bar (`1/3`, `2/3`, unpin at end) |
| 12 | **Parallax (Layered Depth)** | Background drifts slower than foreground for depth | Move background ~`0.3x` and foreground `1.0x` via `transform: translateY()` (GSAP ScrollTrigger / CSS Scroll-Driven Animations); never animate `background-position` |
| 13 | **Horizontal Scroll Track** | Vertical scroll glides a gallery/feature strip sideways | GSAP ScrollTrigger (`pin: true, scrub: true`, animating `xPercent`) on desktop; on mobile (`< 768px`) fall back to native horizontal scroll-snap (`overflow-x: auto`) or vertical stack |
| 14 | **Hold to Confirm** | Destructive buttons (e.g., *Delete all*) require holding `0.8-1.5s` to prevent accidental clicks | Pointer Events (`pointerdown` starts progress fill, `pointerup/pointerleave` cancels before full) + show an *Undo* snackbar on completion |
| 15 | **Before-After Slider** | Interactive comparison of two visuals (redesign, photo edit, product shot) with `<>` handle | Stack two layers and clip top layer via `clip-path: inset(0 ... 0 0)` with Pointer Events + keyboard `ArrowLeft/Right` support |
| 16 | **Drag to Reorder & Rubber Banding** | Reorder list items via `≡` handle with elastic edge resistance | Apply `touch-action: none` strictly on the `≡` drag handle (aligned with `draggable-dashboard-grid`) and soft spring resistance at scroll bounds |

## 3 Free Visual Libraries (Hero & Accents)

Add **at most 1 library as the Hero centerpiece** so pages feel alive without heavy AI-slop bloat:

| Library | Official Site | Best For | Example Prompt & Usage Rule |
| :--- | :--- | :--- | :--- |
| **Vanta.js** | `https://www.vantajs.com` | Interactive WebGL/Three.js hero backgrounds (`NET`, `WAVES`, `FOG`, `CELLS`) | `"Use Vanta.js NET effect for the hero background matching brand colors"` - always call `.destroy()` on unmount & provide a CSS gradient fallback on low-end devices |
| **Rough Notation** | `https://roughnotation.com` | Hand-drawn callouts (*highlight, underline, circle, box*) on headline keywords | `"Use Rough Notation to highlight the key headline word on reveal"` - lightweight (`< 4KB`), trigger once via `IntersectionObserver`, max 1-2 words per heading |
| **Lottie** | `https://lottiefiles.com` | Smooth JSON/dotLottie vector animations for feature sections or empty/success states | `"Add a subtle looping Lottie animation in the feature section"` - keep assets `< 100KB`, lazy-load in viewport, pause off-screen |

## Implementation Workflow

1. **Set an animation budget (Anti AI Slop)**: Pick max 1 hero centerpiece (Vanta.js **or** Rough Notation **or** Lottie) plus 2-3 supporting micro-interactions (Scroll Reveal, Shrinking Sticky Header, Hover Feedback, Spotlight/Magnetic).
2. **Use GPU-friendly properties**: Animate only `transform`, `opacity`, and `clip-path` (avoid animating `top`, `left`, `width`, or `height`, which trigger reflow).
3. **Protect touch devices**: Gate pointer-only effects (`Magnetic Button`, `Spotlight Card`, `Tilt Card`, `Custom Cursor`) behind `window.matchMedia('(hover: hover) and (pointer: fine)').matches` so they never break mobile or conflict with `mobile-app-feel-ui`.
4. **Respect accessibility & performance**: Wrap motion, smooth scroll, and WebGL backgrounds with `@media (prefers-reduced-motion: reduce)`.
5. **Validate runtime polish**: Confirm smooth 60fps, no Scroll Reveal stuck at `opacity: 0`, and text contrast `>= 4.5:1` over glow/WebGL layers.

## Deep Reference

- Read [`references/microinteractions.md`](references/microinteractions.md) for performance guardrails and referenced motion library notes.
- Read [`references/button-styles.md`](references/button-styles.md) for a copy-paste CSS catalog of **8 Button Styles** (Soft UI, Glassmorphism, Neo-brutalism, Claymorphism, Animated Gradient Border, Tactile 3D, Ghost Fill, Retro Pixel).

## Gotchas

- **Stacking all effects & all 3 libraries at once**: Looks like bloated AI slop and overheats browsers. Pick 1 focal hero effect.
- **Vanta.js memory leaks in React/Vue SPAs**: Store the instance in `useRef` and always call `vantaEffect.destroy()` in cleanup.
- **Custom Cursor hiding native cursor on touchscreens**: Gate strictly behind `pointer: fine` and restore native cursor on text inputs/forms.
- **Scroll Reveal stuck invisible above the fold**: Never apply Scroll Reveal to hero/above-the-fold elements; they must render immediately without waiting for scroll.
- **Nauseating Tilt Card angles**: Cap rotation at `10deg` and ensure `transform-style: preserve-3d` does not blur text.
- **Anchor links hidden under Sticky Header**: Add `scroll-margin-top: 80px` (matched to header height) on every target section `id`.
- **Scroll Pinning trapping mobile users**: Avoid `overflow: hidden` on ancestors (breaks `sticky`; use `overflow-x: clip`), keep scroll distance per step comfortable (`~250-400px`), and fall back to a plain vertical stack on narrow/short screens or `prefers-reduced-motion: reduce`.
