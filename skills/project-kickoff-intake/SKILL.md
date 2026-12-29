---
name: project-kickoff-intake
description: Single-message new-project kickoff intake with a mandatory 4-mode landing page choice (cinematic scroll, classic, catalog/portfolio, or no-landing app) mapped to q-yay-router. Skip for small edits.
---

# Project Kickoff Intake (Router Optimizer)

Collect only the high-signal project context needed so **`q-yay-router`** picks the exact right skills, templates, design tokens, and security guardrails instead of guessing or building generic AI defaults.

## When to Use (and When to Skip)

- **Use** when the user starts a **brand-new project** (e.g., *"build me a web app for my business"*, *"make a landing page"*, *"create a new dashboard"*) and key choices (industry, device focus, visual style, language, auth, or features) are unspecified.
- **Skip** for bug fixes, targeted tweaks, codebase mapping (`codegraph-local-indexing`), single-component edits, or briefs that already specify these details.
- **One-message rule**: Ask all missing questions **in one compact, easy-to-answer message** with selectable examples. Never stretch intake into 4-5 back-and-forth turns.
- **Respect "up to you"**: If the user says *"you decide"* or leaves optional items blank, state your sensible defaults in 1-2 lines, present the blueprint, and proceed.

## Mandatory Landing Page Mode Gate (Ask Whenever Unspecified)

Whenever the user asks to build a **new app, product website, or landing page** and has **not** specified the landing page format, you **MUST** ask them to choose one of these 4 locked options before designing or writing code:

1. **Cinematic scroll storytelling** — film-like narrative where scrolling acts as the camera (*cerita sinematik, scroll jadi kamera film*)
2. **Classic landing page (*Landing page klasik*)** — `Hero -> Features -> Pricing -> CTA`
3. **Catalog / portfolio landing page (*Landing page katalog/portofolio*)** — visual grid, showcase cards, & category browsing
4. **No landing page (*Tanpa landing page — langsung app/dashboard*)** — go straight into the application workspace, login, or dashboard

## 9-Point New Project Kickoff Checklist

Ask only the items not already answered in the user's prompt:

1. **Business / Project Type & Goal**: What kind of product is this and what is its #1 job? *(e.g., F&B / cafe menu & ordering, SaaS dashboard, company profile, e-commerce/catalog, booking/reservation, internal admin panel, landing page, 3D/creative showcase)*
2. **Landing Page Mode *(Mandatory if unspecified)***: Pick one of the 4 locked options above (*Cinematic scroll storytelling* / *Classic landing page* / *Catalog/portfolio* / *No landing page — direct app/dashboard*).
3. **Primary Users & Device Focus**: Who uses it most, and where? *(Mobile-first thumb zone, desktop-first workspace, or balanced responsive)*
4. **Language & Copy Tone**: UI language and voice? *(Indonesian, English, or bilingual; formal corporate, warm casual, or bold playful)*
5. **Visual Direction & Brand Identity**: Preferred look and any existing assets? *(Clean minimal light, dark tech, soft neumorphic, glassmorphism, neo-brutalism, claymorphism; logo, brand hex colors, preferred font. Default: 2 base colors + 1 small accent, zero decorative purple gradients)*
6. **Authentication & Security Level**: Who needs to log in? *(Public no-login, email/password, password + 6-digit OTP, Google OAuth, owner/admin PIN vault, or `/admin` behind VPN/Zero-Trust)*
7. **Key Features & Data Scope**: Which special flows are needed in v1? *(File uploads, checkout/payments, big searchable tables/pagination, draggable dashboard widgets, onboarding checklist, caching)*
8. **Tech Stack / Environment**: Existing repo or greenfield? *(Specific framework like Next.js / Astro / Laravel / React / static HTML, or let `vibe-coding-framework-selector` recommend)*
9. **Delivery Mode**: How do you want to start? *(Blueprint/storyboard approval first vs direct working code)*

## Ready-to-Send Intake Template (Adapt to User's Language)

Ask only the missing lines (translate naturally to Bahasa Indonesia when the user prompts in Indonesian):

```text
Before I route the best skills and start building, quick kickoff details so the result fits your project:
1. Project type & #1 goal: (e.g., cafe QR ordering / SaaS dashboard / company profile / e-commerce / internal admin)
2. Landing page mode:
   - Cinematic scroll storytelling (film-like narrative, scroll acts as the camera)
   - Classic landing page (Hero -> Features -> Pricing -> CTA)
   - Catalog / portfolio landing page (visual grid & showcase cards)
   - No landing page (go straight to app / dashboard)
3. Main device: Mobile-first, desktop-first, or both?
4. UI language & tone: (Indonesian / English / bilingual; formal / casual / playful)
5. Visual style & brand colors: (minimal light / dark tech / neo-brutalism / glass / soft UI + hex colors or font if any)
6. Login & security: (no login / email+password / OTP / admin PIN)
7. Special features in v1: (file upload / payments / large table / dashboard / onboarding / none yet)
8. Stack: (existing framework or let me recommend?)
Reply briefly or write "default" for any item you want me to choose.
```

## Router Optimization Map (Answers -> Exact Skills to Load)

Once the user answers, pass the summary straight into **`q-yay-router`** and load **only the 1-3 highest-impact skills** for the current step:

| User Answer Signal | Route Directly To (`skills/`) |
| :--- | :--- |
| Landing Mode 1: Cinematic scroll storytelling | `../cinematic-scroll-storytelling/SKILL.md` + `../anti-slop-ui/SKILL.md` |
| Landing Mode 2: Classic landing page (`Hero -> Features -> Pricing -> CTA`) | `../anti-slop-ui/SKILL.md` + `../premium-web-effects/SKILL.md` (+ `../premium-web-effects/references/button-styles.md`) |
| Landing Mode 3: Catalog / portfolio landing page | `../anti-slop-ui/SKILL.md` + `../ui-pagination-patterns/SKILL.md` (or `../premium-web-effects/SKILL.md`) |
| Landing Mode 4: No landing page (direct app / dashboard) | `../saas-webapp-ui-patterns/SKILL.md` + `../desktop-navigation-patterns/SKILL.md` (or `../mobile-app-feel-ui/SKILL.md` on mobile) |
| Greenfield / unsure which framework | `vibe-coding-framework-selector` |
| Brand-new UI screen (prevent generic look) | `anti-slop-ui` + `ui-color-and-spacing` |
| Mobile-first / PWA / phone ordering | `mobile-app-feel-ui` (+ `../mobile-app-feel-ui/references/tab-bar-animations.md`) |
| Desktop SaaS / CRM / internal ops panel | `saas-webapp-ui-patterns` + `desktop-navigation-patterns` |
| Landing page / portfolio / marketing showcase | `premium-web-effects` (+ `../premium-web-effects/references/button-styles.md`) |
| Content-only landing / company profile / docs | `vibe-coding-framework-selector` + `premium-web-effects` |
| Forms, checkout validation, error states, or settings | `ux-handoff-checklist` |
| Draggable / customizable widget dashboard | `draggable-dashboard-grid` |
| Async loading, optimistic toggles, or AI progress | `perceived-performance-ux` |
| Responsive overflow / multi-device grid setup | `responsive-layout-foundations` |
| 3D models, CAD, WebGL showcase, or procedural animation | `procedural-3d-sculta-workflow` |
| Login / Register / 6-digit OTP / Admin PIN | `interactive-login-auth-ui` (+ `../interactive-login-auth-ui/templates/preset-*.html` & `../interactive-login-auth-ui/references/better-auth-security.md`) |
| File/image/PDF uploader | `file-upload-ux` |
| Checkout / orders / payments | `idempotent-transactions-prg` + `vibe-coding-security-guard` |
| Large tables / search / exports | `ui-pagination-patterns` + `redis-cache-aside-architecture` |
| Auth, database, API keys, `/admin` routes | `vibe-coding-security-guard` (12 pillars) |
| Existing repo that owner wants explained | `codegraph-local-indexing` (Part B: Floorplan Map) |

## Project Brief Summary Block (Emit Before Building)

After receiving answers, echo a compact 4-6 line **Project Brief** confirming the locked decisions (`Type`, `Landing Mode`, `Device`, `Language`, `Palette/Style`, `Auth`, `Active Skills`) so the user can approve or adjust before code is written.

## Gotchas

- **Interrogating users over trivial edits**: Never trigger this questionnaire when the user asks to fix one button, rename a label, or tweak CSS.
- **Re-asking what the prompt already stated**: Read the prompt first and drop answered questions.
- **Asking 15+ technical jargon questions**: Keep questions plain-language and business-focused; translate them into technical skills internally via the Router Optimization Map above.
- **Ignoring the 1-3 skill cap after intake**: Even on big projects, route sequentially by phase (e.g., Phase 1 layout/colors -> Phase 2 auth -> Phase 3 upload/payments) rather than loading 10 skills at once.
