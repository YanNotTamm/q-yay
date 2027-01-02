

# Q-Yay
<p align="center">
  <img src="assets/q-yay-logo.png" alt="Q-Yay Logo" width="240" />
</p>
<p align="center">
  <a href="README.md"><img src="https://img.shields.io/badge/English-Active-0EA5E9?style=for-the-badge" alt="English (Active)" /></a>
  <a href="README.id.md"><img src="https://img.shields.io/badge/Bahasa_Indonesia-Baca_ID-1E293B?style=for-the-badge" alt="Baca dalam Bahasa Indonesia" /></a>
  <img src="https://img.shields.io/badge/Version-v1.15.1-10B981?style=for-the-badge" alt="Version v1.15.1" />
</p>

**Q-Yay (Quality Your Agents Yield)** — **All-in-One, Cross-Agent AI Coding Skills Pack** following the open **Agent Skills (`SKILL.md`)** standard. Built to install once and work across major AI coding agents (**Claude Code**, **OpenAI Codex CLI**, **Gemini CLI**, **Antigravity IDE**, **Cursor**, **Windsurf**, **OpenCode**, **GitHub Copilot**, and `~/.agents/skills`), guided by **anti-bloat**, **zero duplication**, and **production-ready** principles.

---

## What's New in v1.15.1 (Since v1.2.0)

**Q-Yay** holds **38 core skills** (`q-yay-router` + 37 sibling skills), **5 deep reference blueprints**, **16 runnable HTML templates** (5 login/OTP + 11 animated UI micro-interactions), and **zero-dependency validation scripts**.

- **Audit Fine-Tune, 16 Motion-Ready HTML Templates & Validator Hardening (`v1.15.1`)**:
  - Redesigned all **5 `interactive-login-auth-ui/templates/` presets (`preset-a` through `preset-e`)** with rich depth, tactile physics-feel motion, 100% offline SVG/CSS/JS, one-click `Fill demo` helpers, and preserved `betterAuthAdapter` hooks.
  - Polished all **11 `animated-ui-templates/templates/` (`01–11`)** while keeping all original base64 artwork intact — adding `:focus-visible`, `prefers-reduced-motion` + an automatic **`Play Motion Preview`** pill when OS Reduce Motion is enabled, fixed competing `rAF` loops (`05`), drag-to-scrub brightness (`06`), clickable currency conversion odometer (`09`), Euro odometer (`10`), and 4-digit paste + error shake (`11`).
  - Wired 3 orphan skills (`ux-laws-practical`, `named-layout-patterns`, `card-design-variants`) into `q-yay-router` Stage 4, separated external skills from `vendor-skills/`, compressed frontmatter descriptions (**`6868` → `5949 / 7000` chars**), clarified `ux-laws-practical` vs `ux-handoff-checklist`, restructured `local-ai-media-tools`, and expanded `game-builder-3d`.
  - Hardened `scripts/validate.{ps1,sh}` (`vendor-skills/` exclusion parity + router/README coverage checks), synced both READMEs (removed outdated `< 1 MB` claim), and renormalized EOL git index for `install.cmd` & `install.ps1`.

- **Animated Templates, Local AI Media, 3D Game Builder & Flexible Router (`v1.11.0–v1.15.0`)**:
  - **v1.15.0**: Added `animated-ui-templates` (11 ready HTML micro-interaction templates with `prefers-reduced-motion`), `local-ai-media-tools` (WanGP, Forma, NeonClipping, Reanimate, OpenMotion, Render Anything & motion-video pipelines), `game-builder-3d` (OpenGame 3D/voxel/9:16 browser games), flexible stage-based loading in `q-yay-router`, plus pre-release checks, 20 UI motion/UX principles, and Endlessh SSH tarpit guidance.
  - **v1.14.0**: Added `card-design-variants` (15 named card designs) and `web-performance-diagnosis` (measure DNS/TCP/TLS/TTFB/transfer/render before fixing).
  - **v1.13.0**: Added `ux-laws-practical` (7 measurable UX law checks) and `named-layout-patterns` (bento grid, marquee, sticky stacking cards).
  - **v1.12.0**: Added `design-system-governance`, `ui-audit-master` (6-section A-F audit incl. TV dashboards), and `csr-vs-ssr`.

- **3 New Research, Media & Distribution Skills + 3 Vendor Submodules (`v1.10.0`)**:
  - Added `web-research-specialist` (5-phase research workflow, 4-tier source authority, triangulation, recency/version stamps, zero fabricated URLs/claims).
  - Added `mira-video-transcript` (adapted from **`Mira-AI-Tools/mira-skill`**, MIT) + `vendor-skills/mira-skill` for TikTok, Instagram Reels/carousels, YouTube, Pinterest, X, Facebook, and web links via Mira MCP (`parse_video`, `get_result`, `get_account`).
  - Added `social-media-distribution-postiz` (original MIT skill) + `vendor-skills/postiz-agent` (AGPL-3.0) & `vendor-skills/postiz-content-skills` (MIT) for scheduling posts across 28+ channels via Postiz CLI/MCP with draft-first approval gates and optional SEO-to-Shorts pipeline.
  - Added Router Stages **14–16** in `q-yay-router` (17 dev stages), updated `.gitmodules` (24 submodules), and expanded `install-external.sh` (26 curated upstream projects).

- **New `cinematic-scroll-storytelling` Skill & Locked 4-Mode Landing Page Gate (`v1.9.0`)**:
  - Added `cinematic-scroll-storytelling` (adapted from **Meng To / `MengTo/Skills`**, MIT) with the fixed **6-act scene structure** (*Hook -> Problem -> 3–5 Solution Scenes -> Real Proof -> Climax -> Final CTA*), **GSAP `ScrollTrigger` pin+scrub + Lenis**, layered parallax, chapter progress indicator, 5 mandatory guardrails (`prefers-reduced-motion` static readability, WCAG AA text contrast over visuals, `anti-slop-ui` rules, zero fabricated proof, per-scene mobile & desktop screenshots), and blueprint-first modular workflow.
  - Locked the **4-Option Landing Page Mode Gate** inside `project-kickoff-intake` so every new app/landing request with an unspecified format asks first: *Cinematic scroll storytelling*, *Classic landing page*, *Catalog/portfolio*, or *No landing page (direct app/dashboard)*.
  - Wired `vendor-skills/mengto-skills` into `.gitmodules` (21 submodules) and `install-external.sh` (23 curated upstream projects).
  - Added the **bilingual EN/ID interactive installer wizard** (`--wizard` / `-Wizard`, `--lang en|id` / `-Lang en|id`, and `--yes` / `-Yes`) to `install.sh` and `install.ps1`.

- **Leaner Context Budget & Zero-Bloat Installer (`v1.8.0`)**:
  - Compressed all 24 `SKILL.md` frontmatter descriptions by **~58%** to prevent context-budget exclusion in agents with large skill packs.
  - Upgraded `install.sh` and `install.ps1` with **smart agent auto-detection** across 13 standard paths (including `~/.gemini/config/skills`, `~/.agents/skills`, `~/.copilot/skills`, and `~/.config/opencode/skills`), **`--router-only` / `-RouterOnly`** Zero-Bloat mode (via `.q-yay-root`), **`--project <dir>`**, **`--uninstall`**, **`--list`**, **`--all-agents`**, **`--copy`**, and **`--show-external`**.
  - Fixed **Better Auth** OTP sign-in docs (`sendVerificationOtp` -> `signIn.emailOtp` + missing OTP rate limits & `allowedAttempts: 5`), added **Webhook HMAC** & **Mass-Assignment / IDOR** guards in `vibe-coding-security-guard`, fixed **WCAG AA contrast** (`>= 4.5:1`) & **`375px` mobile overflow** across templates/buttons, added `in-flight` submit guards, aligned `tab-bar-animations.md` z-index/clearance with `mobile-ui-patterns.md`, added **Astro** to `vibe-coding-framework-selector`, and shipped `scripts/validate.{sh,ps1}`.

- **New `project-kickoff-intake` Skill (`v1.7.0`)**: Single-message new-project discovery questionnaire (business type, device focus, UI language, visual style/colors, auth/security, core features, stack) with a Router Optimization Map so `q-yay-router` picks the exact right skills from Turn 1.
- **New `anti-slop-ui` Skill (`v1.6.0`)**: 6-term precision UI framework (*Visual Hierarchy*, *8px Spacing System*, *3-size Type Scale*, *Semantic Color*, *Thumb Zone `>= 44px`*, *150-300ms Micro-Interaction*), explicit anti-slop bans, a 6-question self-audit, and 2 copy-paste prompts (new UI build & existing UI audit).
- **New `file-upload-ux` Skill (`v1.5.0`)**: Blueprint-first zero-guessing uploader standard with drag-over glow, per-file `%` + ETA progress, independent multi-file queue, in-place Retry & Cancel, pre-upload validation, thumbnail receipts, mobile `>= 48px` picker, and 5-state mobile/desktop screenshot QA.
- **Human-Language Codebase Floorplan Map (`v1.5.0`)**: Added **Part B** to `codegraph-local-indexing` to map any repo like a house floorplan (*Living Room*, *Kitchen*, *Warehouse*, *Front Door*) grounded strictly in real files, flagging AI-app blind spots, and ending with a 5-line owner summary + open questions.
- **5 Runnable Login HTML Templates + Better Auth Security (`v1.4.0`)**: Added zero-dependency `templates/preset-a` through `preset-e` HTML files inside `interactive-login-auth-ui` with `betterAuthAdapter` hooks and a full `references/better-auth-security.md` guide (`rateLimit`, `trustedOrigins`, `HttpOnly`+`Secure` cookies, anti-enumeration, `/admin` isolation).
- **6 Core Skill Upgrades (`v1.3.0`)**:
  - `vibe-coding-security-guard`: **Pillar #12** (*Admin Surface Hardening & Sensitive Paths* via VPN / Zero-Trust / IP allowlist).
  - `mobile-app-feel-ui`: `references/tab-bar-animations.md` (**6 animated bottom tab bar** HTML/CSS/SVG/JS blueprints).
  - `ui-color-and-spacing`: **Part D** (*`inside < outside` gap rules*, invisible `line-height` half-leading math, uniform list rhythm, and CSS `text-box: trim-both`).
  - `premium-web-effects`: `references/button-styles.md` (**8 copy-paste CSS button styles**).
  - `ux-handoff-checklist`: *Form Sign-Up & Input Ergonomics* (`min-height: 48px`, `font-size: 16px`, mark `(Optional)` only).
  - `saas-webapp-ui-patterns`: **Pattern #8** (*Empty-State Onboarding Checklists* + Driver.js, Shepherd.js, Midone UI, and Intro.js licensing notes).

See [`CHANGELOG.md`](CHANGELOG.md) for the complete version history.

---

## Installation (Cross-Agent, Plug-and-Play)

### Option 1 (Fastest): 1-Command Cross-OS Install via `npx skills`

```bash
npx skills add YanNotTamm/q-yay
```

*Need only specific standalone skills?* Run `npx skills add YanNotTamm/q-yay --skill <skill-name>` (for example `lean-engineering-workflow` or `vibe-coding-security-guard`; note that `q-yay-router` requires sibling core skills).

### Option 2: Clone Repo & Launch Interactive EN/ID Wizard

The installer automatically detects installed AI coding agents across 13 standard global skill directories (`~/.claude/skills`, `~/.codex/skills`, `~/.gemini/skills`, `~/.gemini/config/skills`, `~/.gemini/antigravity/skills`, `~/.cursor/skills`, `~/.windsurf/skills`, `~/.codeium/windsurf/skills`, `~/.opencode/skills`, `~/.config/opencode/skills`, `~/.copilot/skills`, `~/.agents/skills`, and `~/.config/agents/skills`). Each code block below is **safe to copy & paste as-is** (no inline comments):

**Windows (CMD or PowerShell — no Admin or ExecutionPolicy setup required):**

```cmd
git clone https://github.com/YanNotTamm/q-yay.git
cd q-yay
.\install.cmd
```

**macOS / Linux / Git Bash:**

```bash
git clone https://github.com/YanNotTamm/q-yay.git
cd q-yay
./install.sh
```

The wizard clears the screen, shows the Q-Yay logo, lets you pick **English** or **Bahasa Indonesia**, and asks which install mode you want.

<details>
<summary>Optional non-interactive CLI flags (skip wizard)</summary>

| Goal | macOS / Linux / Git Bash | Windows (CMD / PowerShell) |
| :--- | :--- | :--- |
| Zero-Bloat (`q-yay-router` only) | `./install.sh --lang en --router-only` | `.\install.cmd -Lang en -RouterOnly` |
| Install all 38 core skills | `./install.sh --lang en --yes` | `.\install.cmd -Lang en -Yes` |
| Install into one project folder | `./install.sh --project /path/to/app --router-only` | `.\install.cmd -Project C:\path\to\app -RouterOnly` |
| Install specific skills only | `./install.sh q-yay-router lean-engineering-workflow` | `.\install.cmd q-yay-router lean-engineering-workflow` |
| Also download 24 `vendor-skills/` repos | `./install.sh --with-vendor` | `.\install.cmd -WithVendor` |
| Update repo & link new skills | `./install.sh --update` | `.\install.cmd -Update` |
| List all 38 skills | `./install.sh --list` | `.\install.cmd -List` |
| Uninstall Q-Yay cleanly | `./install.sh --uninstall` | `.\install.cmd -Uninstall` |

*Prefer invoking PowerShell directly?* Replace `.\install.cmd` with `powershell -NoProfile -ExecutionPolicy Bypass -File .\install.ps1`.

</details>

> **About `vendor-skills/`:** To respect upstream licenses, attribution, and commit history, the 24 upstream repositories inside `vendor-skills/` are registered as **Git Submodules** (`.gitmodules`). Initial clones only download the **Q-Yay** core; pass `--with-vendor` / `-WithVendor` only when you need full scripts, datasets, or assets from the upstream repositories.

### Option 3: External Tools, Skills & MCPs (Optional)

To view the official installation commands for all 26 curated upstream/external projects (MCP servers, pentest CLIs, scroll libraries, 3D visualization tools, etc.):

```bash
chmod +x install-external.sh
./install-external.sh
```

### Updating Q-Yay (When New Skills Arrive)

- **Clone + installer users** (updates repo via `git pull --ff-only`, links any newly added skills, preserves `--router-only` mode, and syncs `vendor-skills/` if already initialized):
  - macOS / Linux / Git Bash: `./install.sh --update`
  - Windows: `.\install.cmd -Update` (or `.\install.ps1 -Update`)
- **`npx skills` users**: Re-run `npx skills add YanNotTamm/q-yay` (or `npx skills update`).

---

## Quick Start with `q-yay-router`

With [`skills/q-yay-router/SKILL.md`](skills/q-yay-router/SKILL.md), in any project you only need to tell your AI coding agent:

> **"Use q-yay-router to build feature X"**

The agent automatically identifies the development stage and opens the **most relevant skill directories for each stage, flexibly (`skills/`) & upstream assets (`vendor-skills/`)**, keeping context lean and focused.

Quick example prompts:
- *"Use q-yay-router to design a secure checkout & payment flow."*
- *"Use q-yay-router to polish our SaaS dashboard UI and refine the OTP login screen."*
- *"Use q-yay-router to run a pre-deploy security audit and browser testing."*

---

## Catalog of 38 Skills in Q-Yay (1 Router + 37 Core Skills)

| No | Skill Name | Category | Primary Focus |
| :--- | :--- | :--- | :--- |
| 00 | `q-yay-router` | Orchestrator / Router | Master orchestrator & directory map (17 dev stages) that automatically opens the most relevant skills per stage, flexibly in `skills/` and assets in `vendor-skills/` |
| 01 | `mobile-app-feel-ui` | Frontend / Mobile UI | 12 mobile app patterns + **6 animated bottom tab bar blueprints** (Sliding Pill, Liquid Bulge, Floating Notch, Icon Fill, Expanding Label, Bubble Float), safe-area & `100dvh` |
| 02 | `premium-web-effects` | Frontend / Polish & Motion | 16 micro-interaction & tactile effects, **8 copy-paste button styles** (Soft UI, Glassmorphism, Neo-brutalism, Claymorphism, AI Gradient Border, Tactile 3D, Ghost Fill, Retro Pixel), *Scroll Pinning*, *Parallax*, plus Vanta.js, Rough Notation & Lottie |
| 03 | `ux-handoff-checklist` | UX / Usability & Audit | 4 UX Laws (Jakob, Fitts, Proximity, Miller), borderless separation, sign-up/form input ergonomics (`48px` height, mark `(Optional)` only), 3-pillar error handler, AI-UI polish, & 5 Settings rules |
| 04 | `ui-pagination-patterns` | UI & Backend / Pagination | Matrix of 8 UI pagination styles + backend optimization (*time-range filter*, composite cursor/keyset pagination, *sargable* SQL half-open date ranges, async export) |
| 05 | `draggable-dashboard-grid` | UI Interactions / Dashboard | Modular 12-column CSS Grid with FLIP spring reflow, Widget Palette, ghost snap placeholder, and `touch-action: none` |
| 06 | `visual-layout-escape-hatch` | Workflow / Visual Layouting | Clean `:root` tokens and an escape hatch to the **Recto** visual canvas when stuck in 2+ rounds of *pixel tweaking* |
| 07 | `interactive-login-auth-ui` | UI Patterns / Authentication | 5 interactive login & OTP design presets with **runnable HTML templates** (`templates/preset-*.html`) + hardened **Better Auth** security integration (`references/better-auth-security.md`) |
| 08 | `lean-engineering-workflow` | Engineering / Vibe Coding | 7 discipline pillars (Grill Before Build, Laziness Protocol, Guard Clauses, S.O.L.I.D., anti-Fat Controller, TDD, Prove It Works, `antislop` + `DESIGN.md`, token efficiency) |
| 09 | `ui-selection-controls` | UI Components / Inputs | Quick formula for choosing 8 selection & action components (Segmented Control, Select, Combobox, Multi-Select, Context Menu, Command Palette `Cmd+K`) |
| 10 | `responsive-layout-foundations` | Frontend / Responsive CSS | Viewport meta, Mobile-First `@media`, Intrinsic Grid, `@container`, fluid `clamp()` WCAG 1.4.4, `min-width: 0`, and `overflow-x: clip` |
| 11 | `desktop-navigation-patterns` | UI Architecture / Desktop Nav | Matrix of 7 desktop navigation patterns + 8 sidebar menu styles (Overlay, Push, Reveal, Icon Rail, Expanding Rail, Accordion, Two-Level, Floating) |
| 12 | `ui-color-and-spacing` | UI Design System | 4 color levels, 60-30-10, tinted neutrals, 8pt spacing, precision gap rules (invisible `line-height` half-leading & `text-box: trim-both`), *Concentric Corner Radius*, *Softer Shadows*, `tabular-nums`, & uniform icons |
| 13 | `perceived-performance-ux` | UX Psychology / Async UX | 5 *Perceived Performance* patterns (Skeleton, Optimistic UI + rollback, Undo Send, Labor Illusion, Deliberate Verification) + 16 code-based loaders |
| 14 | `procedural-3d-sculta-workflow` | 3D / Headless Pipeline | Pure-Rust `wrong.systems` 3D pipeline (`Sculta`, `Hullyeah`, `BoneDry`, `Jolteon`) via `sculta-mcp` + GLB export routing to Three.js vs Blender/Mixamo |
| 15 | `redis-cache-aside-architecture` | Backend / Caching | Redis *Cache-Aside* pattern (RAM vs Disk) with TTL, invalidation, *cache stampede* prevention, and *graceful fallback* |
| 16 | `codegraph-local-indexing` | Dev Tools / MCP Token Saver | **CodeGraph** (100% local SQLite MCP knowledge graph) for token savings + read-only **Human-Language Codebase Floorplan Map** (*denah rumah*) with AI blind-spot flags |
| 17 | `vibe-coding-security-guard` | Security / AppSec & AI Safety | 12 AppSec pillars (incl. `/admin` & sensitive-path hardening via VPN/Zero-Trust/IP allowlist), OWASP A04:2025, XSS/CSRF/Path Traversal/Clickjacking/Webhook HMAC/Mass-Assignment mitigation, **OpenHack** testing, & 4 anti-prompt-injection guardrails |
| 18 | `vibe-coding-framework-selector` | Architecture / Tech Stack | Platform-based stack selection guide (Astro, Astro, Next.js, TanStack, Vite + React SPA + folder layout, Laravel + Filament, Expo, Flutter, Tauri) |
| 19 | `idempotent-transactions-prg` | Backend / Payment Safety | 3-layer anti-double-charge protection: frontend button lock, HTTP `303 See Other` PRG, and atomic server `Idempotency-Key` |
| 20 | `saas-webapp-ui-patterns` | UI Architecture / SaaS UI | Matrix of 8 SaaS workspace patterns (*Modal vs Side Drawer*, *Bulk Actions*, *Inline Edit*, *Kanban Board*, *Data Table*, *Tooltip*, & *Empty-State Onboarding Checklists / Product Tours*) |
| 21 | `file-upload-ux` | UI & Async UX / Uploads | Blueprint-first zero-guessing file uploader: drag-over glow, per-file `%` + ETA, independent multi-file queue, in-place Retry & Cancel, pre-upload validation, thumbnails, & 5-state mobile/desktop QA |
| 22 | `anti-slop-ui` | UI Quality / Anti-Slop Audit | 6-term precision UI framework (Visual Hierarchy, 8px Spacing, 3-size Type Scale, Semantic Color, Thumb Zone, 150-300ms Micro-Interaction), explicit bans, 6-question audit, & 2 copy-paste prompts |
| 23 | `project-kickoff-intake` | Orchestration / Kickoff | Single-message new-project intake with mandatory **4-option Landing Page Mode gate** (*Cinematic scroll*, *Classic*, *Catalog/portfolio*, or *No landing page*) mapped to `q-yay-router` |
| 24 | `cinematic-scroll-storytelling` | Frontend / Scrollytelling | 6-act film-like scroll landing pages (storyboard gate, GSAP `ScrollTrigger` pin+scrub + Lenis, layered parallax, chapter indicator, reduced-motion, contrast, anti-slop, honest proof, & per-scene QA) |
| 25 | `web-research-specialist` | Research / Verification | Structured evidence-first web research (query decomposition, 4-tier source authority, multi-source triangulation, recency/version stamps, conflict reporting, cited synthesis, & zero fabricated URLs) |
| 26 | `mira-video-transcript` | Media / Video Transcript | Transcribe and extract structured info from TikTok, Instagram Reels/carousels, YouTube, Pinterest, X, Facebook, & web links via Mira MCP (`parse_video`, `get_result`, `get_account`; adapted from `Mira-AI-Tools/mira-skill`, MIT) |
| 27 | `social-media-distribution-postiz` | Growth / Distribution | Plan, draft, approve, and schedule multi-platform social posts across 28+ channels via Postiz CLI/MCP + optional SEO-to-Shorts pipeline with strict publish gates (`postiz-agent` / `postiz-content-skills`) |
| 28 | `design-system-governance` | UI System / Governance | Rules & governance beyond component libs: `45-75ch` copy, 5 input & 3 checkbox states, toast/banner/modal, form defaults, docs sync |
| 29 | `ui-audit-master` | UI QA / Master Audit | Full 6-section A-F UI audit (`Pass/Fail/N/A` + evidence) covering hierarchy, design system, flows/trust, mobile, **TV dashboards (`1920x1080`)**, & governance |
| 30 | `csr-vs-ssr` | Architecture / Rendering | Choose CSR, SSR, SSG, or ISR/Hybrid by SEO, first paint, interactivity, link previews, real-time privacy, and server cost |
| 31 | `ux-laws-practical` | UI/UX / Practical Laws | Seven testable UX laws: card peek (Closure), backdrop dimming (Figure & Ground), anti-banner alerts, autofill (Parkinson), connected steppers, few-options-first (Choice Overload), show-3-then-see-all (Hick's Law) |
| 32 | `named-layout-patterns` | UI / Layout Vocabulary | Name the pattern, not "make it cool": bento grid for features, marquee for logos/testimonials, sticky stacking cards for steps, with mobile and reduced-motion fallbacks |
| 33 | `card-design-variants` | UI / Card Vocabulary | 15 named card designs (simple, outline, accent, stacked, floating, split, fold, ticket, dashed, offset, glass, gradient, inset, cut-corner, glow) chosen by content job, one expressive variant per screen |
| 34 | `web-performance-diagnosis` | Performance / Diagnosis | Measure where time goes (DNS, connection, TLS, TTFB, transfer, rendering) with repeat runs on one network, then fix the largest phase first |
| 35 | `animated-ui-templates` | Frontend / Micro-Interactions | 11 self-contained animated HTML templates (drinks, drag-drop upload, travel, day-night toggle, zipper onboarding, smart home, AI factory, watch rings, banking, budget, OTP) with `prefers-reduced-motion` |
| 36 | `local-ai-media-tools` | Media / Local AI Tools | Free local AI media engines (WanGP, Forma, NeonClipping, Reanimate, OpenMotion, Render Anything), motion-video pipelines, 3D/motion libraries & companion utilities with honest GPU/VRAM specs |
| 37 | `game-builder-3d` | 3D / Browser Games | Playable 3D, voxel, and 9:16 browser game prototypes using OpenGame (`nexu-io/opengame`, Apache-2.0) templates, MCP QA tools, headless Chrome tests, and MP4 trailers |

---

## Directory Structure

```text
q-yay/
├── assets/
│   └── q-yay-logo.png
├── README.md                         # Primary documentation (English)
├── README.id.md                      # Bahasa Indonesia documentation
├── CHANGELOG.md
├── LICENSE
├── .gitmodules                       # Submodules to 24 upstream repos (vendor-skills/)
├── install.sh                        # macOS / Linux / Git Bash installer
├── install.cmd                       # Windows launcher (avoids ExecutionPolicy prompt)
├── install.ps1                       # Windows PowerShell installer (no Admin required)
├── install-external.sh
├── scripts/
│   ├── validate.sh                   # Repository validator (macOS / Linux / Git Bash)
│   └── validate.ps1                  # Repository validator (Windows PowerShell)
├── skills/
│   ├── q-yay-router/                 # Master Orchestrator & skill directory map
│   │   └── SKILL.md
│   ├── mobile-app-feel-ui/
│   │   ├── SKILL.md
│   │   └── references/
│   │       ├── mobile-ui-patterns.md
│   │       └── tab-bar-animations.md
│   ├── premium-web-effects/
│   │   ├── SKILL.md
│   │   └── references/
│   │       ├── microinteractions.md
│   │       └── button-styles.md
│   ├── ux-handoff-checklist/
│   │   └── SKILL.md
│   ├── ui-pagination-patterns/
│   │   └── SKILL.md
│   ├── draggable-dashboard-grid/
│   │   └── SKILL.md
│   ├── visual-layout-escape-hatch/
│   │   └── SKILL.md
│   ├── interactive-login-auth-ui/
│   │   ├── SKILL.md
│   │   ├── references/
│   │   │   └── better-auth-security.md
│   │   └── templates/
│   │       ├── preset-a-soft-neumorphic-otp.html
│   │       ├── preset-b-liquid-wave-split-auth.html
│   │       ├── preset-c-brass-key-padlock-pin.html
│   │       ├── preset-d-keylock-dual-mode.html
│   │       └── preset-e-orbital-ring-morph-otp.html
│   ├── lean-engineering-workflow/
│   │   └── SKILL.md
│   ├── ui-selection-controls/
│   │   └── SKILL.md
│   ├── responsive-layout-foundations/
│   │   └── SKILL.md
│   ├── desktop-navigation-patterns/
│   │   └── SKILL.md
│   ├── ui-color-and-spacing/
│   │   └── SKILL.md
│   ├── perceived-performance-ux/
│   │   └── SKILL.md
│   ├── procedural-3d-sculta-workflow/
│   │   └── SKILL.md
│   ├── redis-cache-aside-architecture/
│   │   └── SKILL.md
│   ├── codegraph-local-indexing/
│   │   └── SKILL.md
│   ├── vibe-coding-security-guard/
│   │   └── SKILL.md
│   ├── vibe-coding-framework-selector/
│   │   └── SKILL.md
│   ├── idempotent-transactions-prg/
│   │   └── SKILL.md
│   ├── saas-webapp-ui-patterns/
│   │   └── SKILL.md
│   ├── file-upload-ux/
│   │   └── SKILL.md
│   ├── anti-slop-ui/
│   │   └── SKILL.md
│   ├── project-kickoff-intake/
│   │   └── SKILL.md
│   ├── cinematic-scroll-storytelling/
│   │   └── SKILL.md
│   ├── web-research-specialist/
│   │   └── SKILL.md
│   ├── mira-video-transcript/
│   │   └── SKILL.md
│   ├── social-media-distribution-postiz/
│   │   └── SKILL.md
│   ├── design-system-governance/
│   │   └── SKILL.md
│   ├── ui-audit-master/
│   │   └── SKILL.md
│   ├── csr-vs-ssr/
│   │   └── SKILL.md
│   ├── ux-laws-practical/
│   │   └── SKILL.md
│   ├── named-layout-patterns/
│   │   └── SKILL.md
│   ├── card-design-variants/
│   │   └── SKILL.md
│   ├── web-performance-diagnosis/
│   │   └── SKILL.md
│   ├── animated-ui-templates/
│   │   ├── SKILL.md
│   │   └── templates/                # 11 runnable animated HTML micro-interaction templates
│   ├── local-ai-media-tools/
│   │   └── SKILL.md
│   └── game-builder-3d/
│       └── SKILL.md
└── vendor-skills/                    # Git Submodules to 24 upstream repos (scripts, references, data & assets)
```

---

## Usage Principles (Anti-Bloat)

1. **Install only what you need**: Avoid activating too many overlapping skills at once; follow **at most 1 skill per category**.
2. **Audit external skills before installing**: Always inspect `SKILL.md` and scripts inside third-party repositories before installing.
3. **Symlinks for fast sync**: With `install.sh` / `install.ps1`, `git pull` updates existing skills immediately across all your AI coding agents—and `./install.sh --update` / `.\install.ps1 -Update` also links any newly added skill folders in one command.

---

## Upstream Credits & Attribution

**Q-Yay** builds upon, integrates best practices from, and interoperates with open-source projects, MCP servers, libraries, frameworks, and technical standards from the community. All copyrights and licenses remain with their original authors.

### 1. External Agent Skills, Plugins & MCP Servers (26 Upstream Projects)

<table>
  <tr>
    <td align="center" width="140">
      <a href="https://github.com/DietrichGebert/ponytail">
        <img src="https://github.com/DietrichGebert.png?size=128" width="64" height="64" alt="DietrichGebert" /><br />
        <sub><b>DietrichGebert</b></sub>
      </a><br />
      <sub>ponytail</sub>
    </td>
    <td align="center" width="140">
      <a href="https://github.com/better-auth/skills">
        <img src="https://github.com/better-auth.png?size=128" width="64" height="64" alt="better-auth" /><br />
        <sub><b>better-auth</b></sub>
      </a><br />
      <sub>skills</sub>
    </td>
    <td align="center" width="140">
      <a href="https://github.com/obra/superpowers">
        <img src="https://github.com/obra.png?size=128" width="64" height="64" alt="obra" /><br />
        <sub><b>obra</b></sub>
      </a><br />
      <sub>superpowers</sub>
    </td>
    <td align="center" width="140">
      <a href="https://github.com/mattpocock/skills">
        <img src="https://github.com/mattpocock.png?size=128" width="64" height="64" alt="mattpocock" /><br />
        <sub><b>mattpocock</b></sub>
      </a><br />
      <sub>skills</sub>
    </td>
    <td align="center" width="140">
      <a href="https://github.com/nextlevelbuilder/ui-ux-pro-max-skill">
        <img src="https://github.com/nextlevelbuilder.png?size=128" width="64" height="64" alt="nextlevelbuilder" /><br />
        <sub><b>nextlevelbuilder</b></sub>
      </a><br />
      <sub>ui-ux-pro-max</sub>
    </td>
    <td align="center" width="140">
      <a href="https://github.com/BehiSecc/VibeSec-Skill">
        <img src="https://github.com/BehiSecc.png?size=128" width="64" height="64" alt="BehiSecc" /><br />
        <sub><b>BehiSecc</b></sub>
      </a><br />
      <sub>VibeSec-Skill</sub>
    </td>
  </tr>
  <tr>
    <td align="center" width="140">
      <a href="https://github.com/lackeyjb/playwright-skill">
        <img src="https://github.com/lackeyjb.png?size=128" width="64" height="64" alt="lackeyjb" /><br />
        <sub><b>lackeyjb</b></sub>
      </a><br />
      <sub>playwright-skill</sub>
    </td>
    <td align="center" width="140">
      <a href="https://github.com/microsoft/playwright-mcp">
        <img src="https://github.com/microsoft.png?size=128" width="64" height="64" alt="microsoft" /><br />
        <sub><b>microsoft</b></sub>
      </a><br />
      <sub>playwright-mcp</sub>
    </td>
    <td align="center" width="140">
      <a href="https://github.com/vercel-labs/agent-browser">
        <img src="https://github.com/vercel-labs.png?size=128" width="64" height="64" alt="vercel-labs" /><br />
        <sub><b>vercel-labs</b></sub>
      </a><br />
      <sub>agent-browser</sub>
    </td>
    <td align="center" width="140">
      <a href="https://github.com/JuliusBrussee/caveman">
        <img src="https://github.com/JuliusBrussee.png?size=128" width="64" height="64" alt="JuliusBrussee" /><br />
        <sub><b>JuliusBrussee</b></sub>
      </a><br />
      <sub>caveman</sub>
    </td>
    <td align="center" width="140">
      <a href="https://github.com/blader/humanizer">
        <img src="https://github.com/blader.png?size=128" width="64" height="64" alt="blader" /><br />
        <sub><b>blader</b></sub>
      </a><br />
      <sub>humanizer</sub>
    </td>
    <td align="center" width="140">
      <a href="https://github.com/cursor/plugins">
        <img src="https://github.com/cursor.png?size=128" width="64" height="64" alt="cursor" /><br />
        <sub><b>cursor</b></sub>
      </a><br />
      <sub>pstack (plugins)</sub>
    </td>
  </tr>
  <tr>
    <td align="center" width="140">
      <a href="https://github.com/miqdadbadjuber/anti-slop">
        <img src="https://github.com/miqdadbadjuber.png?size=128" width="64" height="64" alt="miqdadbadjuber" /><br />
        <sub><b>miqdadbadjuber</b></sub>
      </a><br />
      <sub>anti-slop</sub>
    </td>
    <td align="center" width="140">
      <a href="https://github.com/mankidev/antialgorithm">
        <img src="https://github.com/mankidev.png?size=128" width="64" height="64" alt="mankidev" /><br />
        <sub><b>mankidev</b></sub>
      </a><br />
      <sub>antialgorithm</sub>
    </td>
    <td align="center" width="140">
      <a href="https://github.com/scrolltide/ai-studio-skill">
        <img src="https://github.com/scrolltide.png?size=128" width="64" height="64" alt="scrolltide" /><br />
        <sub><b>scrolltide</b></sub>
      </a><br />
      <sub>ai-studio-skill</sub>
    </td>
    <td align="center" width="140">
      <a href="https://github.com/Aaryan1524/Visualize">
        <img src="https://github.com/Aaryan1524.png?size=128" width="64" height="64" alt="Aaryan1524" /><br />
        <sub><b>Aaryan1524</b></sub>
      </a><br />
      <sub>Visualize</sub>
    </td>
    <td align="center" width="140">
      <a href="https://github.com/fahniazz/claude-shorts-skills">
        <img src="https://github.com/fahniazz.png?size=128" width="64" height="64" alt="fahniazz" /><br />
        <sub><b>fahniazz</b></sub>
      </a><br />
      <sub>claude-shorts-skills</sub>
    </td>
    <td align="center" width="140">
      <a href="https://github.com/loktar00/sprite-stacking">
        <img src="https://github.com/loktar00.png?size=128" width="64" height="64" alt="loktar00" /><br />
        <sub><b>loktar00</b></sub>
      </a><br />
      <sub>sprite-stacking</sub>
    </td>
  </tr>
  <tr>
    <td align="center" width="140">
      <a href="https://github.com/wrong-nebula/sculta">
        <img src="https://github.com/wrong-nebula.png?size=128" width="64" height="64" alt="wrong-nebula" /><br />
        <sub><b>wrong-nebula</b></sub>
      </a><br />
      <sub>sculta</sub>
    </td>
    <td align="center" width="140">
      <a href="https://github.com/colbymchenry/codegraph">
        <img src="https://github.com/colbymchenry.png?size=128" width="64" height="64" alt="colbymchenry" /><br />
        <sub><b>colbymchenry</b></sub>
      </a><br />
      <sub>codegraph</sub>
    </td>
    <td align="center" width="140">
      <a href="https://github.com/thedotmack/claude-mem">
        <img src="https://github.com/thedotmack.png?size=128" width="64" height="64" alt="thedotmack" /><br />
        <sub><b>thedotmack</b></sub>
      </a><br />
      <sub>claude-mem</sub>
    </td>
    <td align="center" width="140">
      <a href="https://github.com/openhackai/openhack">
        <img src="https://github.com/openhackai.png?size=128" width="64" height="64" alt="openhackai" /><br />
        <sub><b>openhackai</b></sub>
      </a><br />
      <sub>openhack</sub>
    </td>
    <td align="center" width="140">
      <a href="https://github.com/MengTo/Skills">
        <img src="https://github.com/MengTo.png?size=128" width="64" height="64" alt="MengTo" /><br />
        <sub><b>MengTo</b></sub>
      </a><br />
      <sub>Skills (cinematic-scroll)</sub>
    </td>
    <td align="center" width="140">
      <a href="https://github.com/Mira-AI-Tools/mira-skill">
        <img src="https://github.com/Mira-AI-Tools.png?size=128" width="64" height="64" alt="Mira-AI-Tools" /><br />
        <sub><b>Mira-AI-Tools</b></sub>
      </a><br />
      <sub>mira-skill</sub>
    </td>
  </tr>
  <tr>
    <td align="center" width="140">
      <a href="https://github.com/gitroomhq/postiz-agent">
        <img src="https://github.com/gitroomhq.png?size=128" width="64" height="64" alt="gitroomhq" /><br />
        <sub><b>gitroomhq</b></sub>
      </a><br />
      <sub>postiz-agent &amp; content-skills</sub>
    </td>
    <td align="center" width="140"></td>
    <td align="center" width="140"></td>
    <td align="center" width="140"></td>
  </tr>
</table>

<details>
<summary>📋 View full repository, license &amp; ecosystem role details (26 projects)</summary>

| Name | Author / Organization | Official Repository | License / Notes | Role in Ecosystem |
| :--- | :--- | :--- | :--- | :--- |
| **superpowers** | Obra | `https://github.com/obra/superpowers` | Open Source | Software dev methodology framework (`brainstorm -> plan -> TDD -> code -> review`) |
| **skills (`grill-me`, `handoff`)** | Matt Pocock | `https://github.com/mattpocock/skills` | Open Source | Design-clarification interviews & `HANDOFF.md` session continuity summaries |
| **ponytail** | Dietrich Gebert | `https://github.com/DietrichGebert/ponytail` | Open Source | Pragmatic senior-engineer mindset & anti over-engineering |
| **better-auth/skills** | Better Auth | `https://github.com/better-auth/skills` | Open Source | Authentication & app security skills (email/password, 2FA, organizations, auth security) |
| **claude-mem** | thedotmack | `https://github.com/thedotmack/claude-mem` | Open Source | Persistent cross-session memory & technical decisions |
| **ui-ux-pro-max-skill** | nextlevelbuilder | `https://github.com/nextlevelbuilder/ui-ux-pro-max-skill` | Open Source | Catalog of UI styles, color palettes, and typography pairings |
| **VibeSec-Skill** | BehiSecc | `https://github.com/BehiSecc/VibeSec-Skill` | Open Source | Application security guardrails for *vibe coding* projects |
| **playwright-skill** | lackeyjb | `https://github.com/lackeyjb/playwright-skill` | Open Source | Browser UI test automation for coding agents |
| **playwright-mcp** | Microsoft | `https://github.com/microsoft/playwright-mcp` | Apache-2.0 | Official Playwright MCP server for real browser inspection & interaction |
| **agent-browser** | Vercel Labs | `https://github.com/vercel-labs/agent-browser` | Open Source | Lightweight browser automation tailored for AI agents |
| **caveman** | Julius Brussee | `https://github.com/JuliusBrussee/caveman` | Open Source | Ultra-concise technical response mode for token efficiency |
| **humanizer** | blader | `https://github.com/blader/humanizer` | Open Source | Removes stiff AI-sounding prose for more natural writing |
| **pstack (`cursor/plugins`)** | Lauren Tan / Cursor | `https://github.com/cursor/plugins` | MIT | Anti-slop discipline (*Laziness Protocol*, *Comment Sicko*, *Prove It Works*) |
| **Sculta & `wrong.systems` ecosystem** | wrong-nebula | `https://github.com/wrong-nebula/sculta` | GPL-3.0 | Pure-Rust headless 3D pipeline (`Sculta`, `Hullyeah`, `BoneDry`, `Jolteon`) & `sculta-mcp` |
| **CodeGraph** | Colby McHenry | `https://github.com/colbymchenry/codegraph` | MIT | 100% local codebase knowledge graph (SQLite + MCP server) across 15+ coding agents |
| **anti-slop (`antislop-ai`)** | Miqdad Badjuber | `https://github.com/miqdadbadjuber/anti-slop` | Open Source | Anti-slop ruleset filtering generic UI, hype copy, and redundant comments |
| **OpenHack** | OpenHack AI | `https://github.com/openhackai/openhack` | Open Source | Local Docker-based source security scanner & AI pentest tool (authorized targets only) |
| **antialgorithm** | mankidev | `https://github.com/mankidev/antialgorithm` | MIT | Anti-cliché creative ideation skill that skips obvious first answers |
| **Scrolltide AI Studio (`ai-studio-skill`)** | Scrolltide | `https://github.com/scrolltide/ai-studio-skill` | MIT (scripts/instructions); builds © Scrolltide | 12 scroll-driven website builds (*scroll films*, *parallax*) + Playwright scrollshot QA |
| **MengTo/Skills (`cinematic-scroll-storytelling`)** | Meng To | `https://github.com/MengTo/Skills` | MIT | Editorial cinematic scroll storytelling skill (`Lenis` + `GSAP ScrollTrigger`, kinetic text, sticky card stacks, `REFERENCES.md` & demo) |
| **Visualize** | Aaryan1524 | `https://github.com/Aaryan1524/Visualize` | Open Source | Offline 3D WebGL cutaway & visualization generator with voice narration |
| **claude-shorts-skills** | fahniazz | `https://github.com/fahniazz/claude-shorts-skills` | Open Source | Local render pipeline for 3D cartoon & Minecraft short videos via Three.js + Remotion |
| **sprite-stacking** | loktar00 | `https://github.com/loktar00/sprite-stacking` | MIT | Pseudo-3D pixel art recipe from stacked 2D slices in a single HTML file |
| **mira-skill (`mira-video-transcript`)** | Mira-AI-Tools | `https://github.com/Mira-AI-Tools/mira-skill` | MIT | Video transcript, on-screen text, caption & structured extraction skill + remote MCP connector (`TikTok`, `Instagram Reels`, `YouTube`, etc.; requires Mira subscription) |
| **postiz-agent** | gitroomhq | `https://github.com/gitroomhq/postiz-agent` | AGPL-3.0 | CLI + hosted MCP + skill for scheduling posts across 28+ social platforms (pairs with Cloud or self-hosted `postiz-app`) |
| **postiz-content-skills** | gitroomhq | `https://github.com/gitroomhq/postiz-content-skills` | MIT | Article-to-SEO & 30s vertical Short content pipeline (`remotion-shorts`, `gpt-image`, `heygen-avatar-video`, `seedance-video`) with approval gates & Postiz scheduling |

</details>

### 2. Visual Libraries, Frameworks & Developer Tools

- **Vanta.js** (`https://www.vantajs.com`): Animated WebGL/Three.js hero backgrounds.
- **Rough Notation** (`https://roughnotation.com`): Hand-drawn SVG highlights and underline annotations.
- **Lottie / LottieFiles** (`https://lottiefiles.com`): Lightweight JSON vector animation ecosystem.
- **Driver.js** (`https://driverjs.com`, MIT) & **Shepherd.js** (`https://shepherdjs.dev`, MIT): Lightweight open-source product tour and onboarding spotlight libraries.
- **Midone UI** (`https://midone-ui.com`) & **Intro.js** (`https://introjs.com`, AGPL-3.0 / commercial): Dashboard onboarding checklist patterns and guided tour tooling.
- **GSAP (ScrollTrigger)**, **Lenis** (`https://lenis.darkroom.engineering`, MIT), **Three.js**, & **Remotion**: Scroll animation, smooth momentum scrolling, web 3D graphics, and programmatic video rendering engines.
- **Recto**: Bidirectional HTML/CSS visual canvas for precise layout editing without burning prompt tokens.
- **Redis**: In-memory data store for *Cache-Aside* architecture.
- **Next.js**, **TanStack**, **Laravel & Filament**, **Expo**, **Flutter**, & **Tauri**: Web, mobile, and desktop frameworks referenced by `vibe-coding-framework-selector`.

### 3. Security, Web & UX Research Standards

- **OWASP Foundation** (OWASP Top 10 & A04:2025 Cryptographic Failures): Web app security standards and password hashing (Argon2id/bcrypt).
- **W3C WCAG 2.1 / 2.2** (SC 1.4.4 Resize Text & SC 1.4.11 Non-text Contrast): Typography accessibility and UI component contrast standards.
- **web.dev** & **MDN Web Docs**: Responsive CSS foundations, Container Queries, and HTTP security header references (`CSP`, `303 See Other`).
- **Nielsen Norman Group (NN/g)**: Form validation principles (*reward early, punish late*) and actionable error messaging.
- **Classic UX Research**: Paul Fitts (1954, *Fitts's Law*), George A. Miller (1956, *Miller's Law*), Steven Hoober (2013, *Mobile Thumb Zone*), Mike Krieger (2011, *Optimistic UI*), and Ryan Buell & Michael Norton (Harvard Business School, 2011, *Labor Illusion*).

---

## License

All original `SKILL.md` files, installer scripts, and documentation inside **Q-Yay** are released under the **MIT** license (see `LICENSE`). All referenced external tools, skills, MCP servers, and libraries remain subject to their respective original licenses.
