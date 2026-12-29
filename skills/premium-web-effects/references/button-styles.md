# 8 High-Craft Button Styles (Copy-Paste CSS Catalog)

Use **at most 1 decorative button style per product** so primary actions feel distinctive without turning into visual clutter.

## Shared Ergonomic & Accessibility Base (Mandatory for All 8)

- Height: `min-height: 44px` (`48px` preferred on mobile primary CTAs).
- Contrast: Text-to-surface contrast MUST meet WCAG AA (`>= 4.5:1`).
- States: Every button MUST style `:hover`, `:active`, `:focus-visible`, and `:disabled`.

```css
.btn-base {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  gap: 8px;
  min-height: 46px;
  padding: 0 20px;
  font: 600 15px/1 system-ui, -apple-system, sans-serif;
  border-radius: 12px;
  cursor: pointer;
  user-select: none;
  transition: transform 160ms cubic-bezier(0.22, 1, 0.36, 1), box-shadow 160ms ease, background-color 160ms ease;
}

.btn-base:focus-visible {
  outline: 2px solid #0284c7;
  outline-offset: 3px;
}

.btn-base:disabled {
  opacity: 0.5;
  cursor: not-allowed;
  pointer-events: none;
}
```

---

## 01. Soft UI (Neumorphism)

Best on soft off-white (`#e6ebf2`) or muted slate surfaces (never pure `#ffffff`).

```css
.btn-soft {
  background: #e6ebf2;
  color: #1e293b;
  border: 0;
  box-shadow: 6px 6px 14px #c5cdd8, -6px -6px 14px #ffffff;
}
.btn-soft:hover { box-shadow: 4px 4px 10px #c5cdd8, -4px -4px 10px #ffffff; }
.btn-soft:active { box-shadow: inset 4px 4px 8px #c5cdd8, inset -4px -4px 8px #ffffff; }
```

---

## 02. Glassmorphism

Use **only** over colorful gradients, photos, or dark surfaces (never over plain white backgrounds).

```css
.btn-glass {
  background: rgba(255, 255, 255, 0.16);
  color: #ffffff;
  border: 1px solid rgba(255, 255, 255, 0.32);
  backdrop-filter: blur(12px);
  -webkit-backdrop-filter: blur(12px);
  box-shadow: 0 8px 24px rgba(15, 23, 42, 0.2);
}
.btn-glass:hover { background: rgba(255, 255, 255, 0.24); transform: translateY(-1px); }
.btn-glass:active { transform: translateY(0); }
```

---

## 03. Neo-Brutalism

High-contrast ink border (`2.5px solid #000`) and hard offset shadow (`4px 4px 0 #000`) that presses flush on click.

```css
.btn-brutal {
  background: #fde047;
  color: #09090b;
  border: 2.5px solid #000000;
  border-radius: 6px;
  box-shadow: 4px 4px 0 #000000;
}
.btn-brutal:hover { transform: translate(-1px, -1px); box-shadow: 5px 5px 0 #000000; }
.btn-brutal:active { transform: translate(3px, 3px); box-shadow: 1px 1px 0 #000000; }
```

---

## 04. Claymorphism

Playful 3D pill with large radius, inner top-left highlight, inner bottom-right shade, and soft outer drop shadow.

```css
.btn-clay {
  background: #38bdf8;
  color: #082f49;
  border: 0;
  border-radius: 9999px;
  box-shadow:
    0 12px 24px rgba(14, 165, 233, 0.35),
    inset 4px 4px 8px rgba(255, 255, 255, 0.55),
    inset -4px -6px 10px rgba(2, 132, 199, 0.45);
}
.btn-clay:hover { transform: translateY(-2px); }
.btn-clay:active { transform: translateY(1px) scale(0.98); }
```

---

## 05. Animated Gradient Border (AI / Magic Actions)

Smooth rotating conic-gradient ring powered by `@property --angle`. Pause rotation under `prefers-reduced-motion`.

```css
@property --angle {
  syntax: "<angle>";
  initial-value: 0deg;
  inherits: false;
}

.btn-ai-border {
  position: relative;
  color: #f8fafc;
  border: 2px solid transparent;
  background:
    linear-gradient(#0f172a, #0f172a) padding-box,
    conic-gradient(from var(--angle), #38bdf8, #818cf8, #f472b6, #38bdf8) border-box;
  animation: spin-border 3.5s linear infinite;
}
.btn-ai-border:hover { transform: translateY(-1px); }
.btn-ai-border:active { transform: translateY(0); }

@keyframes spin-border {
  to { --angle: 360deg; }
}

@media (prefers-reduced-motion: reduce) {
  .btn-ai-border { animation: none; }
}
```

---

## 06. Tactile 3D (Physical Keycap Press)

Bottom lip shadow (`0 5px 0`) sinks physically (`translateY(4px)`) when pressed.

```css
.btn-3d {
  background: #10b981;
  color: #022c22;
  border: 0;
  box-shadow: 0 5px 0 #047857;
}
.btn-3d:hover { background: #34d399; }
.btn-3d:active {
  transform: translateY(4px);
  box-shadow: 0 1px 0 #047857;
}
```

---

## 07. Ghost Fill (Sliding Hover Fill)

Minimal outline button that fills cleanly from the bottom-left on hover without layout shift.

```css
.btn-ghost-fill {
  position: relative;
  overflow: hidden;
  z-index: 1;
  background: transparent;
  color: #0f172a;
  border: 1.5px solid #0f172a;
}
.btn-ghost-fill::before {
  content: "";
  position: absolute;
  inset: 0;
  z-index: -1;
  background: #0f172a;
  transform: scaleX(0);
  transform-origin: left;
  transition: transform 220ms cubic-bezier(0.22, 1, 0.36, 1);
}
.btn-ghost-fill:hover,
.btn-ghost-fill:focus-visible { color: #ffffff; }
.btn-ghost-fill:hover::before,
.btn-ghost-fill:focus-visible::before { transform: scaleX(1); }
.btn-ghost-fill:active { transform: scale(0.98); }

@media (prefers-reduced-motion: reduce) {
  .btn-ghost-fill::before { transition: none; }
}
```

---

## 08. Retro Pixel

Sharp `border-radius: 0` with stepped pixel shadow and crisp click depression for arcade or nostalgic themes.

```css
.btn-pixel {
  background: #f97316;
  color: #09090b;
  border: 0;
  border-radius: 0;
  font-family: ui-monospace, SFMono-Regular, Menlo, monospace;
  text-transform: uppercase;
  letter-spacing: 0.04em;
  box-shadow:
    inset -4px -4px 0 #c2410c,
    inset 4px 4px 0 #fdba74,
    0 -4px 0 #18181b,
    0 4px 0 #18181b,
    -4px 0 0 #18181b,
    4px 0 0 #18181b;
}
.btn-pixel:active {
  transform: translateY(2px);
  box-shadow:
    inset 4px 4px 0 #c2410c,
    0 -4px 0 #18181b,
    0 4px 0 #18181b,
    -4px 0 0 #18181b,
    4px 0 0 #18181b;
}
```
