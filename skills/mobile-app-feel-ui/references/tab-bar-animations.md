# 6 Animated Bottom Tab Bars (Zero-Dependency Implementation Blueprints)

Explicit, copy-paste-ready HTML, CSS, SVG, and vanilla JS recipes for 6 native-feeling mobile bottom tab bars. Follow the shared contract first, then implement exactly **one** animation preset per app.

## Shared Semantic & Ergonomic Contract (Apply to All 6 Presets)

- **Semantics**: Use `<nav class="tab-bar" role="tablist" aria-label="Primary navigation">` with `<button role="tab" aria-selected="true|false" data-index="0">` children.
- **Touch targets**: Every tab button MUST be at least `44x44px` (bar height `56-64px` + `padding-bottom: env(safe-area-inset-bottom)`).
- **Content clearance**: Add matching `padding-bottom: calc(76px + env(safe-area-inset-bottom))` on `<main>` so page content is never covered.
- **Reduced motion**: Always include `@media (prefers-reduced-motion: reduce)` to swap spring/SVG/bubble motion for an instant opacity/background highlight.

```css
.tab-bar {
  position: fixed;
  left: 0;
  right: 0;
  bottom: 0;
  height: calc(60px + env(safe-area-inset-bottom));
  padding-bottom: env(safe-area-inset-bottom);
  display: flex;
  align-items: center;
  justify-content: space-around;
  background: #ffffff;
  box-shadow: 0 -4px 20px rgba(15, 23, 42, 0.08);
  z-index: 50;
}

.tab-btn {
  position: relative;
  min-width: 48px;
  min-height: 48px;
  border: 0;
  background: transparent;
  display: inline-flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  gap: 2px;
  cursor: pointer;
  color: #64748b;
  -webkit-tap-highlight-color: transparent;
}

.tab-btn[aria-selected="true"] {
  color: #0f172a;
}

@media (prefers-reduced-motion: reduce) {
  .tab-bar *,
  .tab-bar *::before,
  .tab-bar *::after {
    animation-duration: 0.01ms !important;
    transition-duration: 0.01ms !important;
  }
}
```

---

## 01. Sliding Pill (Spring Physics + Velocity Stretch)

A `76px` active capsule glides across tabs using a real spring integrator (`stiffness = 190`, damping ratio `zeta = 0.55`) and stretches horizontally based on velocity while conserving area (`scaleY = 1 / sqrt(scaleX)`).

```css
.tab-pill {
  position: absolute;
  left: 0;
  top: 50%;
  width: 76px;
  height: 40px;
  margin-top: -20px;
  border-radius: 9999px;
  background: rgba(14, 165, 233, 0.14);
  pointer-events: none;
  will-change: transform;
}
```

```js
// Exact spring constants: k = 190 (stiffness), zeta = 0.55 -> c = 2 * zeta * sqrt(k)
const K = 190;
const ZETA = 0.55;
const C = 2 * ZETA * Math.sqrt(K); // ~15.16

let x = 0, v = 0, targetX = 0, lastTime = 0, rafId = 0;

function movePillTo(btn, pill, bar, immediate = false) {
  const barRect = bar.getBoundingClientRect();
  const btnRect = btn.getBoundingClientRect();
  targetX = btnRect.left - barRect.left + btnRect.width / 2 - pill.offsetWidth / 2;

  if (immediate || window.matchMedia("(prefers-reduced-motion: reduce)").matches) {
    x = targetX;
    v = 0;
    pill.style.transform = `translate3d(${x}px, 0, 0) scale(1, 1)`;
    return;
  }
  if (!rafId) {
    lastTime = performance.now();
    rafId = requestAnimationFrame((now) => stepSpring(now, pill));
  }
}
// Call movePillTo(activeBtn, pill, bar, true) on initial mount and window resize.

function stepSpring(now, pill) {
  const dt = Math.min((now - lastTime) / 1000, 0.032);
  lastTime = now;
  const accel = K * (targetX - x) - C * v;
  v += accel * dt;
  x += v * dt;

  const scaleX = 1 + Math.min(Math.abs(v) * 0.0008, 0.45);
  const scaleY = 1 / Math.sqrt(scaleX);
  pill.style.transform = `translate3d(${x}px, 0, 0) scale(${scaleX}, ${scaleY})`;

  if (Math.abs(targetX - x) > 0.2 || Math.abs(v) > 0.2) {
    rafId = requestAnimationFrame((t) => stepSpring(t, pill));
  } else {
    x = targetX;
    v = 0;
    pill.style.transform = `translate3d(${x}px, 0, 0) scale(1, 1)`;
    rafId = 0;
  }
}
```

---

## 02. Liquid Bulge (SVG Gooey Filter with Sharp Foreground Icons)

Uses an SVG gooey filter (`feGaussianBlur stdDeviation="10"` + alpha `feColorMatrix`) to merge a rising `52px` circle (`R = 26px`) with a `56px` bar.

**Critical layer separation rule**: Apply `filter: url(#tab-goo)` **only** to `.liquid-bg` (`z-index: 1`). Render `.liquid-icons` on `z-index: 2` outside the filtered layer so icons stay razor-sharp and never blur.

```html
<svg width="0" height="0" aria-hidden="true" style="position:absolute">
  <defs>
    <filter id="tab-goo">
      <feGaussianBlur in="SourceGraphic" stdDeviation="10" result="blur" />
      <feColorMatrix in="blur" mode="matrix"
        values="1 0 0 0 0  0 1 0 0 0  0 0 1 0 0  0 0 0 22 -9" result="goo" />
      <feComposite in="SourceGraphic" in2="goo" operator="atop" />
    </filter>
  </defs>
</svg>

<nav class="tab-bar liquid-nav" role="tablist" aria-label="Primary navigation">
  <div class="liquid-bg" aria-hidden="true">
    <div class="liquid-bar"></div>
    <div class="liquid-blob" id="liquidBlob"></div>
  </div>
  <div class="liquid-icons">
    <!-- <button role="tab" class="tab-btn">...</button> items live here -->
  </div>
</nav>
```

```css
.liquid-nav { background: transparent; box-shadow: none; }
.liquid-bg {
  position: absolute;
  inset: 0;
  z-index: 1;
  filter: url(#tab-goo);
  pointer-events: none;
}
.liquid-bar {
  position: absolute;
  left: 0; right: 0; bottom: 0;
  height: calc(56px + env(safe-area-inset-bottom));
  background: #0f172a;
}
.liquid-blob {
  position: absolute;
  bottom: calc(22px + env(safe-area-inset-bottom));
  left: 0;
  width: 52px;  /* R = 26px */
  height: 52px;
  border-radius: 50%;
  background: #0f172a;
  transition: transform 380ms cubic-bezier(0.34, 1.4, 0.64, 1);
}
.liquid-icons {
  position: relative;
  z-index: 2;
  width: 100%;
  display: flex;
  justify-content: space-around;
}
.liquid-icons .tab-btn[aria-selected="true"] {
  color: #ffffff;
  transform: translateY(-14px);
  transition: transform 320ms cubic-bezier(0.34, 1.4, 0.64, 1);
}
```

```js
function moveLiquidBlob(btn, blob, bar) {
  const barRect = bar.getBoundingClientRect();
  const btnRect = btn.getBoundingClientRect();
  const x = btnRect.left - barRect.left + btnRect.width / 2 - 26; // half of 52px
  blob.style.transform = `translate3d(${x}px, 0, 0)`;
}
```

---

## 03. Floating Notch (Parabolic Ball Hop + Dynamic SVG Cutout Path)

An active circular badge (`R = 19px`, `38x38px`) hops along a parabolic arc (`yOffset = -Math.sin(Math.PI * t) * 26`) while an SVG background `<path>` recomputes its smooth concave notch every `requestAnimationFrame` with `notchX = ballX`. The active label fades in last (`t >= 0.7`).

```html
<nav class="tab-bar notch-nav" role="tablist" aria-label="Primary navigation">
  <svg class="notch-svg" aria-hidden="true"><path id="notchPath" fill="#ffffff"></path></svg>
  <div class="notch-ball" id="notchBall" aria-hidden="true"></div>
  <!-- <button role="tab" class="tab-btn"><span class="tab-label">Home</span></button> -->
</nav>
```

```css
.notch-nav { background: transparent; box-shadow: none; }
.notch-svg { position: absolute; inset: 0; width: 100%; height: 100%; pointer-events: none; z-index: 0; }
.notch-ball {
  position: absolute; top: 0; left: 0;
  width: 38px; height: 38px; border-radius: 50%;
  background: #0284c7; pointer-events: none; z-index: 1;
}
.notch-nav .tab-btn { z-index: 2; }
```

```js
function buildNotchPath(width, height, notchX) {
  const halfW = 38;
  const depth = 26;
  const left = notchX - halfW;
  const right = notchX + halfW;
  return [
    `M 0 0`,
    `L ${left} 0`,
    `C ${left + 16} 0, ${notchX - 22} ${depth}, ${notchX} ${depth}`,
    `C ${notchX + 22} ${depth}, ${right - 16} 0, ${right} 0`,
    `L ${width} 0 L ${width} ${height} L 0 ${height} Z`
  ].join(" ");
}

function animateNotchHop(startX, endX, barWidth, barHeight, pathEl, ballEl, labelEl) {
  const duration = 420;
  const start = performance.now();

  function frame(now) {
    const t = Math.min((now - start) / duration, 1);
    const ease = 1 - Math.pow(1 - t, 3);
    const ballX = startX + (endX - startX) * ease;
    const yOffset = -Math.sin(Math.PI * t) * 26;

    pathEl.setAttribute("d", buildNotchPath(barWidth, barHeight, ballX));
    ballEl.style.transform = `translate3d(${ballX - 19}px, ${-16 + yOffset}px, 0)`;
    labelEl.style.opacity = t >= 0.7 ? String((t - 0.7) / 0.3) : "0";

    if (t < 1) requestAnimationFrame(frame);
  }
  requestAnimationFrame(frame);
}
```

---

## 04. Icon Fill (Radial Clip-Path + Scale Pop)

Stack two identical `24x24` SVGs inside `.icon-stack`: the base outline icon and the filled active icon clipped by a circular mask that expands from the center (`320ms`) paired with a crisp `scale(1 -> 1.3 -> 1)` pop (`360ms`).

```css
.icon-stack {
  position: relative;
  width: 24px;
  height: 24px;
}

.icon-stack svg {
  position: absolute;
  inset: 0;
  width: 24px;
  height: 24px;
}

.icon-fill {
  color: #0ea5e9;
  clip-path: circle(0% at 50% 50%);
  transition: clip-path 320ms cubic-bezier(0.22, 1, 0.36, 1);
}

.tab-btn[aria-selected="true"] .icon-fill {
  clip-path: circle(75% at 50% 50%);
}

.tab-btn[aria-selected="true"] .icon-stack {
  animation: icon-pop 360ms cubic-bezier(0.34, 1.56, 0.64, 1);
}

@keyframes icon-pop {
  0%   { transform: scale(1); }
  45%  { transform: scale(1.3); }
  100% { transform: scale(1); }
}
```

---

## 05. Expanding Label (Staggered 0s-0.6s Pill Reveal)

Inactive tabs stay compact (`44px` icon-only pills). On selection, the active pill widens (`44px -> 94-116px`) over `0.0s-0.35s`, siblings slide naturally via Flexbox, and the label fades/slides in last (`transition-delay: 0.16s-0.18s`) so text never clips against the expanding border.

```css
.expand-tab {
  height: 44px;
  width: 44px;
  padding: 0 10px;
  border-radius: 9999px;
  display: inline-flex;
  flex-direction: row;
  align-items: center;
  justify-content: flex-start;
  gap: 8px;
  overflow: hidden;
  background: transparent;
  transition:
    width 350ms cubic-bezier(0.22, 1, 0.36, 1),
    background-color 260ms ease;
}

.expand-tab[aria-selected="true"] {
  width: 112px; /* tune between 94px and 116px for label length */
  background: rgba(14, 165, 233, 0.14);
  color: #0284c7;
}

.expand-label {
  white-space: nowrap;
  font-size: 13px;
  font-weight: 600;
  opacity: 0;
  transform: translateX(-6px);
  transition: opacity 180ms ease 0s, transform 180ms ease 0s;
}

.expand-tab[aria-selected="true"] .expand-label {
  opacity: 1;
  transform: translateX(0);
  transition: opacity 220ms ease 0.17s, transform 220ms cubic-bezier(0.22, 1, 0.36, 1) 0.17s;
}
```

---

## 06. Bubble Float (7 Staggered Particles + Auto DOM Cleanup)

On tap, spawn exactly **7 tiny circles** (`4-8px`) from the icon center, staggered by `85ms` (`0s-1.2s` total sequence). Each bubble rises `translateY(-32px)` with slight horizontal jitter over `0.6s`, grows (`scale 0.4 -> 1.1`), pops (`scale 1.45, opacity 0`), and removes itself on `animationend` so DOM nodes never leak.

```css
.tab-bubble {
  position: absolute;
  left: 50%;
  top: 50%;
  border-radius: 50%;
  background: #0ea5e9;
  pointer-events: none;
  animation: bubble-float 600ms cubic-bezier(0.22, 1, 0.36, 1) forwards;
}

@keyframes bubble-float {
  0%   { opacity: 0; transform: translate(-50%, -50%) scale(0.4); }
  25%  { opacity: 0.95; }
  75%  { opacity: 0.9; transform: translate(calc(-50% + var(--dx)), calc(-50% - 26px)) scale(1.1); }
  100% { opacity: 0; transform: translate(calc(-50% + var(--dx)), calc(-50% - 32px)) scale(1.45); }
}
```

```js
function spawnTabBubbles(btn) {
  if (window.matchMedia("(prefers-reduced-motion: reduce)").matches) return;

  for (let i = 0; i < 7; i++) {
    const dot = document.createElement("span");
    const size = 4 + (i % 5); // 4px to 8px
    const dx = ((i % 2 === 0 ? 1 : -1) * (4 + (i * 3) % 12)) + "px";

    dot.className = "tab-bubble";
    dot.style.width = `${size}px`;
    dot.style.height = `${size}px`;
    dot.style.setProperty("--dx", dx);
    dot.style.animationDelay = `${i * 85}ms`;
    dot.addEventListener("animationend", () => dot.remove(), { once: true });
    btn.appendChild(dot);
  }
}
```
