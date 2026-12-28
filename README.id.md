

# SuperVibe Skill
<p align="center">
  <img src="assets/supervibe-logo.png" alt="SuperVibe Skill Logo" width="240" />
</p>
<p align="center">
  <a href="README.md"><img src="https://img.shields.io/badge/English-Read_EN-1E293B?style=for-the-badge" alt="Read in English" /></a>
  <a href="README.id.md"><img src="https://img.shields.io/badge/Bahasa_Indonesia-Aktif-F59E0B?style=for-the-badge" alt="Bahasa Indonesia (Aktif)" /></a>
</p>

**All-in-One, Cross-Agent AI Coding Skills Pack** mengikuti standar terbuka **Agent Skills (`SKILL.md`)**. Dirancang agar sekali pasang langsung bisa dipakai di berbagai AI coding agent (**Claude Code**, **OpenAI Codex CLI**, **Gemini CLI**, **Antigravity IDE**, **Cursor**, **Windsurf**, **OpenCode**, hingga `~/.config/agents/skills`), dengan prinsip **anti-bloat**, **nol duplikasi**, dan **siap pakai untuk produksi**.

---

## Cara Install (Cross-Agent, Plug-and-Play)

### Opsi 1 (Tercepat): 1 Perintah Lintas OS via `npx skills`

```bash
# Direkomendasikan: install semua skill (supervibe-router + 20 core skills pendamping)
npx skills add YanNotTamm/supervibe-skill

# Atau install core skill mandiri (catatan: supervibe-router membutuhkan core skills di sebelahnya)
npx skills add YanNotTamm/supervibe-skill --skill lean-engineering-workflow
npx skills add YanNotTamm/supervibe-skill --skill vibe-coding-security-guard
```

### Opsi 2: Clone Repo & Link Otomatis ke Semua AI Coding Agent

Skrip installer otomatis menautkan skill dari `skills/` ke direktori skill standar seluruh AI coding agent (`~/.claude/skills`, `~/.codex/skills`, `~/.gemini/skills`, `~/.gemini/antigravity/skills`, `~/.cursor/skills`, `~/.windsurf/skills`, `~/.opencode/skills`, dan `~/.config/agents/skills`).

**macOS / Linux / Git Bash (`install.sh`):**

```bash
git clone https://github.com/YanNotTamm/supervibe-skill.git
cd supervibe-skill
./install.sh

# Opsional: pasang skill tertentu saja (disarankan agar konteks tetap ringan)
./install.sh supervibe-router lean-engineering-workflow vibe-coding-security-guard

# Opsional: sekalian unduh 20 repo upstream di vendor-skills/ (shallow submodule)
./install.sh --with-vendor
```

**Windows PowerShell (`install.ps1`, tanpa perlu Run as Administrator):**

```powershell
git clone https://github.com/YanNotTamm/supervibe-skill.git
cd supervibe-skill
.\install.ps1

# Opsional: pasang skill tertentu saja atau sertakan vendor-skills/
.\install.ps1 supervibe-router lean-engineering-workflow
.\install.ps1 -WithVendor

# Jika diblokir oleh ExecutionPolicy bawaan Windows:
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

> **Catatan tentang `vendor-skills/`:** Untuk menghormati lisensi, atribusi, dan riwayat commit pembuat asli sekaligus menjaga ukuran repositori tetap ringan (`< 1 MB`), 20 repositori upstream di dalam `vendor-skills/` ditautkan sebagai **Git Submodule** (`.gitmodules`). Clone awal hanya mengunduh inti **SuperVibe Skill**; gunakan `--with-vendor` / `-WithVendor` hanya bila kamu membutuhkan skrip, dataset, atau aset lengkap dari repositori upstream.

### Opsi 3: Tool, Skill & MCP Eksternal (Opsional)

Untuk melihat perintah instalasi resmi dari seluruh 22 proyek upstream/eksternal terkurasi (MCP server, CLI pentest, library scroll, visualisasi 3D, dll.):

```bash
chmod +x install-external.sh
./install-external.sh
```

---

## Cara Pakai Cepat dengan `supervibe-router`

Dengan [`skills/supervibe-router/SKILL.md`](skills/supervibe-router/SKILL.md), di proyek mana pun kamu cukup bilang ke AI coding agent:

> **"Pakai supervibe-router untuk bikin fitur X"**

Agent akan otomatis mengenali tahap pengembangan lalu membuka hanya **1–3 direktori skill (`skills/`) & aset upstream (`vendor-skills/`) yang paling tepat**, sehingga konteks tetap ringan dan fokus.

Contoh prompt singkat:
- *"Pakai supervibe-router untuk merancang fitur checkout & pembayaran yang aman."*
- *"Pakai supervibe-router untuk polish UI dashboard SaaS dan rapikan halaman login OTP."*
- *"Pakai supervibe-router untuk audit keamanan dan testing browser sebelum deploy."*

---

## Katalog 21 Skill dalam SuperVibe Skill (1 Router + 20 Core Skills)

| No | Nama Skill | Kategori | Fokus Utama |
| :--- | :--- | :--- | :--- |
| 00 | `supervibe-router` | Orchestrator / Router | Master orchestrator & peta direktori (13 tahap dev) untuk otomatis membuka 1–3 skill di `skills/` dan aset di `vendor-skills/` yang paling relevan |
| 01 | `mobile-app-feel-ui` | Frontend / Mobile UI | 12 pola aplikasi mobile (Bottom Sheet, Bottom Nav, Scroll Snap, Swipe, Pull to Refresh, Skeleton, FAB, Sticky Header, Toast, Stepper, Speed Dial, Hub & Spoke) + safe-area & `100dvh` |
| 02 | `premium-web-effects` | Frontend / Polish & Animasi | 16 efek micro-interaction, taktil (*Hold to Confirm*, *Before-After Slider*, *Drag to Reorder*), *Scroll Pinning*, *Parallax*, *Horizontal Scroll*, plus Vanta.js, Rough Notation & Lottie |
| 03 | `ux-handoff-checklist` | UX / Usability & Audit | 4 UX Laws (Jakob, Fitts, Proximity, Miller), borderless separation, 3-pilar error handler manusiawi, 3 langkah polish UI buatan AI, & 5 aturan layar Settings |
| 04 | `ui-pagination-patterns` | UI & Backend / Pagination | Matriks 8 gaya pagination UI + optimasi backend (*time-range filter*, cursor/keyset pagination, query SQL *sargable* `BETWEEN`, async export) |
| 05 | `draggable-dashboard-grid` | UI Interactions / Dashboard | Modular 12-kolom CSS Grid dengan FLIP spring reflow, Widget Palette, ghost snap placeholder, dan `touch-action: none` |
| 06 | `visual-layout-escape-hatch` | Workflow / Visual Layouting | Token `:root` rapi dan jalur keluar ke visual canvas **Recto** saat terjebak 2+ ronde *pixel tweaking* |
| 07 | `interactive-login-auth-ui` | UI Patterns / Authentication | 5 preset desain login & OTP interaktif (Neumorphic, Liquid-Wave, Brass Key/Padlock, Dual-Mode Password+OTP, Orbital Ring Morph pure HTML/CSS/JS) |
| 08 | `lean-engineering-workflow` | Engineering / Vibe Coding | 7 pilar disiplin (Grill Before Build, Laziness Protocol, Guard Clauses, S.O.L.I.D., anti-Fat Controller, TDD, Prove It Works, `antislop` + `DESIGN.md`, hemat token) |
| 09 | `ui-selection-controls` | UI Components / Inputs | Rumus cepat pemilihan 8 komponen pilihan & aksi (Segmented Control, Select, Combobox, Multi-Select, Context Menu, Command Palette `Cmd+K`) |
| 10 | `responsive-layout-foundations` | Frontend / Responsive CSS | Viewport meta, Mobile-First `@media`, Intrinsic Grid, `@container`, fluid `clamp()` WCAG 1.4.4, `min-width: 0`, dan `overflow-x: clip` |
| 11 | `desktop-navigation-patterns` | UI Architecture / Desktop Nav | Matriks 7 pola navigasi desktop + 8 gaya menu sidebar (Overlay, Push, Reveal, Icon Rail, Expanding Rail, Accordion, Two-Level, Floating) |
| 12 | `ui-color-and-spacing` | UI Design System | 4 level warna, 60-30-10, tinted neutrals, sistem spacing 8pt, *Concentric Corner Radius*, *Softer Shadows*, format uang `tabular-nums`, & satu set ikon tanpa emoji |
| 13 | `perceived-performance-ux` | UX Psychology / Async UX | 5 pola *Perceived Performance* (Skeleton, Optimistic UI + rollback, Undo Send, Labor Illusion, Deliberate Verification) + 16 loader berbasis kode |
| 14 | `procedural-3d-sculta-workflow` | 3D / Headless Pipeline | Pipeline 3D pure-Rust `wrong.systems` (`Sculta`, `Hullyeah`, `BoneDry`, `Jolteon`) via `sculta-mcp` + routing ekspor GLB ke Three.js vs Blender/Mixamo |
| 15 | `redis-cache-aside-architecture` | Backend / Caching | Pola *Cache-Aside* Redis (RAM vs Disk) lengkap dengan TTL, invalidasi, pencegahan *cache stampede*, dan *graceful fallback* |
| 16 | `codegraph-local-indexing` | Dev Tools / MCP Token Saver | Setup dan pemakaian **CodeGraph** (SQLite knowledge graph 100% lokal via MCP) lintas semua coding agent untuk menghemat token |
| 17 | `vibe-coding-security-guard` | Security / AppSec & AI Safety | 11 pilar AppSec, OWASP A04:2025 (Argon2id/bcrypt), mitigasi XSS/CSRF/Path Traversal/Clickjacking, uji pra-deploy **OpenHack**, & 4 pagar anti-prompt-injection |
| 18 | `vibe-coding-framework-selector` | Architecture / Tech Stack | Panduan pemilihan stack berbasis platform (Next.js, TanStack, Laravel + Filament, Expo, Flutter, Tauri) |
| 19 | `idempotent-transactions-prg` | Backend / Payment Safety | 3 lapis anti-double-charge: lock tombol frontend, HTTP `303 See Other` PRG, dan `Idempotency-Key` atomik di server |
| 20 | `saas-webapp-ui-patterns` | UI Architecture / SaaS UI | Matriks 7 pola workspace SaaS (*Modal vs Side Drawer*, *Bulk Actions*, *Inline Edit*, *Kanban Board*, *Data Table*, *Tooltip*) |

---

## Struktur Direktori

```text
supervibe-skill/
├── assets/
│   └── supervibe-logo.png
├── README.md                         # Dokumentasi utama (English)
├── README.id.md                      # Dokumentasi Bahasa Indonesia
├── CHANGELOG.md
├── LICENSE
├── .gitmodules                       # Submodule ke 20 repo upstream (vendor-skills/)
├── install.sh                        # Installer macOS / Linux / Git Bash
├── install.ps1                       # Installer Windows PowerShell (tanpa Admin)
├── install-external.sh
├── skills/
│   ├── supervibe-router/             # Master Orchestrator & peta direktori skill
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
└── vendor-skills/                    # Git Submodule ke 20 repo upstream (scripts, references, data & assets)
```

---

## Prinsip Pemakaian (Anti-Bloat)

1. **Pasang seperlunya**: Hindari mengaktifkan terlalu banyak skill sekaligus yang saling tumpang tindih; gunakan prinsip **maksimal 1 skill per kategori**.
2. **Audit sebelum pasang skill eksternal**: Selalu baca isi `SKILL.md` dan skrip di repositori pihak ketiga sebelum meng-install.
3. **Symlink untuk sinkronisasi cepat**: Dengan `install.sh` / `install.ps1`, cukup jalankan `git pull` di satu folder repo untuk memperbarui skill di semua AI coding agent secara bersamaan.

---

## Kredit Upstream & Atribusi

**SuperVibe Skill** dibangun di atas, mengintegrasikan praktik terbaik, dan berinteroperasi dengan berbagai proyek open-source, MCP server, library, framework, serta standar teknis dari komunitas. Seluruh hak cipta dan lisensi masing-masing proyek tetap berada pada pembuat aslinya.

### 1. External Agent Skills, Plugins & MCP Servers (22 Proyek Upstream)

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
<summary>📋 Lihat detail lengkap repositori, lisensi &amp; peran ekosistem (22 proyek)</summary>

| Nama | Pembuat / Organisasi | Repositori Resmi | Lisensi / Catatan | Peran dalam Ekosistem |
| :--- | :--- | :--- | :--- | :--- |
| **superpowers** | Obra | `https://github.com/obra/superpowers` | Open Source | Framework metodologi software dev (`brainstorm -> plan -> TDD -> code -> review`) |
| **skills (`grill-me`, `handoff`)** | Matt Pocock | `https://github.com/mattpocock/skills` | Open Source | Wawancara klarifikasi desain & ringkasan kesinambungan sesi `HANDOFF.md` |
| **ponytail** | Dietrich Gebert | `https://github.com/DietrichGebert/ponytail` | Open Source | Mentalitas senior engineer pragmatis & anti over-engineering |
| **better-auth/skills** | Better Auth | `https://github.com/better-auth/skills` | Open Source | Skill autentikasi & keamanan aplikasi (email/password, 2FA, organisasi, auth security) |
| **claude-mem** | thedotmack | `https://github.com/thedotmack/claude-mem` | Open Source | Memori & keputusan teknis persisten lintas sesi agent |
| **ui-ux-pro-max-skill** | nextlevelbuilder | `https://github.com/nextlevelbuilder/ui-ux-pro-max-skill` | Open Source | Katalog gaya, palet warna, dan pasangan tipografi UI |
| **VibeSec-Skill** | BehiSecc | `https://github.com/BehiSecc/VibeSec-Skill` | Open Source | Guardrail keamanan aplikasi untuk proyek *vibe coding* |
| **playwright-skill** | lackeyjb | `https://github.com/lackeyjb/playwright-skill` | Open Source | Otomasi pengujian UI browser untuk coding agent |
| **playwright-mcp** | Microsoft | `https://github.com/microsoft/playwright-mcp` | Apache-2.0 | MCP server resmi Playwright untuk inspeksi & interaksi browser nyata |
| **agent-browser** | Vercel Labs | `https://github.com/vercel-labs/agent-browser` | Open Source | Browser automation ringan khusus AI agent |
| **caveman** | Julius Brussee | `https://github.com/JuliusBrussee/caveman` | Open Source | Mode respons teknis super ringkas untuk efisiensi token |
| **humanizer** | blader | `https://github.com/blader/humanizer` | Open Source | Pembersih gaya tulisan kaku khas AI agar lebih alami |
| **pstack (`cursor/plugins`)** | Lauren Tan / Cursor | `https://github.com/cursor/plugins` | MIT | Disiplin anti-slop (*Laziness Protocol*, *Comment Sicko*, *Prove It Works*) |
| **Sculta & ekosistem `wrong.systems`** | wrong-nebula | `https://github.com/wrong-nebula/sculta` | GPL-3.0 | Pipeline 3D headless pure-Rust (`Sculta`, `Hullyeah`, `BoneDry`, `Jolteon`) & `sculta-mcp` |
| **CodeGraph** | Colby McHenry | `https://github.com/colbymchenry/codegraph` | MIT | Knowledge graph codebase 100% lokal (SQLite + MCP server) lintas 15+ coding agent |
| **anti-slop (`antislop-ai`)** | Miqdad Badjuber | `https://github.com/miqdadbadjuber/anti-slop` | Open Source | Filter aturan anti-slop UI, teks hype, dan komentar redundan |
| **OpenHack** | OpenHack AI | `https://github.com/openhackai/openhack` | Open Source | Source code security scanner & AI pentest lokal berbasis Docker (hanya target berizin) |
| **antialgorithm** | mankidev | `https://github.com/mankidev/antialgorithm` | MIT | Skill ideasi kreatif anti-klise yang melewati pilihan pertama yang pasaran |
| **Scrolltide AI Studio (`ai-studio-skill`)** | Scrolltide | `https://github.com/scrolltide/ai-studio-skill` | MIT (skrip/instruksi); build © Scrolltide | 12 build website berbasis scroll (*scroll films*, *parallax*) + Playwright scrollshot QA |
| **Visualize** | Aaryan1524 | `https://github.com/Aaryan1524/Visualize` | Open Source | Generator visualisasi & cutaway 3D WebGL offline lengkap dengan narasi suara |
| **claude-shorts-skills** | fahniazz | `https://github.com/fahniazz/claude-shorts-skills` | Open Source | Pipeline render lokal video pendek kartun 3D & Minecraft via Three.js + Remotion |
| **sprite-stacking** | loktar00 | `https://github.com/loktar00/sprite-stacking` | MIT | Resep pseudo-3D pixel art dari tumpukan slice 2D dalam satu file HTML |

</details>

### 2. Library Visual, Framework & Developer Tools

- **Vanta.js** (`https://www.vantajs.com`): Latar belakang hero animasi WebGL/Three.js.
- **Rough Notation** (`https://roughnotation.com`): Anotasi sorotan dan garis bawah SVG bergaya tulisan tangan.
- **Lottie / LottieFiles** (`https://lottiefiles.com`): Ekosistem animasi vektor JSON ringan.
- **GSAP (ScrollTrigger)**, **Three.js**, & **Remotion**: Mesin animasi scroll, grafis 3D web, dan rendering video terprogram.
- **Recto**: Kanvas visual HTML/CSS dua arah untuk penyuntingan layout presisi tanpa membuang token prompt.
- **Redis**: In-memory data store untuk arsitektur *Cache-Aside*.
- **Next.js**, **TanStack**, **Laravel & Filament**, **Expo**, **Flutter**, & **Tauri**: Ekosistem framework web, mobile, dan desktop yang menjadi acuan `vibe-coding-framework-selector`.

### 3. Standar Keamanan, Web & Riset UX

- **OWASP Foundation** (OWASP Top 10 & A04:2025 Cryptographic Failures): Standar keamanan aplikasi web dan hashing kata sandi (Argon2id/bcrypt).
- **W3C WCAG 2.1 / 2.2** (SC 1.4.4 Resize Text & SC 1.4.11 Non-text Contrast): Standar aksesibilitas tipografi dan kontras komponen UI.
- **web.dev** & **MDN Web Docs**: Referensi fondasi CSS responsif, Container Queries, dan keamanan header HTTP (`CSP`, `303 See Other`).
- **Nielsen Norman Group (NN/g)**: Prinsip validasi form (*reward early, punish late*) dan pesan error yang dapat ditindaklanjuti.
- **Riset UX Klasik**: Paul Fitts (1954, *Fitts's Law*), George A. Miller (1956, *Miller's Law*), Steven Hoober (2013, *Mobile Thumb Zone*), Mike Krieger (2011, *Optimistic UI*), dan Ryan Buell & Michael Norton (Harvard Business School, 2011, *Labor Illusion*).

---

## Lisensi

Seluruh berkas `SKILL.md`, skrip instalasi, dan dokumentasi asli di dalam **SuperVibe Skill** dirilis di bawah lisensi **MIT** (lihat berkas `LICENSE`). Seluruh tool, skill, MCP server, dan library eksternal yang dirujuk tetap tunduk pada lisensi masing-masing proyek aslinya.
