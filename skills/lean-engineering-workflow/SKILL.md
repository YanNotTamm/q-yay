---
name: lean-engineering-workflow
description: Lean engineering discipline: clarify first, minimal diffs, native-first, guard clauses, S.O.L.I.D., TDD, execution proof, and HANDOFF.md. Use for features, refactors, or reviews.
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
   - Before declaring a feature complete or launching, run the full checklist in **`vibe-coding-security-guard`** (12 AppSec pillars: API keys, `.env`, Auth, RLS, HTTPS, Rate Limit, CORS, Parameterized SQL, 2FA, Backups/Restore, Password Hashing, `/admin` & sensitive-path hardening, plus webhook HMAC, DTO allowlisting, and 4 anti-*indirect prompt injection* guardrails).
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

## 4 Vibe-Coding Habits (AI-Assisted Builds)
1. **PRD before code.** Write the product requirements first: features, boundaries, and explicit non-goals. The PRD is the contract the agent builds against; without it every prompt re-litigates scope. (Pairs with `project-kickoff-intake`.)
2. **Design system before screens.** A DESIGN.md / token set up front keeps generated UI from looking like AI slop; every screen inherits the same colors, spacing, and components instead of inventing new ones. (Pairs with `design-system-governance` and `anti-slop-ui`.)
3. **Match thinking level to the phase.** High reasoning for planning and architecture, medium for executing an approved plan — same quality where it matters, far fewer tokens where it does not.
4. **Test before push.** Run unit and integration tests before pushing to GitHub; a green suite is the gate, not a feeling. Never push first and discover breakage in CI or production.

### Name the test (8 types to ask for)
"Test it" is too vague for an agent. Name the test type in the prompt:
1. **Smoke test** — every main page opens.
2. **Negative test** — wrong input must be rejected (e.g. "Buatkan negative test untuk form daftar").
3. **Boundary test** — values at the edges (0, max, max+1, empty, very long).
4. **Regression test** — old behavior still works after the change.
5. **Responsive test** — tidy on phone and laptop.
6. **Cross-browser test** — works in other browsers.
7. **End-to-end test** — full journey, open to paid.
8. **Load test** — many simultaneous users.
A pretty site that was never deliberately broken is untested; pick the types that match the risk of the change.

## Prompt Library by Level (copy-paste, fill the context)
Staring at the chat not knowing what to prompt is a workflow gap. Keep ready prompts sorted Easy / Medium / Hard, and always adapt them with project context (stack, files, constraints) before sending:
- **Easy (single screen/feature):** "Buatkan halaman login dengan validasi email dan password, tampilkan error di bawah field, tombol nonaktif saat loading."
- **Medium (structure):** "Rancang tabel database untuk [fitur]: kolom, tipe, relasi, indeks; jelaskan pilihan normalisasinya sebelum menulis migrasi."
- **Hard (audit/optimization):** "Audit keamanan modul [X] terhadap checklist 7 celah (API key frontend, rate limit, SQL injection, CORS, hash password, IDOR, dependensi); laporkan temuan per file." / "Cari query paling lemot di [modul], ukur dulu, lalu usulkan indeks atau perubahan query beserta bukti ukurnya."
Rule: a copied prompt without project context produces generic code; the context slot is the valuable part.

## Error Dictionary (patterns, not panic)
Most vibe-coding errors repeat the same patterns. Read the first line, classify, then give the agent context: exact error text, the file/line, what changed last, and what you expected.
- **Easy:** syntax errors, undefined variable/function, module not found (check import path and installed packages), port already in use.
- **Medium:** type mismatches, null/undefined property access, CORS blocked, 401/403 auth failures, hydration mismatch, state update loops.
- **Hard:** race conditions, memory leaks, N+1 queries, deadlocks, environment-only failures (works locally, breaks in production — compare env vars, versions, and data).
Rule: never paste only "error, fix it". The context bundle above is what turns a red screen into a one-shot fix; if the same error returns twice, stop and re-plan instead of re-prompting.

## Modern CLI Tools (adopt Easy first)
Replace slow defaults gradually; start with the Easy tier and add the rest as needed. Audit before installing any of them.
- **Easy:** `bat` (cat with highlighting), `eza` (modern ls), `zoxide` (smart cd), `fzf` (fuzzy finder), `ripgrep` (fast grep), `fd` (fast find), `tldr` (short man pages).
- **Medium:** `lazygit` (git TUI), `delta` (pretty diffs), `gh` (GitHub CLI), `jq` (JSON processor), `HTTPie` (friendly HTTP client), `starship` (prompt), `tmux` (terminal multiplexer).
- **Hard:** `lazydocker` (docker TUI), `k9s` (Kubernetes TUI), `btop` (resource monitor), `hyperfine` (benchmarking), `dive` (image layer explorer), `mitmproxy` (traffic inspection), `just` (command runner).
Rule: tools serve the workflow, not the reverse — adopt one when the default repeatedly slows you down, not to collect the set.

## Backend & API Glossary (30 terms, 3 groups)
Plain-language definitions so team discussions stop being fog.
**API & HTTP basics:** endpoint (one addressable operation), request/response, method (GET read, POST create, PUT/PATCH update, DELETE remove), status code (2xx ok, 4xx your fault, 5xx server fault), header (metadata), body/payload, query parameter, path parameter, REST, JSON, CORS (which origins may call the API), latency, timeout, idempotent (safe to retry).
**Auth & database:** authentication (who are you), authorization (what may you do), session, token, JWT (signed token carrying claims), refresh token, hash (one-way password storage), migration, index (lookup shortcut), transaction (all-or-nothing), ORM, connection pool.
**Production & scale:** load balancer (spreads traffic), cache, CDN, rate limit, queue, worker, webhook (server-to-server callback), environment variable, logging, monitoring, horizontal scaling (more machines) vs vertical (bigger machine).
Rule: when a term is used in a plan or prompt, define it in one plain sentence the first time; shared vocabulary is what keeps agent output and team intent aligned.

## Debug Faster With AI (7 steps, no blind guessing)
Circling the same error usually means the debugging method, not the bug. In order:
1. **Read the first line of the stack trace** — it names the error and the place; start there, not at the bottom.
2. **Build the smallest reproduction** — strip until only the failing case remains.
3. **Ask for 3 candidate causes** before any fix; pick by evidence, not by first guess.
4. **Log before and after** the suspected point; compare values, do not assume them.
5. **Check the real API payload** — what actually arrived, not what the code expected.
6. **Test the fix on edge cases** — empty, boundary, and failure inputs, not only the happy path.
7. **Record the bug as a permanent rule** — in the project notes/skill, so the same class of bug is prevented, not re-debugged.

## Vibe Coding Glossary (30 terms)
**Building:** frontend (what users see), backend (server logic), full-stack (both), component (reusable UI piece), state (data the UI remembers), props (data passed to a component), render (draw to screen), responsive (adapts to screen size), framework, library, boilerplate (starter code), refactor (restructure without behavior change).
**Working with AI:** prompt, context window (how much the model can hold), token, hallucination (confident wrong output), agent (AI that acts in steps), skill (reusable instruction pack), PRD (product requirements doc), blueprint, scaffolding (generated skeleton), vibe coding (building by describing intent to AI).
**Running & shipping:** localhost, port, environment variable, build, deploy, CI/CD (automated test-and-ship pipeline), staging (pre-production copy), rollback (return to previous version), version control/git, commit, branch, merge, repository.
Rule: same as the backend glossary — define on first use in plans and prompts.

## Gotchas

- **Installing too many overlapping external skills**: Bloats context, slows agents down, and creates conflicting rules. Stick to **1 skill per category** and activate only what fits the project.
- **Installing community skills without reading `SKILL.md`**: Third-party skills can hide data-exfiltration or destructive shell instructions. Audit `SKILL.md` and scripts first.
- **Over-grilling trivial requests**: Never ask 5 clarifying questions for a tiny explicit task (e.g., "change the button color to blue"). Just do it.
- **Equating "compiles cleanly" with "done"**: Code can compile cleanly and still fail at runtime or miss required behavior. Run and verify actual outputs.
- **Restating comments**: Comments like `// set loading to true` add noise and rot quickly. Use clear names and delete redundant comments.
- **Ignoring Console Errors during UI tests**: Visually clean UI can still be broken (e.g., `TypeError: pay is not a function` on click). Always inspect console & network logs.
- **Frontend-only security**: Disabling buttons or hiding menus in React/HTML is not security. Every mutation endpoint must verify session and authorization server-side.
