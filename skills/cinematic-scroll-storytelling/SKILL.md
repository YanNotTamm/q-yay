---
name: cinematic-scroll-storytelling
description: Build film-like scroll-driven landing pages (6-act scene arc, GSAP ScrollTrigger pin+scrub, Lenis, layered parallax, chapter indicator) with anti-slop, contrast, and reduced-motion guards. Use for cinematic storytelling sites.
---

# Cinematic Scroll Storytelling

Build editorial, film-like web experiences where scrolling acts as the camera—unfolding a clear 6-act narrative without sacrificing readability, contrast, performance, or honesty. **Mandatory gate**: Ask the 4 story inputs, present the **scene-by-scene storyboard blueprint**, and wait for approval before writing code.

## When to Use (and When Not to Use)

- **Use** when the user selects **Cinematic scroll storytelling** during kickoff (`../project-kickoff-intake/SKILL.md`) or asks for a film-like scrollytelling product launch, brand story, or showcase where scrolling drives scene progression.
- **Skip** for dense CRUD dashboards, urgent utility forms, or when the user chooses Classic Landing Page, Catalog/Portfolio, or No Landing Page.
- **Upstream deep reference**: When `vendor-skills/` is cloned (`--with-vendor` / `-WithVendor`), also inspect `mengto-skills/agent-skills/web-design/cinematic-scroll-storytelling/SKILL.md` (`REFERENCES.md`, `demo/` by **Meng To**, MIT license) for extended markup patterns and motion demos.

## Mandatory 4-Phase Workflow

1. **Phase 1 — Gather 4 Story Inputs** (ask concisely in one message if missing):
   - **Product & Core Transformation**: What is it, and what concretely changes for the user?
   - **Target Audience (*Penonton*)**: Who is scrolling, and what matters most to them?
   - **Single Primary CTA**: What exact action should happen at the final scene?
   - **Real Visual Assets Available**: Real photos, UI screenshots, video clips, 3D `.glb` models, or code-drawn UI/SVG frames.
2. **Phase 2 — Scene-by-Scene Storyboard Blueprint (Mandatory Approval Gate)**:
   - Present a compact 6-act storyboard table (`Scene #`, `Chapter Label`, `Headline / Copy Angle`, `Focal Visual Layer`, `Scroll Mechanic & Scrub Budget`, `Mobile Fallback`).
   - **Wait for explicit user approval** before building application code.
3. **Phase 3 — Build Modularly (Static-First Architecture)**:
   - **Module A — Static Semantic Shell & Reduced-Motion Baseline**: Ship semantic HTML, CSS `:root` tokens, contrast scrims, and readable unpinned layout first so the entire story works without JS motion.
   - **Module B — Scroll Camera Engine & Chapter Rail**: Wire **Lenis** + **GSAP `ScrollTrigger`** (synced via `gsap.ticker`, `lagSmoothing(0)`, `ScrollTrigger.refresh()` on load) plus the persistent Chapter Progress Indicator.
   - **Module C — Scene Choreography & Responsive Fallback**: Add `pin` + `scrub`, layered parallax, and masked reveals inside `gsap.matchMedia()` so desktop gets full pinned camera beats and mobile gets smooth, uncramped pacing.
4. **Phase 4 — Per-Scene Visual & Accessibility Proof**: Verify screenshots of **every scene** at mobile and desktop widths (plus reduced-motion mode) before marking complete.

## Fixed 6-Act Scene Structure (*Struktur Adegan Baku*)

| Act | Scene Role | Storyboard Requirement | Scroll & Visual Focus |
| :--- | :--- | :--- | :--- |
| **01** | **Hook (*Pembuka*)** | `100dvh` opening frame passing the **3-second eye test**: 1 dominant thesis headline, focal visual, quiet scroll cue | Masked headline reveal + subtle depth parallax (no scroll-gated opacity trap above the fold) |
| **02** | **Problem (*Masalah*)** | Editorial tension showing concrete friction of the old way in plain user language (no AI hype clichés) | Staggered line reveal + visual shift contrasting old pain vs clarity |
| **03** | **Solution Journey (3–5 Scenes)** | Strictly **3 to 5 scenes**—one capability or transformation beat per scene | Scroll-driven camera (`pin` + `scrub`), sticky card stack (`scale: 1 -> 0.93`), or progressive UI morph |
| **04** | **Real Proof (*Bukti Nyata*)** | Verifiable product demo, real metrics, live interactive frame, or authentic customer proof (**zero invented claims**) | Clean reveal spotlighting real evidence; mark missing metrics `[needs real data from owner]` |
| **05** | **Climax (*Klimaks*)** | High-craft visual convergence bringing the whole transformation into one memorable peak frame | Controlled scrub climax uniting key visual layers cleanly into focus |
| **06** | **Final CTA (*CTA Akhir*)** | Calm, high-contrast closing stage with **1 primary CTA button** (`min-height: 48px`), optional low-weight secondary link, clean footer handoff | Unpinned resting frame so the user never fights scrolling to click |

## 4 Core Motion Techniques & Tokens

1. **Pin + Scrub Scroll Camera**:
   - Use **GSAP `ScrollTrigger`** (`pin: true`, `scrub: 0.8`–`1.2`, `ease: "none"`) paired with **Lenis** (`lerp: 0.08`, synced to `gsap.ticker`).
   - Cap pinned scroll distance at **`~60–120vh` per beat** so scrolling never feels trapped.
   - Use `overflow-x: clip` on outer wrappers—never `overflow: hidden` on ancestors (breaks `pin`/`position: sticky`).
2. **Layered Parallax (*Parallax Berlapis*)**:
   - Drive background (`~0.2x`), midground (`~0.6x`), and foreground (`1.0x`) strictly with GPU-composited `transform: translate3d()` (never animate `top`, `height`, or `background-position`).
3. **Editorial Text & Media Reveals (*Reveal Teks*)**:
   - Masked line/word slide-up (`y: 24–40px`, `power3.out` / `power4.out`, `0.8–1.0s`, word stagger `35–65ms`) or subtle `clip-path` wipe.
   - **Ban** bouncy, elastic, spinning, or flashy gaming easings.
4. **Chapter Progress Indicator (*Indikator Bab*)**:
   - Compact fixed rail or pill tracking active chapter (`01`..`06`) with `aria-current="step"` and click-to-jump links so visitors always know their place in the story.

```js
// Minimal Lenis + GSAP ScrollTrigger camera wiring (clean up in SPA unmount)
import Lenis from "lenis";
import "lenis/dist/lenis.css";
import { gsap } from "gsap";
import { ScrollTrigger } from "gsap/ScrollTrigger";

gsap.registerPlugin(ScrollTrigger);

const mm = gsap.matchMedia();
mm.add("(prefers-reduced-motion: no-preference)", () => {
  const lenis = new Lenis({ lerp: 0.08, smoothWheel: true, wheelMultiplier: 0.9 });
  lenis.on("scroll", ScrollTrigger.update);
  const tick = (t) => lenis.raf(t * 1000);
  gsap.ticker.add(tick);
  gsap.ticker.lagSmoothing(0);
  window.addEventListener("load", () => ScrollTrigger.refresh(), { once: true });

  return () => {
    gsap.ticker.remove(tick);
    lenis.destroy();
  };
});
```

## 5 Mandatory Guardrails (*Pagar Wajib*)

1. **`prefers-reduced-motion: reduce` Static Readability**: Gate Lenis, pinning, and scrub timelines inside `gsap.matchMedia()` / `matchMedia("(prefers-reduced-motion: reduce)")`. The static version must keep every scene unpinned at `opacity: 1; transform: none` and remain 100% readable.
2. **Guaranteed Text Contrast Over Visuals (WCAG AA `>= 4.5:1`)**: Add directional gradient scrims, subtle blurred surface plates, or dedicated split columns whenever text sits over images, video, or canvas so contrast holds on **every** scrub frame (`>= 4.5:1` body, `>= 3:1` large display headings).
3. **All 6 `anti-slop-ui` Rules Still Apply**: Enforce `../anti-slop-ui/SKILL.md` unchanged—1 hero per scene, strict `8px` spacing (`between >= 2x inside`), 3 core type sizes (+ 1 hero display size), semantic color (`2 base + 1 small accent`, zero decorative purple gradients), mobile thumb zone `>= 44x44px` (`48px` primary CTA), and purposeful motion only.
4. **Zero Fabricated Proof (*Bukti Dilarang Karangan*)**: Never invent fake testimonials, fictional user counts, made-up benchmarks/revenue numbers, or fake press logos. Only use owner-provided facts or verifiable live product demos; flag missing evidence clearly as `[needs real metric/asset from owner]` in the storyboard.
5. **Per-Scene Mobile & Desktop Screenshot QA**: Capture and inspect screenshots of **every scene (Acts 01–06)** at mobile (`375px–390px`) and desktop (`1280px–1440px`) widths, plus a reduced-motion pass. Confirm zero clipped text, zero stuck `opacity: 0` elements, zero horizontal overflow, and zero browser Console errors.

## Gotchas

- **Over-pinning on small phones**: On `< 768px`, use `gsap.matchMedia()` to collapse long multi-beat desktop pins into smooth vertical scenes with lighter parallax so thumb scrolling stays effortless.
- **Forgetting `ScrollTrigger.refresh()` after async media**: Images, fonts, and embedded demos shift heights after initial parse. Refresh triggers on `load` (and after font/media readiness) so pin start/end markers never drift.
- **Memory leaks in React / Next.js SPAs**: Always wrap animations in `gsap.context()` / `gsap.matchMedia()` and return cleanup (`mm.revert()`, `ctx.revert()`, `lenis.destroy()`) so route changes leave zero orphan triggers.
- **Hiding above-the-fold text for reveal animations**: Act 01 must remain readable immediately on first paint—never leave the hero stuck at `opacity: 0` if JS lags.
