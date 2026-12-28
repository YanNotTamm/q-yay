

# SuperVibe Skill
<p align="center">
  <img src="assets/supervibe-logo.png" alt="SuperVibe Skill Logo" width="240" />
</p>
<p align="center">
  <a href="README.md"><img src="https://img.shields.io/badge/English-Active-0EA5E9?style=for-the-badge" alt="English (Active)" /></a>
  <a href="README.id.md"><img src="https://img.shields.io/badge/Bahasa_Indonesia-Baca_ID-1E293B?style=for-the-badge" alt="Baca dalam Bahasa Indonesia" /></a>
</p>

**All-in-One, Cross-Agent AI Coding Skills Pack** following the open **Agent Skills (`SKILL.md`)** standard. Built to install once and work across major AI coding agents (**Claude Code**, **OpenAI Codex CLI**, **Gemini CLI**, **Antigravity IDE**, **Cursor**, **Windsurf**, **OpenCode**, and `~/.config/agents/skills`), guided by **anti-bloat**, **zero duplication**, and **production-ready** principles.

---

## Installation (Cross-Agent, Plug-and-Play)

### Option 1 (Fastest): 1-Command Cross-OS Install via `npx skills`

```bash
# Recommended: install all skills (supervibe-router + 20 sibling core skills)
npx skills add YanNotTamm/supervibe-skill

# Or install standalone core skills only (note: supervibe-router needs sibling core skills to route to)
npx skills add YanNotTamm/supervibe-skill --skill lean-engineering-workflow
npx skills add YanNotTamm/supervibe-skill --skill vibe-coding-security-guard
```

### Option 2: Clone Repo & Auto-Link to All AI Coding Agents

The installer scripts automatically link skills from `skills/` into the standard skill directories across all major AI coding agents (`~/.claude/skills`, `~/.codex/skills`, `~/.gemini/skills`, `~/.gemini/antigravity/skills`, `~/.cursor/skills`, `~/.windsurf/skills`, `~/.opencode/skills`, and `~/.config/agents/skills`).

**macOS / Linux / Git Bash (`install.sh`):**

```bash
git clone https://github.com/YanNotTamm/supervibe-skill.git
cd supervibe-skill
./install.sh

# Optional: install specific skills only (recommended to keep context lean)
./install.sh supervibe-router lean-engineering-workflow vibe-coding-security-guard

# Optional: also fetch the 20 upstream repos in vendor-skills/ (shallow submodules)
./install.sh --with-vendor
```

**Windows PowerShell (`install.ps1`, no Run as Administrator required):**

```powershell
git clone https://github.com/YanNotTamm/supervibe-skill.git
cd supervibe-skill
.\install.ps1

# Optional: install specific skills only or include vendor-skills/
.\install.ps1 supervibe-router lean-engineering-workflow
.\install.ps1 -WithVendor

# If blocked by PowerShell ExecutionPolicy:
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

> **About `vendor-skills/`:** To respect upstream licenses, attribution, and commit history while keeping this repository lightweight (`< 1 MB`), the 20 upstream repositories inside `vendor-skills/` are registered as **Git Submodules** (`.gitmodules`). Initial clones only download the **SuperVibe Skill** core; pass `--with-vendor` / `-WithVendor` only when you need full scripts, datasets, or assets from the upstream repositories.

### Option 3: External Tools, Skills & MCPs (Optional)

To view the official installation commands for all 22 curated upstream/external projects (MCP servers, pentest CLIs, scroll libraries, 3D visualization tools, etc.):

```bash
chmod +x install-external.sh
./install-external.sh
```

---

## Quick Start with `supervibe-router`

With [`skills/supervibe-router/SKILL.md`](skills/supervibe-router/SKILL.md), in any project you only need to tell your AI coding agent:

> **"Use supervibe-router to build feature X"**

The agent automatically identifies the development stage and opens only the **1–3 most relevant skill directories (`skills/`) & upstream assets (`vendor-skills/`)**, keeping context lean and focused.

Quick example prompts:
- *"Use supervibe-router to design a secure checkout & payment flow."*
- *"Use supervibe-router to polish our SaaS dashboard UI and refine the OTP login screen."*
- *"Use supervibe-router to run a pre-deploy security audit and browser testing."*

---

## Catalog of 21 Skills in SuperVibe Skill (1 Router + 20 Core Skills)

| No | Skill Name | Category | Primary Focus |
| :--- | :--- | :--- | :--- |
| 00 | `supervibe-router` | Orchestrator / Router | Master orchestrator & directory map (13 dev stages) that automatically opens the 1–3 most relevant skills in `skills/` and assets in `vendor-skills/` |
| 01 | `mobile-app-feel-ui` | Frontend / Mobile UI | 12 mobile app patterns (Bottom Sheet, Bottom Nav, Scroll Snap, Swipe, Pull to Refresh, Skeleton, FAB, Sticky Header, Toast, Stepper, Speed Dial, Hub & Spoke) + safe-area & `100dvh` |
| 02 | `premium-web-effects` | Frontend / Polish & Motion | 16 micro-interaction & tactile effects (*Hold to Confirm*, *Before-After Slider*, *Drag to Reorder*), *Scroll Pinning*, *Parallax*, *Horizontal Scroll*, plus Vanta.js, Rough Notation & Lottie |
| 03 | `ux-handoff-checklist` | UX / Usability & Audit | 4 UX Laws (Jakob, Fitts, Proximity, Miller), borderless separation, 3-pillar human-friendly error handler, 3-step AI-generated UI polish, & 5 Settings screen rules |
| 04 | `ui-pagination-patterns` | UI & Backend / Pagination | Matrix of 8 UI pagination styles + backend optimization (*time-range filter*, cursor/keyset pagination, *sargable* SQL `BETWEEN`, async export) |
| 05 | `draggable-dashboard-grid` | UI Interactions / Dashboard | Modular 12-column CSS Grid with FLIP spring reflow, Widget Palette, ghost snap placeholder, and `touch-action: none` |
| 06 | `visual-layout-escape-hatch` | Workflow / Visual Layouting | Clean `:root` tokens and an escape hatch to the **Recto** visual canvas when stuck in 2+ rounds of *pixel tweaking* |
| 07 | `interactive-login-auth-ui` | UI Patterns / Authentication | 5 interactive login & OTP design presets (Neumorphic, Liquid-Wave, Brass Key/Padlock, Dual-Mode Password+OTP, Orbital Ring Morph in pure HTML/CSS/JS) |
| 08 | `lean-engineering-workflow` | Engineering / Vibe Coding | 7 discipline pillars (Grill Before Build, Laziness Protocol, Guard Clauses, S.O.L.I.D., anti-Fat Controller, TDD, Prove It Works, `antislop` + `DESIGN.md`, token efficiency) |
| 09 | `ui-selection-controls` | UI Components / Inputs | Quick formula for choosing 8 selection & action components (Segmented Control, Select, Combobox, Multi-Select, Context Menu, Command Palette `Cmd+K`) |
| 10 | `responsive-layout-foundations` | Frontend / Responsive CSS | Viewport meta, Mobile-First `@media`, Intrinsic Grid, `@container`, fluid `clamp()` WCAG 1.4.4, `min-width: 0`, and `overflow-x: clip` |
| 11 | `desktop-navigation-patterns` | UI Architecture / Desktop Nav | Matrix of 7 desktop navigation patterns + 8 sidebar menu styles (Overlay, Push, Reveal, Icon Rail, Expanding Rail, Accordion, Two-Level, Floating) |
| 12 | `ui-color-and-spacing` | UI Design System | 4 color levels, 60-30-10 rule, tinted neutrals, 8pt spacing system, *Concentric Corner Radius*, *Softer Shadows*, `tabular-nums` currency formatting, & one consistent icon set (no emoji) |
| 13 | `perceived-performance-ux` | UX Psychology / Async UX | 5 *Perceived Performance* patterns (Skeleton, Optimistic UI + rollback, Undo Send, Labor Illusion, Deliberate Verification) + 16 code-based loaders |
| 14 | `procedural-3d-sculta-workflow` | 3D / Headless Pipeline | Pure-Rust `wrong.systems` 3D pipeline (`Sculta`, `Hullyeah`, `BoneDry`, `Jolteon`) via `sculta-mcp` + GLB export routing to Three.js vs Blender/Mixamo |
| 15 | `redis-cache-aside-architecture` | Backend / Caching | Redis *Cache-Aside* pattern (RAM vs Disk) with TTL, invalidation, *cache stampede* prevention, and *graceful fallback* |
| 16 | `codegraph-local-indexing` | Dev Tools / MCP Token Saver | Setup and usage of **CodeGraph** (100% local SQLite knowledge graph via MCP) across coding agents to save tokens |
| 17 | `vibe-coding-security-guard` | Security / AppSec & AI Safety | 11 AppSec pillars, OWASP A04:2025 (Argon2id/bcrypt), XSS/CSRF/Path Traversal/Clickjacking mitigation, pre-deploy **OpenHack** testing, & 4 anti-prompt-injection guardrails |
| 18 | `vibe-coding-framework-selector` | Architecture / Tech Stack | Platform-based stack selection guide (Next.js, TanStack, Laravel + Filament, Expo, Flutter, Tauri) |
| 19 | `idempotent-transactions-prg` | Backend / Payment Safety | 3-layer anti-double-charge protection: frontend button lock, HTTP `303 See Other` PRG, and atomic server `Idempotency-Key` |
| 20 | `saas-webapp-ui-patterns` | UI Architecture / SaaS UI | Matrix of 7 SaaS workspace patterns (*Modal vs Side Drawer*, *Bulk Actions*, *Inline Edit*, *Kanban Board*, *Data Table*, *Tooltip*) |

---

## Directory Structure

```text
supervibe-skill/
├── assets/
│   └── supervibe-logo.png
├── README.md                         # Primary documentation (English)
├── README.id.md                      # Bahasa Indonesia documentation
├── CHANGELOG.md
├── LICENSE
├── .gitmodules                       # Submodules to 20 upstream repos (vendor-skills/)
├── install.sh                        # macOS / Linux / Git Bash installer
├── install.ps1                       # Windows PowerShell installer (no Admin required)
├── install-external.sh
├── skills/
│   ├── supervibe-router/             # Master Orchestrator & skill directory map
│   │   └── SKILL.md
│   ├── mobile-app-feel-ui/
│   │   ├── SKILL.md
│   │   └── references/
│   │       └── mobile-ui-patterns.md
│   ├── premium-web-effects/
│   │   ├── SKILL.md
│   │   └── references/
│   │       └── microinteractions.md
│   ├── ux-handoff-checklist/
│   │   └── SKILL.md
│   ├── ui-pagination-patterns/
│   │   └── SKILL.md
│   ├── draggable-dashboard-grid/
│   │   └── SKILL.md
│   ├── visual-layout-escape-hatch/
│   │   └── SKILL.md
│   ├── interactive-login-auth-ui/
│   │   └── SKILL.md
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
│   └── saas-webapp-ui-patterns/
│       └── SKILL.md
└── vendor-skills/                    # Git Submodules to 20 upstream repos (scripts, references, data & assets)
```

---

## Usage Principles (Anti-Bloat)

1. **Install only what you need**: Avoid activating too many overlapping skills at once; follow **at most 1 skill per category**.
2. **Audit external skills before installing**: Always inspect `SKILL.md` and scripts inside third-party repositories before installing.
3. **Symlinks for fast sync**: With `install.sh` / `install.ps1`, run `git pull` in a single repo folder to update skills across all your AI coding agents at once.

---

## Upstream Credits & Attribution

**SuperVibe Skill** builds upon, integrates best practices from, and interoperates with open-source projects, MCP servers, libraries, frameworks, and technical standards from the community. All copyrights and licenses remain with their original authors.

### 1. External Agent Skills, Plugins & MCP Servers (22 Upstream Projects)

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
    <td align="center" width="140"></td>
    <td align="center" width="140"></td>
  </tr>
</table>

<details>
<summary>📋 View full repository, license &amp; ecosystem role details (22 projects)</summary>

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
| **Visualize** | Aaryan1524 | `https://github.com/Aaryan1524/Visualize` | Open Source | Offline 3D WebGL cutaway & visualization generator with voice narration |
| **claude-shorts-skills** | fahniazz | `https://github.com/fahniazz/claude-shorts-skills` | Open Source | Local render pipeline for 3D cartoon & Minecraft short videos via Three.js + Remotion |
| **sprite-stacking** | loktar00 | `https://github.com/loktar00/sprite-stacking` | MIT | Pseudo-3D pixel art recipe from stacked 2D slices in a single HTML file |

</details>

### 2. Visual Libraries, Frameworks & Developer Tools

- **Vanta.js** (`https://www.vantajs.com`): Animated WebGL/Three.js hero backgrounds.
- **Rough Notation** (`https://roughnotation.com`): Hand-drawn SVG highlights and underline annotations.
- **Lottie / LottieFiles** (`https://lottiefiles.com`): Lightweight JSON vector animation ecosystem.
- **GSAP (ScrollTrigger)**, **Three.js**, & **Remotion**: Scroll animation, web 3D graphics, and programmatic video rendering engines.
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

All original `SKILL.md` files, installer scripts, and documentation inside **SuperVibe Skill** are released under the **MIT** license (see `LICENSE`). All referenced external tools, skills, MCP servers, and libraries remain subject to their respective original licenses.
