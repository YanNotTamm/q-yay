---
name: codegraph-local-indexing
description: Local SQLite CodeGraph MCP setup to cut agent token spend, plus read-only codebase floorplan map (denah rumah) for owners. Use for large repos or impact checks.
---

# CodeGraph Local Indexing & Human-Language Codebase Map

Index a repository once into a 100% local SQLite knowledge graph (functions, call graph, imports, routes, and file dependencies) and query the graph first via MCP across any coding agent instead of burning dozens of blind `grep` and file-read calls.

## When to Use

- Medium-to-large codebases where agents otherwise make 15-40 `grep`/`read` calls just to trace function flows or dependencies.
- Cutting token/subscription cost across **all coding agents** (Claude Code, Cursor, Codex CLI, Gemini CLI, Windsurf, OpenCode, Copilot, Antigravity) while keeping code **100% local** (no API key, no external uploads).
- Before cross-file refactors so all callers and blast radius are visible upfront.

## Cross-Agent Setup (3 Steps)

1. **Install the CodeGraph CLI (standalone bundle, no native build prerequisites)**:
   - macOS / Linux: `curl -fsSL https://raw.githubusercontent.com/colbymchenry/codegraph/main/install.sh | sh`
   - Windows (PowerShell): `irm https://raw.githubusercontent.com/colbymchenry/codegraph/main/install.ps1 | iex`
   - Or via npm: `npm i -g @colbymchenry/codegraph` (open a new terminal so `codegraph` is on `PATH`).
2. **Wire it into every installed coding agent**:
   - Run `codegraph install` (or `npx @colbymchenry/codegraph` to install + wire in one command; non-interactive: `codegraph install --yes` or `codegraph install --target=claude,cursor,codex,gemini --yes`).
   - Registers the MCP server (`codegraph serve --mcp`) in detected agents and appends concise instructions to `CLAUDE.md` / `AGENTS.md` / `GEMINI.md`.
   - **Restart the coding agent** to activate MCP.
3. **Initialize the graph per project (once per repo)**:
   - Run `cd <project-dir> && codegraph init`.
   - Creates local `.codegraph/` and enables *auto-sync* (file watcher updates the graph on edits/deletes).

## Why index once (the session-restart tax)
Every new agent session otherwise re-reads the codebase from zero, burning thousands of tokens before the first real question. Indexing once into a knowledge graph turns later sessions into map lookups. Marketing claims like "a $20 plan that feels like $200" depend on project size — the saving is real on medium/large repos and negligible on small ones; measure token spend before/after on your own repo instead of trusting the slogan.
- **Alternative indexer: Graphify** (free, open source, Apache-2.0). Scans a project once — code plus docs, SQL schemas, configs, PDFs — and builds a queryable knowledge graph in `graphify-out/` (`graph.html` clickable map, `GRAPH_REPORT.md`, `graph.json`). Code is parsed locally with tree-sitter AST: deterministic, every edge explained, no vector store, no LLM, nothing leaves the machine; semantic coverage of docs/media needs a model/API key.
- **Works across agents, not one vendor:** one install registers the `/graphify` skill for Claude Code, Cursor, Codex, Gemini CLI, GitHub Copilot, OpenCode, Aider, Antigravity, and 20+ assistants on macOS/Linux/Windows. Install: `uv tool install graphifyy` (PyPI package has a double y; other `graphify*` packages are unaffiliated), then `graphify install` (add `--platform codex` etc. per agent, `--project` to install into the repo). Needs Python 3.11.5-3.14. Hooks can nudge the agent to query the graph before grep/read.
- Same principle as CodeGraph; pick one indexer per repo, audit the tool before running it, and never install third-party code without the owner's permission.

## Agent Workflow When `.codegraph/` Exists

1. **Query the graph first**: Before running broad `grep`/`cat` sweeps, call CodeGraph MCP tools to locate symbol definitions, callers, import chains, and route handlers.
2. **Read only relevant target files**: Once the graph returns exact files and line numbers, read/edit only those files.
3. **Check impact before refactoring**: Query all dependents/callers of any modified symbol so no broken references slip through.

## Part B: Human-Language Codebase Floorplan Map (Owner Audit Mode)

Use this **read-only** workflow whenever a project owner asks you to read the whole app and explain what is inside in plain human language (e.g., *"map my app like a house floorplan"*, *"I own this codebase but don't remember what's inside"*). **Strict gate**: Do **not** modify any application code, and present the blueprint first before writing any map or diagram file.

### 5 Mandatory Mapping Rules

1. **Ground every node in real files (zero invention)**: Every component or box on the map MUST point to an actual file or folder path in the repository. If you are uncertain about a file's purpose or connection, explicitly label it **`unverified`** (Indonesian: **`belum terverifikasi`**) - never guess or invent paths.
2. **Explain using a house floorplan analogy**: Adapt the rooms to match what actually exists in the app:
   - **Living Room (*Ruang Tamu*)** = user-facing pages, screens, and UI components.
   - **Kitchen (*Dapur*)** = server handlers, API routes, background jobs, and business logic.
   - **Warehouse (*Gudang*)** = database schemas, migrations, cache, and file storage.
   - **Front Door (*Pintu Masuk*)** = login, sessions, permissions, and auth middleware.
   - Add extra rooms only when present in the repo (e.g., *Mailbox* = email/webhook handlers, *Fuse Box* = `.env`/config/deployment).
3. **Mandatory 4-field room card**: For **every** room, list:
   - **Human-friendly name** (no raw jargon alone).
   - **Real file/folder path(s)** in the repo.
   - **One-sentence responsibility** explaining what it actually does.
   - **Connected rooms** (which rooms talk to it or receive data from it).
4. **Flag typical AI-built app blind spots** (cross-reference `vibe-coding-security-guard`):
   - Hardcoded API keys or secrets committed inside source code.
   - API/server endpoints missing authentication or authorization checks.
   - Open database tables (missing or overly permissive *Row Level Security / RLS* policies).
   - Incoming webhooks missing signature verification.
5. **Owner-ready closing block**: End the map with:
   - A **5-line `"What My App Does"` summary** (*"Isi Aplikasi Saya"*) written so the owner can read it aloud when someone asks what the app does.
   - A list of **open questions** that cannot be answered from source code alone (e.g., hosting rules, external dashboard settings, live `.env` values, billing limits).

### Read-Only Approval Workflow

1. Scan the repo structure (use `.codegraph/` first if present to save tokens) without editing any file.
2. Present the **floorplan blueprint** (rooms, paths, connections, blind-spot flags, 5-line summary, open questions) in chat first.
3. Wait for the owner's approval before creating or saving any standalone map/diagram file (e.g., `docs/APP_MAP.md` or Mermaid diagram).

## Quick Repo Diagram (no agent needed)
Changing one word in a public GitHub URL can render the repository structure as a diagram (public repos only). No AI agent is required — it is a hosted viewer trick. Useful for a first look at an unfamiliar repo before cloning; for private repos or deep understanding, use the local indexing tools above instead, and never paste private repo URLs into third-party viewers.

## Gotchas

- **Assuming `codegraph install` indexes projects**: `codegraph install` only wires MCP config into agents. You must still run `codegraph init` inside each repo to build `.codegraph/`.
- **Forgetting `.codegraph/` in `.gitignore`**: The local SQLite index is machine-local only. Add `.codegraph/` to `.gitignore`.
- **Stale index after CLI upgrades**: After `codegraph upgrade`, check `codegraph status`; if the index uses an older schema, run `codegraph index` to rebuild.
- **Unrealistic token-saving expectations**: Savings scale with repo size and task complexity (high on multi-file repos, negligible on 1-3 file projects).
- **Clean uninstall**: Run `codegraph uninstall` to remove MCP config and instruction blocks from all agents, and `codegraph uninit` inside a repo to delete `.codegraph/`.
