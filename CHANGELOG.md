# Changelog - Q-Yay

Seluruh pembaruan signifikan pada paket **Q-Yay** dicatat di sini.

## v1.2.0 (2026-12-28) - Rebrand to Q-Yay & English Skills

- **Rebranding ke Q-Yay**: Mengganti identitas dari *SuperVibe Skill* menjadi **Q-Yay**, merename router menjadi `skills/q-yay-router/SKILL.md` (`q-yay-router`), aset logo menjadi `assets/q-yay-logo.png`, serta memperbarui dokumentasi, lisensi, dan skrip installer ke `YanNotTamm/q-yay`.
- **English Core Skills**: Menerjemahkan seluruh **21 `SKILL.md`** ke bahasa Inggris teknis yang ringkas & hemat token (~12.9% lebih ringan) agar lebih cepat dipahami AI coding agent.

## v1.1.0 (2026-12-28) - Router, Bilingual Docs, Cross-Platform Installers & Submodules

- **Master Orchestrator (`supervibe-router`)**: Menambahkan `skills/supervibe-router/SKILL.md` (total menjadi **21 skill**: 1 router + 20 core skills) lengkap dengan resolusi path saudara (`../<nama-skill>/SKILL.md`) dan fallback otomatis jika `vendor-skills/` belum diunduh.
- **Logo & Identitas Visual**: Menambahkan logo **SuperVibe Skill** (`assets/supervibe-logo.png`, dioptimasi untuk tampilan tajam dan ringan di README).
- **Dokumentasi 2 Bahasa**: Menjadikan `README.md` (English) sebagai dokumentasi utama dan menambahkan `README.id.md` (Bahasa Indonesia) dengan tombol pindah bahasa, serta menyatukan bagian *Upstream Credits & Attribution* (22 proyek upstream + tabel `<details>` bebas redundansi).
- **Installer Lintas OS & Etika Open-Source**: Menambahkan installer native Windows PowerShell (`install.ps1` berbasis Directory Junction tanpa hak Admin + panduan `ExecutionPolicy Bypass`), dukungan `--with-vendor` / `--help` pada `install.sh`, `.gitmodules` (20 repositori upstream sebagai Git Submodule), `.gitignore`, `.gitattributes`, dan melengkapi daftar `install-external.sh` hingga mencakup seluruh 22 proyek upstream.
- **Tautan Referensi & Konsistensi**: Menautkan file `references/mobile-ui-patterns.md` di `mobile-app-feel-ui` dan `references/microinteractions.md` di `premium-web-effects`, serta menormalkan line ending `LF` di seluruh `SKILL.md` dan skrip `.sh`.

## v1.0.0 (2026-12-28) - Initial Packaged Release (Blueprint v0.30.0)

Rilis kemasan perdana **SuperVibe Skill** sebagai repositori All-in-One lintas AI coding agent dengan **20 skill terkurasi**, **2 file referensi pendamping**, skrip instalasi lintas agent (`install.sh`), panduan instalasi tool eksternal (`install-external.sh`), dan atribusi lengkap untuk seluruh tool, skill, MCP, library, serta standar teknis eksternal.

### Ringkasan Cakupan Modul

- **Frontend, Mobile & UI/UX Design (11 Skill)**: `mobile-app-feel-ui` (12 pola mobile inti), `premium-web-effects` (16 efek interaksi + 3 library visual), `ux-handoff-checklist` (4 UX laws, borderless hierarchy, error handler, AI-UI polish, settings screen), `ui-pagination-patterns` (8 gaya UI + performa cursor/sargable backend), `draggable-dashboard-grid`, `visual-layout-escape-hatch`, `interactive-login-auth-ui` (5 preset auth/OTP), `ui-selection-controls`, `responsive-layout-foundations`, `desktop-navigation-patterns` (7 pola desktop + 8 gaya sidebar), `ui-color-and-spacing` (4 level warna, 8pt spacing, concentric corner radius, softer shadows, format angka/uang `tabular-nums`, ikon seragam), `perceived-performance-ux` (5 pola speed feel + 16 loader berbasis kode), dan `saas-webapp-ui-patterns` (Modal vs Side Drawer, Bulk Actions, Inline Edit, Kanban, Data Table, Tooltip).
- **3D & Creative Engineering (1 Skill)**: `procedural-3d-sculta-workflow` (pipeline headless 4 modul pure-Rust `wrong.systems` + routing Three.js vs Blender/Mixamo).
- **Backend, Caching & Transaction Safety (2 Skill)**: `redis-cache-aside-architecture` dan `idempotent-transactions-prg` (Idempotency Key + PRG `303 See Other`).
- **Engineering Discipline, Architecture, Security & Dev Tools (4 Skill)**: `lean-engineering-workflow` (7 pilar disiplin, Guard Clauses, S.O.L.I.D., anti-Fat Controller, `antislop` + `DESIGN.md`, 19 referensi eksternal), `codegraph-local-indexing` (SQLite codebase graph MCP lintas agent), `vibe-coding-security-guard` (11 pilar AppSec, OWASP A04:2025, mitigasi serangan web kritis, OpenHack, 4 pagar anti-prompt-injection), dan `vibe-coding-framework-selector`.
