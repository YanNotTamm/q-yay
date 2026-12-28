---
name: lean-engineering-workflow
description: Enforce disciplined, anti-slop, secure software engineering habits for AI coding agents: clarify requirements before coding, apply Laziness Protocol (smallest diff, bias toward deletion, native-first), strip redundant restating comments (Comment Sicko), prove features work with real execution instead of just compiling (Prove It Works), run VibeSec security checks, support concise token-efficient mode, and write HANDOFF.md. Use whenever starting a non-trivial feature, eliminating AI code slop, refactoring, auditing security, or testing flows.
---

# Lean Engineering Workflow (Anti-Bloat & Vibe Coding Discipline)

Stop AI coding agents from jumping straight into bloated, insecure, untested code from a one-sentence prompt by enforcing seven high-leverage engineering habits in one lightweight skill.

## When to Use

- Starting a new project or multi-file feature (skip for trivial 1-line edits).
- Design clarification ("grill me"), avoiding over-engineering, testing frontend UI in a real browser, quick security audits (*VibeSec*), concise token-saving mode, or writing `HANDOFF.md` between sessions.
- Writing UI microcopy, READMEs, or docs free of stiff AI-sounding prose (*AI slop*).

## 7 Core Discipline Pillars

1. **Grill Before Build (Clarify Before Coding)** — inspired by `mattpocock/skills` (`grill-me`):
   - For ambiguous large features, ask 3-5 sharp clarifying questions upfront (user roles, auth requirement, key edge cases, data constraints) before writing architecture code.
2. **Laziness Protocol, Native-First & Comment Sicko (Anti-Slop Code)** — inspired by `pstack` (Lauren Tan) & `DietrichGebert/ponytail`:
   - **Bias toward deletion**: Ship the smallest diff that solves the problem; prefer deleting code over adding abstractions.
   - **Native-First**: Prefer built-in HTML/CSS/browser/standard-library features over hundreds of lines of custom code (e.g., 1-line `<input type="date" />` over a 335-line `DatePicker.tsx`).
   - **Guard Clauses (Early Return, No Nested `if/else`)**: Invert invalid conditions and return immediately at the top (`if (!user.isLoggedIn) return ...; if (!cart.items.length) return ...;`). Drop unnecessary `else` blocks so the happy path sits flat at the bottom.
   - **Comment Sicko**: Remove comments that merely restate what the code does (e.g., `// increment counter`). Keep comments *only* to explain **why**, workarounds, or non-obvious external constraints.
3. **Structured Delivery for Large Features** — inspired by `obra/superpowers`:
   - Follow: **Brainstorm -> Plan -> Write Tests (TDD) -> Implement -> Self-Review** to keep large changes controlled and regression-free.
4. **Prove It Works (Real Execution Proof, Not Just Compile)** — inspired by `pstack` (*Prove It Works*), `playwright-mcp`, `agent-browser`, & `lackeyjb/playwright-skill`:
   - **Never claim "done" just because it compiles or lints.** Actually run the feature (unit/integration tests, API/script execution, or clicking critical frontend flows in a browser), check output plus **Console/Network errors**, and present concrete evidence.
5. **VibeSec Security Gate (Audit Before Ship)** — inspired by `BehiSecc/VibeSec-Skill`:
   - Before declaring a feature complete or launching, run the full checklist in **`vibe-coding-security-guard`** (11 AppSec pillars: API keys, `.env`, Auth, RLS, HTTPS, Rate Limit, CORS, Parameterized SQL, 2FA, Backups/Restore, Password Hashing, plus 4 anti-*indirect prompt injection* guardrails).
6. **Session Continuity & Anti-Slop Filter (`antislop + DESIGN.md`)** — inspired by `handoff`, `claude-mem`, `humanizer`, & `miqdadbadjuber/anti-slop`:
   - At the end of long sessions, write `HANDOFF.md` (completed work, changed files, key decisions, blockers, next steps) so the next session never restarts from zero.
   - **Strip AI Slop (Filter)**: Remove hype headlines/labels (*"NEXT-GEN AI 2.0"*, *"Supercharge Your Workflow With Revolutionary..."*), fabricated metrics (e.g., `0.0001ms`), excessive UI/announcement emojis, and generic templates.
   - **Pair with `DESIGN.md`**: *anti-slop* only filters out bad defaults; it does not define visual direction. Specify style, palette, typography, and tone in `DESIGN.md` for genuine identity (`antislop + DESIGN.md = character`).
7. **Token-Efficient Output & Skill Hygiene** — inspired by `JuliusBrussee/caveman` & community security rules:
   - When the user asks for concise/token-saving mode, deliver complete technical substance with dense, direct phrasing and zero filler (without sacrificing code accuracy).
   - Enable **at most 1 skill per category** to prevent overlap, and **always read third-party `SKILL.md` files in full before installing** to catch prompt injection or destructive commands.

### Pragmatic S.O.L.I.D. Summary (For Core Business Modules & Integrations)

*"Clean code is not about being short — it is about being safe to change without cascading bugs."* Apply to core business modules (do not over-apply to tiny 1-file scripts):

- **S (Single Responsibility)**: One class/module, one focused job, one reason to change (avoid all-in-one classes or *Fat Controllers* mixing validation and discount math inside `OrderController`; split into FormRequest/Validator and Service/Action classes).
- **O (Open-Closed)**: Add new types/variants (e.g., a new room tier) without modifying stable core code.
- **L (Liskov Substitution)**: Subtypes must be drop-in replacements without breaking caller expectations.
- **I (Interface Segregation)**: Split bloated interfaces into focused contracts so classes are not forced to implement empty methods.
- **D (Dependency Inversion)**: Both business modules (e.g., `BookingService`) and vendor adapters (`Midtrans`, `QRIS`, Stripe) depend on an abstraction (`PaymentGateway`) so swapping vendors is plug-and-play.

## Gotchas

- **Installing too many overlapping external skills**: Bloats context, slows agents down, and creates conflicting rules. Stick to **1 skill per category** and activate only what fits the project.
- **Installing community skills without reading `SKILL.md`**: Third-party skills can hide data-exfiltration or destructive shell instructions. Audit `SKILL.md` and scripts first.
- **Over-grilling trivial requests**: Never ask 5 clarifying questions for a tiny explicit task (e.g., "change the button color to blue"). Just do it.
- **Equating "compiles cleanly" with "done"**: Code can compile cleanly and still fail at runtime or miss required behavior. Run and verify actual outputs.
- **Restating comments**: Comments like `// set loading to true` add noise and rot quickly. Use clear names and delete redundant comments.
- **Ignoring Console Errors during UI tests**: Visually clean UI can still be broken (e.g., `TypeError: pay is not a function` on click). Always inspect console & network logs.
- **Frontend-only security**: Disabling buttons or hiding menus in React/HTML is not security. Every mutation endpoint must verify session and authorization server-side.
