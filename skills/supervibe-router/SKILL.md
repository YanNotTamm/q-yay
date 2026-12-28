---
name: supervibe-router
description: Master orchestrator and directory map for the SuperVibe Skill pack. Use at the start of any software development, UI/UX design, backend, 3D, security audit, or debugging task, or whenever the user mentions SuperVibe, asks which skill/tool to use, or builds a full-stack app from scratch.
---

# SuperVibe Skill Router (Master Orchestrator)

Central routing map for selecting and loading only the 1-3 most relevant skills from `skills/` (Core SuperVibe) or `vendor-skills/` (full upstream repositories with `scripts/`, `references/`, `data/`, and `assets/`) based on the active development stage.

## Mandatory Routing Rules

1. **Never load all skills at once**: Pick at most 1-3 skills matching the active task to keep context lean.
2. **Prefer `skills/` (Core) for fast guidance**: Open `vendor-skills/` only when you need full upstream scripts, templates, datasets, hooks, or deep reference docs.
3. **Verify paths before reading**: Always read the target `SKILL.md` (and any relevant `references/` or `scripts/`) before writing code.
4. **Cross-install path resolution**: When invoked from another project (via `npx skills`, `./install.sh`, or `.\install.ps1`), resolve core skills as sibling directories relative to `supervibe-router/SKILL.md` (`../<skill-name>/SKILL.md`), and resolve `vendor-skills/` relative to the repo root (`../../vendor-skills/...`) only if present locally. If `vendor-skills/` is not cloned (`--with-vendor` / `-WithVendor` was not run), fall back directly to the matching core skill (`../<skill-name>/SKILL.md`) without failing.

## Directory Map by Development Stage

| Stage / Need | Core Skill (`skills/`) | Vendor Skill & Assets (`vendor-skills/`) |
| :--- | :--- | :--- |
| **1. Project Init & Stack Selection** | `skills/vibe-coding-framework-selector/SKILL.md` | `vendor-skills/superpowers/skills/brainstorming/SKILL.md` |
| **2. Engineering Discipline, Planning, TDD & Anti-Slop** | `skills/lean-engineering-workflow/SKILL.md` | `vendor-skills/ponytail/skills/`, `vendor-skills/mattpocock/skills/`, `vendor-skills/superpowers/skills/`, `vendor-skills/anti-slop/skills/`, `vendor-skills/cursor-plugins/pstack/` |
| **3. Large Codebases & Token Savings** | `skills/codegraph-local-indexing/SKILL.md` | `vendor-skills/codegraph/`, `vendor-skills/caveman/plugins/caveman/skills/`, `vendor-skills/claude-mem/.claude/skills/` |
| **4. UI Design, Color, Spacing & Polish** | `skills/ui-color-and-spacing/SKILL.md`, `skills/ux-handoff-checklist/SKILL.md`, `skills/responsive-layout-foundations/SKILL.md` | `vendor-skills/ui-ux-pro-max/.claude/skills/` (includes `data/`, `scripts/`, `templates/`), `vendor-skills/antialgorithm/SKILL.md` |
| **5. Mobile Web / PWA & Interactions** | `skills/mobile-app-feel-ui/SKILL.md`, `skills/perceived-performance-ux/SKILL.md` | `vendor-skills/anti-slop/skills/antislop-layoutmobile/SKILL.md` |
| **6. Desktop, SaaS Workspace & UI Components** | `skills/saas-webapp-ui-patterns/SKILL.md`, `skills/desktop-navigation-patterns/SKILL.md`, `skills/ui-selection-controls/SKILL.md`, `skills/ui-pagination-patterns/SKILL.md`, `skills/draggable-dashboard-grid/SKILL.md` | `vendor-skills/ui-ux-pro-max/.claude/skills/design-system/SKILL.md` |
| **7. Web Effects, Scroll & Visual Escape Hatch** | `skills/premium-web-effects/SKILL.md`, `skills/visual-layout-escape-hatch/SKILL.md` | `vendor-skills/scrolltide-ai-studio/skills/scrolltide-ai-studio/SKILL.md` (`library/`, `patterns/`, `scripts/`) |
| **8. Login UI & Authentication Systems** | `skills/interactive-login-auth-ui/SKILL.md` | `vendor-skills/better-auth/better-auth/` (`best-practices`, `create-auth`, `emailAndPassword`, `twoFactor`, `organization`) |
| **9. Backend: Cache, Transactions & Payments** | `skills/redis-cache-aside-architecture/SKILL.md`, `skills/idempotent-transactions-prg/SKILL.md`, `skills/ui-pagination-patterns/SKILL.md` | - |
| **10. App Security & Pre-Deploy Audit** | `skills/vibe-coding-security-guard/SKILL.md` | `vendor-skills/vibesec/SKILL.md`, `vendor-skills/better-auth/security/SKILL.md` |
| **11. Browser Testing & UI Verification** | `skills/lean-engineering-workflow/SKILL.md` | `vendor-skills/playwright-skill/skills/playwright-skill/SKILL.md`, `vendor-skills/agent-browser/skills/agent-browser/SKILL.md` |
| **12. 3D Models, Visualization & Short Videos** | `skills/procedural-3d-sculta-workflow/SKILL.md` | `vendor-skills/sculta/skills/sculta/SKILL.md`, `vendor-skills/visualize/SKILL.md`, `vendor-skills/claude-shorts-skills/skills/`, `vendor-skills/sprite-stacking/SKILL.md` |
| **13. Copywriting & Natural Docs** | `skills/ux-handoff-checklist/SKILL.md` | `vendor-skills/humanizer/skills/humanizer/SKILL.md`, `vendor-skills/anti-slop/skills/antislop-copywriting/SKILL.md` |

## Quick Execution Flow

1. Match the user's task stage from the table above.
2. Open 1-3 target `SKILL.md` files (plus any relevant `references/` or `scripts/` inside those directories).
3. Execute following the selected skill rules. Always load `skills/vibe-coding-security-guard/SKILL.md` before shipping features touching auth, database, API keys, or payments.

## Gotchas

- **Never open more than 3 heavy skills in one turn**: Loading all of `vendor-skills/` quickly exhausts the context window.
- **Avoid stacking overlapping skills**: Pick one skill per role (e.g., either `skills/vibe-coding-security-guard` or `vendor-skills/vibesec`, depending on required depth).
