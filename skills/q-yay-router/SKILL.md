---
name: q-yay-router
description: Master router and stage map for Q-Yay. Use when starting dev, UI/UX, backend, security, or 3D tasks to pick the relevant core or vendor skills for each stage, flexibly.
---

# Q-Yay Router (Master Orchestrator)

Central routing map for selecting and loading the most relevant skills from `skills/` (Core Q-Yay) or `vendor-skills/` (full upstream repositories with `scripts/`, `references/`, `data/`, and `assets/`) based on the active development stage.

## Mandatory Routing Rules

1. **Load flexibly, per stage — not a fixed count**: Start with the few skills the current stage needs (often 2-3), then pull in more as the work moves: testing may call the security skill, shipping may call performance, and so on. There is no hard cap; the rule is relevance to the active step, and never loading everything at once just in case.
2. **Prefer `skills/` (Core) for fast guidance**: Open `vendor-skills/` only when you need full upstream scripts, templates, datasets, hooks, or deep reference docs.
3. **Verify paths before reading**: Always read the target `SKILL.md` (and any relevant `references/` or `scripts/`) before writing code.
4. **Cross-install & `--router-only` path resolution**:
   - First check sibling path `../<skill-name>/SKILL.md` relative to `q-yay-router/SKILL.md`.
   - If missing (e.g., `--router-only` / `-RouterOnly` install) or when accessing `vendor-skills/`, read `./.q-yay-root` inside `q-yay-router/` (or resolve the symlink/junction realpath of `q-yay-router/SKILL.md` up two directories to `<q-yay-repo>`) and load `<q-yay-repo>/skills/<skill-name>/SKILL.md` or `<q-yay-repo>/vendor-skills/...`.
   - If `vendor-skills/` submodules were not fetched (`--with-vendor` / `-WithVendor` not run), fall back directly to the matching core skill without failing.

## Directory Map by Development Stage

| Stage / Need | Core Skill (relative to `q-yay-router/`) | Vendor Submodules (`<q-yay-repo>/vendor-skills/`) & Optional External Skills |
| :--- | :--- | :--- |
| **0. New Project Kickoff (Intake First)** | `../project-kickoff-intake/SKILL.md` (enforces mandatory 4-option Landing Page Mode gate when unspecified) | - |
| **1. Project Init & Stack Selection** | `../vibe-coding-framework-selector/SKILL.md`, `../csr-vs-ssr/SKILL.md` | `superpowers/skills/brainstorming/SKILL.md` |
| **2. Engineering Discipline, Planning, TDD & Anti-Slop** | `../lean-engineering-workflow/SKILL.md` | `ponytail/skills/`, `mattpocock/skills/`, `superpowers/skills/`, `anti-slop/skills/`, `cursor-plugins/pstack/` *(external if installed: `requesting-code-review`, `systematic-debugging`, `test-driven-development`, `composition-patterns`)* |
| **3. Large Codebases, Token Savings & Floorplan Maps** | `../codegraph-local-indexing/SKILL.md` (+ Part B floorplan map) | `codegraph/`, `caveman/plugins/caveman/skills/`, `claude-mem/.claude/skills/` |
| **4. UI Design, Color, Spacing & Audit** | Anti-slop prompt/audit: `../anti-slop-ui/SKILL.md`, `../ui-audit-master/SKILL.md`, `../design-system-governance/SKILL.md`; palette/8pt/radius: `../ui-color-and-spacing/SKILL.md`; forms/handoff/errors: `../ux-handoff-checklist/SKILL.md`; 7 measurable UX laws: `../ux-laws-practical/SKILL.md`; named layouts (bento/marquee/stacking): `../named-layout-patterns/SKILL.md`; 15 card variants: `../card-design-variants/SKILL.md`; overflow/CSS grid: `../responsive-layout-foundations/SKILL.md` | `ui-ux-pro-max/.claude/skills/` (`data/`, `scripts/`, `templates/`), `antialgorithm/SKILL.md` *(external if installed: `frontend-design`, `web-design-guidelines`)* |
| **5. Mobile Web / PWA & Async Feel** | Native mobile patterns/tab bars: `../mobile-app-feel-ui/SKILL.md` (+ `../mobile-app-feel-ui/references/tab-bar-animations.md`); skeletons/optimistic UI/loaders: `../perceived-performance-ux/SKILL.md` | `anti-slop/skills/antislop-layoutmobile/SKILL.md` |
| **6. Desktop, SaaS Workspace & Components** | Modals/drawers/tables/onboarding: `../saas-webapp-ui-patterns/SKILL.md`; sidebar/topnav: `../desktop-navigation-patterns/SKILL.md`; selects/Cmd+K: `../ui-selection-controls/SKILL.md`; paging: `../ui-pagination-patterns/SKILL.md`; draggable grid: `../draggable-dashboard-grid/SKILL.md`; uploaders: `../file-upload-ux/SKILL.md` | `ui-ux-pro-max/.claude/skills/design-system/SKILL.md` |
| **7. Web Effects, Cinematic Scroll & Visual Escape Hatch** | Cinematic scrollytelling: `../cinematic-scroll-storytelling/SKILL.md`; animated templates: `../animated-ui-templates/SKILL.md` (11 HTML micro-interaction templates); classic effects/buttons: `../premium-web-effects/SKILL.md` (+ `../premium-web-effects/references/button-styles.md`); stuck pixel-tweaking: `../visual-layout-escape-hatch/SKILL.md` | `mengto-skills/agent-skills/web-design/cinematic-scroll-storytelling/SKILL.md` (`REFERENCES.md`, `demo/`), `scrolltide-ai-studio/skills/scrolltide-ai-studio/SKILL.md` (`library/`, `patterns/`, `scripts/`) |
| **8. Login UI & Authentication Systems** | `../interactive-login-auth-ui/SKILL.md` (+ `../interactive-login-auth-ui/templates/preset-*.html` & `../interactive-login-auth-ui/references/better-auth-security.md`) | `better-auth/better-auth/` (`best-practices`, `create-auth`, `emailAndPassword`, `twoFactor`, `organization`) |
| **9. Backend: Cache, Transactions & Large Queries** | Caching/Redis: `../redis-cache-aside-architecture/SKILL.md`; payments/checkout/PRG: `../idempotent-transactions-prg/SKILL.md`; cursor/keyset SQL: `../ui-pagination-patterns/SKILL.md`; performance: `../web-performance-diagnosis/SKILL.md` | - *(external if installed: `supabase`, `supabase-postgres-best-practices`, `workers-best-practices`, `web-perf`, `react-best-practices`)* |
| **10. App Security & Pre-Deploy Audit** | `../vibe-coding-security-guard/SKILL.md` | `vibesec/SKILL.md`, `better-auth/security/SKILL.md` *(external if installed: `security-best-practices`, `security-threat-model`)* |
| **11. Browser Testing & UI Verification** | `../lean-engineering-workflow/SKILL.md` | `playwright-skill/skills/playwright-skill/SKILL.md`, `agent-browser/skills/agent-browser/SKILL.md` *(external if installed: `webapp-testing`, `playwright`)* |
| **12. 3D Models, Visualization & Short Videos** | `../procedural-3d-sculta-workflow/SKILL.md`; local AI media: `../local-ai-media-tools/SKILL.md`; 3D games: `../game-builder-3d/SKILL.md` | `sculta/skills/sculta/SKILL.md`, `visualize/SKILL.md`, `claude-shorts-skills/skills/`, `sprite-stacking/SKILL.md` |
| **13. Copywriting & Natural Docs** | `../ux-handoff-checklist/SKILL.md` | `humanizer/skills/humanizer/SKILL.md`, `anti-slop/skills/antislop-copywriting/SKILL.md` *(external if installed: `pdf`, `docx`, `pptx`, `doc-coauthoring`, `notion-spec-to-implementation`, `mcp-builder`)* |
| **14. Web Research, Fact-Checking & Tech/Vendor Comparison** | `../web-research-specialist/SKILL.md` | - |
| **15. Social Video & Media Transcript / Extraction** | `../mira-video-transcript/SKILL.md` | `mira-skill/skills/mira-video-transcript/SKILL.md` |
| **16. Social Media Distribution & Content Pipeline** | `../social-media-distribution-postiz/SKILL.md` | `postiz-agent/SKILL.md`, `postiz-content-skills/skills/` |

## Quick Execution Flow

1. Match the user's task stage from the table above.
2. Open the target `SKILL.md` files the current step needs (start small, add as stages change) (plus any relevant `references/` or `scripts/` inside those directories).
3. Execute following the selected skill rules. Always load `../vibe-coding-security-guard/SKILL.md` before shipping features touching auth, database, API keys, webhooks, or payments.

## Gotchas

- **Stay lean, but flexible**: Loading all of `vendor-skills/` exhausts the context window, so open heavy skills when their stage arrives — e.g. build with UI skills first, then bring in security and testing skills at test/ship time — rather than capping the total per task.
- **Avoid stacking overlapping skills**: Pick one skill per role (e.g., either `../vibe-coding-security-guard/SKILL.md` or `vendor-skills/vibesec/SKILL.md`, depending on required depth).
