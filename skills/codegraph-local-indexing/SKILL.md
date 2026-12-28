---
name: codegraph-local-indexing
description: Set up and use CodeGraph (100% local, MIT-licensed codebase knowledge graph via MCP) across any coding agent (Claude Code, Codex CLI, Gemini CLI, Cursor, Windsurf, OpenCode, GitHub Copilot, Antigravity) to map functions, callers, imports, and dependencies once so agents stop burning tokens on dozens of blind grep/read calls. Use whenever setting up a large repository, cutting coding-agent token costs, finding callers/impact before refactoring, or wiring CodeGraph MCP across coding agents.
---

# CodeGraph Local Indexing (Cross-Agent Token Saver)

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

## Agent Workflow When `.codegraph/` Exists

1. **Query the graph first**: Before running broad `grep`/`cat` sweeps, call CodeGraph MCP tools to locate symbol definitions, callers, import chains, and route handlers.
2. **Read only relevant target files**: Once the graph returns exact files and line numbers, read/edit only those files.
3. **Check impact before refactoring**: Query all dependents/callers of any modified symbol so no broken references slip through.

## Gotchas

- **Assuming `codegraph install` indexes projects**: `codegraph install` only wires MCP config into agents. You must still run `codegraph init` inside each repo to build `.codegraph/`.
- **Forgetting `.codegraph/` in `.gitignore`**: The local SQLite index is machine-local only. Add `.codegraph/` to `.gitignore`.
- **Stale index after CLI upgrades**: After `codegraph upgrade`, check `codegraph status`; if the index uses an older schema, run `codegraph index` to rebuild.
- **Unrealistic token-saving expectations**: Savings scale with repo size and task complexity (high on multi-file repos, negligible on 1-3 file projects).
- **Clean uninstall**: Run `codegraph uninstall` to remove MCP config and instruction blocks from all agents, and `codegraph uninit` inside a repo to delete `.codegraph/`.
