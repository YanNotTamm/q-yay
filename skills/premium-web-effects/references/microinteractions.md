# Premium Web Effects & Micro-Interactions Reference

Compact implementation notes companion for `premium-web-effects`.

## Performance Guardrails

- Animate only GPU-composited properties (`transform`, `opacity`, `clip-path`).
- Keep micro-interactions snappy (`150ms-300ms` with `cubic-bezier(0.22, 1, 0.36, 1)`).
- Always provide `@media (prefers-reduced-motion: reduce)` fallback.
- Use at most 1 hero visual centerpiece library (Vanta.js, Rough Notation, or Lottie) per landing page.

## External Libraries Referenced

- **Vanta.js** (`https://www.vantajs.com`): Interactive WebGL/Three.js animated hero backgrounds.
- **Rough Notation** (`https://roughnotation.com`): Hand-drawn SVG underline, circle, and highlight annotations.
- **Lottie / LottieFiles** (`https://lottiefiles.com`): Lightweight vector JSON animations.
- **GSAP ScrollTrigger**: Scrollytelling and scroll pinning with responsive `matchMedia()` cleanup.
