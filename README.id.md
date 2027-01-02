

# Q-Yay
<p align="center">
  <img src="assets/q-yay-logo.png" alt="Q-Yay Logo" width="240" />
</p>
<p align="center">
  <a href="README.md"><img src="https://img.shields.io/badge/English-Read_EN-1E293B?style=for-the-badge" alt="Read in English" /></a>
  <a href="README.id.md"><img src="https://img.shields.io/badge/Bahasa_Indonesia-Aktif-F59E0B?style=for-the-badge" alt="Bahasa Indonesia (Aktif)" /></a>
  <img src="https://img.shields.io/badge/Versi-v1.15.1-10B981?style=for-the-badge" alt="Versi v1.15.1" />
</p>

**Q-Yay (*Quality Your Agents Yield*)** — **All-in-One, Cross-Agent AI Coding Skills Pack** mengikuti standar terbuka **Agent Skills (`SKILL.md`)**. Dirancang agar sekali pasang langsung bisa dipakai di berbagai AI coding agent (**Claude Code**, **OpenAI Codex CLI**, **Gemini CLI**, **Antigravity IDE**, **Cursor**, **Windsurf**, **OpenCode**, **GitHub Copilot**, hingga `~/.agents/skills`), dengan prinsip **anti-bloat**, **nol duplikasi**, dan **siap pakai untuk produksi**.

---

## Yang Baru di v1.15.1 (Sejak v1.2.0)

**Q-Yay** memuat **38 skill inti** (`q-yay-router` + 37 skill pendamping), **5 blueprint referensi mendalam**, **16 template HTML siap jalan** (5 login/OTP + 11 mikro-interaksi UI animasi), dan **skrip validator tanpa dependensi**.

- **Fine-Tune Audit, 16 Template HTML Motion-Ready & Penguatan Validator (`v1.15.1`)**:
  - Mendesain ulang penuh seluruh **5 preset `interactive-login-auth-ui/templates/` (`preset-a` s/d `preset-e`)** dengan kedalaman visual, motion halus, 100% *offline self-contained*, tombol `Fill demo` sekali klik, dan hook `betterAuthAdapter` tetap utuh.
  - Memoles seluruh **11 template `animated-ui-templates/templates/` (`01–11`)** dengan seluruh aset base64 asli tetap utuh — menambahkan `:focus-visible`, `prefers-reduced-motion` + tombol **`Play Motion Preview`** otomatis saat *Reduce Motion* OS aktif, memperbaiki bentrok `rAF` (`05`), geser/scrub brightness (`06`), konversi mata uang odometer klik (`09`), odometer Euro (`10`), serta paste 4 digit + shake error (`11`).
  - Mendaftarkan 3 skill yatim (`ux-laws-practical`, `named-layout-patterns`, `card-design-variants`) ke Stage 4 `q-yay-router`, memisahkan label skill eksternal dari `vendor-skills/`, memadatkan deskripsi frontmatter (**`6868` → `5949 / 7000` karakter**), memperjelas batas `ux-laws-practical` vs `ux-handoff-checklist`, merapikan `local-ai-media-tools`, dan melengkapi `game-builder-3d`.
  - Memperkuat `scripts/validate.{ps1,sh}` (eksklusi `vendor-skills/` + cek cakupan router & README), menyinkronkan kedua README (menghapus klaim `< 1 MB`), dan menormalisasi EOL git index `install.cmd` & `install.ps1`.

- **Template Animasi, Tools Media AI Lokal, Game Builder 3D & Router Fleksibel (`v1.11.0–v1.15.0`)**:
  - **v1.15.0**: Menambahkan `animated-ui-templates` (11 template HTML mikro-interaksi dengan `prefers-reduced-motion`), `local-ai-media-tools` (WanGP, Forma, NeonClipping, Reanimate, OpenMotion, Render Anything & pipeline motion video), `game-builder-3d` (game browser 3D/voxel/9:16 via OpenGame), pemuatan skill fleksibel per tahap di `q-yay-router`, plus cek pra-rilis, 20 prinsip motion/UX, dan panduan SSH Endlessh.
  - **v1.14.0**: Menambahkan `card-design-variants` (15 desain kartu bernama) dan `web-performance-diagnosis` (ukur DNS/TCP/TLS/TTFB/transfer/render sebelum perbaikan).
  - **v1.13.0**: Menambahkan `ux-laws-practical` (7 uji hukum UX terukur) dan `named-layout-patterns` (bento grid, marquee, sticky stacking cards).
  - **v1.12.0**: Menambahkan `design-system-governance`, `ui-audit-master` (audit A-F 6 bagian termasuk dashboard TV), dan `csr-vs-ssr`.

- **3 Skill Baru Riset, Media & Distribusi + 3 Submodule Vendor (`v1.10.0`)**:
  - Menambahkan `web-research-specialist` (alur kerja riset 5 fase, hierarki otoritas sumber 4-tier, triangulasi, penandaan tanggal/versi, nol URL/klaim karangan).
  - Menambahkan `mira-video-transcript` (diadaptasi dari **`Mira-AI-Tools/mira-skill`**, MIT) + `vendor-skills/mira-skill` untuk TikTok, Instagram Reels/carousel, YouTube, Pinterest, X, Facebook, dan halaman web via Mira MCP (`parse_video`, `get_result`, `get_account`).
  - Menambahkan `social-media-distribution-postiz` (skill MIT original) + `vendor-skills/postiz-agent` (AGPL-3.0) & `vendor-skills/postiz-content-skills` (MIT) untuk penjadwalan konten di 28+ kanal via Postiz CLI/MCP dengan gerbang persetujuan draft-first dan pipeline opsional SEO-ke-Shorts.
  - Menambahkan Stage **14–16** di `q-yay-router` (17 tahap dev), memperbarui `.gitmodules` (24 submodule), dan melengkapi `install-external.sh` (26 proyek upstream terkurasi).

- **Skill Baru `cinematic-scroll-storytelling` & Gerbang 4 Pilihan Landing Page (`v1.9.0`)**:
  - Menambahkan `cinematic-scroll-storytelling` (diadaptasi dari **Meng To / `MengTo/Skills`**, MIT) dengan struktur baku **6 babak adegan** (*Hook -> Masalah -> 3–5 Adegan Solusi -> Bukti Nyata -> Klimaks -> CTA Akhir*), **GSAP `ScrollTrigger` pin+scrub + Lenis**, parallax berlapis, indikator bab, 5 pagar wajib (`prefers-reduced-motion` versi diam tetap terbaca, kontras teks WCAG AA di atas visual, 6 aturan `anti-slop-ui`, bukti dilarang karangan, uji screenshot tiap adegan HP & desktop), serta alur storyboard blueprint sebelum coding.
  - Mengunci **4 pilihan wajib jenis landing page** di `project-kickoff-intake` saat membuat app/landing page baru yang formatnya belum ditentukan: *Cinematic scroll storytelling*, *Landing page klasik*, *Landing page katalog/portofolio*, atau *Tanpa landing page (langsung app/dashboard)*.
  - Menghubungkan `vendor-skills/mengto-skills` ke `.gitmodules` (21 submodule) dan `install-external.sh` (23 proyek upstream terkurasi).
  - Menambahkan **wizard installer interaktif 2 bahasa (English / Bahasa Indonesia)** (`--wizard` / `-Wizard`, `--lang id|en` / `-Lang id|en`, dan `--yes` / `-Yes`) di `install.sh` dan `install.ps1`.

- **Konteks Lebih Ringan & Installer Zero-Bloat (`v1.8.0`)**:
  - Memangkas seluruh 24 `description` frontmatter `SKILL.md` hingga **~58%** agar tidak memangkas budget konteks agent dengan banyak skill terpasang.
  - Memperbarui `install.sh` dan `install.ps1` dengan **deteksi otomatis agent** di 13 direktori standar (termasuk `~/.gemini/config/skills`, `~/.agents/skills`, `~/.copilot/skills`, dan `~/.config/opencode/skills`), mode **`--router-only` / `-RouterOnly`** (via `.q-yay-root`), **`--project <dir>`**, **`--uninstall`**, **`--list`**, **`--all-agents`**, **`--copy`**, dan **`--show-external`**.
  - Memperbaiki alur OTP **Better Auth** (`sendVerificationOtp` -> `signIn.emailOtp` + rate limit OTP & `allowedAttempts: 5`), menambah mitigasi **Webhook HMAC** & **Mass Assignment / IDOR** di `vibe-coding-security-guard`, memperbaiki kontras **WCAG AA** (`>= 4.5:1`) & overflow **`375px`** pada template/tombol, menambah proteksi *in-flight submit*, menyelaraskan z-index/clearance `tab-bar-animations.md` dengan `mobile-ui-patterns.md`, menambah **Astro** di `vibe-coding-framework-selector`, dan menambah `scripts/validate.{sh,ps1}`.

- **Skill Baru `project-kickoff-intake` (`v1.7.0`)**: Kuesioner kickoff 1 pesan khusus proyek baru (bidang usaha/jenis web, fokus perangkat, bahasa UI, gaya visual & warna brand, auth/keamanan, fitur utama, stack) lengkap dengan peta routing agar `q-yay-router` memilih skill paling optimal sejak awal.
- **Skill Baru `anti-slop-ui` (`v1.6.0`)**: Kerangka 6 istilah UI presisi (*Visual Hierarchy*, *Spacing System 8px*, *Type Scale 3 ukuran*, *Semantic Color*, *Thumb Zone `>= 44px`*, *Micro-Interaction 150-300ms*), larangan eksplisit anti-slop, audit mandiri 6 pertanyaan, dan 2 prompt siap pakai (bikin UI baru & audit UI lama).
- **Skill Baru `file-upload-ux` (`v1.5.0`)**: Standar upload file anti-menebak berbasis blueprint dengan drop zone glow saat drag-over, progres `%` + sisa waktu per file, queue multi-file independen, Retry & Cancel di tempat, validasi pra-upload, bukti thumbnail/nama/tipe/ukuran, tombol HP `>= 48px`, dan QA screenshot 5 keadaan HP/desktop.
- **Peta Denah Rumah Codebase (`v1.5.0`)**: Menambahkan **Part B** pada `codegraph-local-indexing` untuk memetakan repo seperti denah rumah (*Ruang Tamu*, *Dapur*, *Gudang*, *Pintu Masuk*) berbasis file asli, menandai titik rawan aplikasi AI, plus ringkasan 5 baris dan pertanyaan terbuka.
- **5 Template HTML Login + Keamanan Better Auth (`v1.4.0`)**: File HTML/CSS/JS mandiri `templates/preset-a` sampai `preset-e` di dalam `interactive-login-auth-ui` lengkap dengan hook `betterAuthAdapter` dan panduan `references/better-auth-security.md` (`rateLimit`, `trustedOrigins`, cookie `HttpOnly`+`Secure`, anti-enumeration, proteksi `/admin`).
- **6 Peningkatan Skill Inti (`v1.3.0`)**:
  - `vibe-coding-security-guard`: **Pilar #12** (*Admin Surface Hardening & Sensitive Paths* via VPN / Zero-Trust / IP allowlist).
  - `mobile-app-feel-ui`: `references/tab-bar-animations.md` (**6 blueprint animasi bottom tab bar** HTML/CSS/SVG/JS).
  - `ui-color-and-spacing`: **Part D** (aturan gap `inside < outside`, rumus *half-leading* `line-height`, ritme list seragam, dan CSS `text-box: trim-both`).
  - `premium-web-effects`: `references/button-styles.md` (**8 gaya tombol CSS siap pakai**).
  - `ux-handoff-checklist`: *Form Sign-Up & Input Ergonomics* (`min-height: 48px`, `font-size: 16px`, tandai `(Optional)` saja).
  - `saas-webapp-ui-patterns`: **Pola #8** (*Empty-State Onboarding Checklist* + catatan lisensi Driver.js, Shepherd.js, Midone UI, dan Intro.js).

Lihat [`CHANGELOG.md`](CHANGELOG.md) untuk riwayat lengkap tiap versi.

---

## Cara Install (Cross-Agent, Plug-and-Play)

### Opsi 1 (Tercepat): 1 Perintah Lintas OS via `npx skills`

```bash
npx skills add YanNotTamm/q-yay
```

*Mau pasang skill mandiri tertentu saja?* Jalankan `npx skills add YanNotTamm/q-yay --skill <nama-skill>` (contoh: `lean-engineering-workflow` atau `vibe-coding-security-guard`; catatan: `q-yay-router` membutuhkan skill inti di sebelahnya).

### Opsi 2: Clone Repo & Jalankan Wizard Interaktif EN/ID

Installer otomatis mendeteksi AI coding agent yang terpasang di 13 direktori skill global standar (`~/.claude/skills`, `~/.codex/skills`, `~/.gemini/skills`, `~/.gemini/config/skills`, `~/.gemini/antigravity/skills`, `~/.cursor/skills`, `~/.windsurf/skills`, `~/.codeium/windsurf/skills`, `~/.opencode/skills`, `~/.config/opencode/skills`, `~/.copilot/skills`, `~/.agents/skills`, dan `~/.config/agents/skills`). Setiap blok kode di bawah ini **aman langsung disalin & di-paste apa adanya** (tanpa komentar `#` di dalam blok):

**Windows (CMD atau PowerShell — tanpa Admin dan bebas error ExecutionPolicy):**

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

Wizard akan membersihkan layar, menampilkan logo Q-Yay, memberi pilihan **English** atau **Bahasa Indonesia**, lalu menanyakan mode instalasi yang diinginkan.

<details>
<summary>Opsi flag CLI non-interaktif (lewati wizard)</summary>

| Kebutuhan | macOS / Linux / Git Bash | Windows (CMD / PowerShell) |
| :--- | :--- | :--- |
| Zero-Bloat (`q-yay-router` saja) | `./install.sh --lang id --router-only` | `.\install.cmd -Lang id -RouterOnly` |
| Pasang semua 38 skill inti | `./install.sh --lang id --yes` | `.\install.cmd -Lang id -Yes` |
| Pasang khusus satu proyek | `./install.sh --project /path/to/app --router-only` | `.\install.cmd -Project C:\path\to\app -RouterOnly` |
| Pasang skill tertentu saja | `./install.sh q-yay-router lean-engineering-workflow` | `.\install.cmd q-yay-router lean-engineering-workflow` |
| Sekalian unduh 24 repo `vendor-skills/` | `./install.sh --with-vendor` | `.\install.cmd -WithVendor` |
| Update repo & tautkan skill baru | `./install.sh --update` | `.\install.cmd -Update` |
| Lihat daftar 38 skill | `./install.sh --list` | `.\install.cmd -List` |
| Uninstall Q-Yay bersih | `./install.sh --uninstall` | `.\install.cmd -Uninstall` |

*Ingin memanggil PowerShell langsung?* Ganti `.\install.cmd` dengan `powershell -NoProfile -ExecutionPolicy Bypass -File .\install.ps1`.

</details>

> **Catatan tentang `vendor-skills/`:** Untuk menghormati lisensi, atribusi, dan riwayat commit pembuat asli, 24 repositori upstream di dalam `vendor-skills/` ditautkan sebagai **Git Submodule** (`.gitmodules`). Clone awal hanya mengunduh inti **Q-Yay**; gunakan `--with-vendor` / `-WithVendor` hanya bila kamu membutuhkan skrip, dataset, atau aset lengkap dari repositori upstream.

### Opsi 3: Tool, Skill & MCP Eksternal (Opsional)

Untuk melihat perintah instalasi resmi dari seluruh 26 proyek upstream/eksternal terkurasi (MCP server, CLI pentest, library scroll, visualisasi 3D, dll.):

```bash
chmod +x install-external.sh
./install-external.sh
```

### Cara Update Q-Yay (Saat Ada Skill Baru)

- **Pengguna clone + installer** (otomatis `git pull --ff-only`, menautkan skill baru, mempertahankan mode `--router-only`, dan menyinkronkan `vendor-skills/` jika sudah aktif):
  - macOS / Linux / Git Bash: `./install.sh --update`
  - Windows: `.\install.cmd -Update` (atau `.\install.ps1 -Update`)
- **Pengguna `npx skills`**: Jalankan ulang `npx skills add YanNotTamm/q-yay` (atau `npx skills update`).

---

## Cara Pakai Cepat dengan `q-yay-router`

Dengan [`skills/q-yay-router/SKILL.md`](skills/q-yay-router/SKILL.md), di proyek mana pun kamu cukup bilang ke AI coding agent:

> **"Pakai q-yay-router untuk bikin fitur X"**

Agent akan otomatis mengenali tahap pengembangan lalu membuka **direktori skill yang paling tepat per tahap, secara fleksibel (`skills/`) & aset upstream (`vendor-skills/`) yang paling tepat**, sehingga konteks tetap ringan dan fokus.

Contoh prompt singkat:
- *"Pakai q-yay-router untuk merancang fitur checkout & pembayaran yang aman."*
- *"Pakai q-yay-router untuk polish UI dashboard SaaS dan rapikan halaman login OTP."*
- *"Pakai q-yay-router untuk audit keamanan dan testing browser sebelum deploy."*

---

## Katalog 38 Skill dalam Q-Yay (1 Router + 37 Core Skills)

| No | Nama Skill | Kategori | Fokus Utama |
| :--- | :--- | :--- | :--- |
| 00 | `q-yay-router` | Orchestrator / Router | Master orchestrator & peta direktori (17 tahap dev) untuk otomatis membuka skill yang paling relevan per tahap secara fleksibel di `skills/` dan aset di `vendor-skills/` yang paling relevan |
| 01 | `mobile-app-feel-ui` | Frontend / Mobile UI | 12 pola aplikasi mobile + **6 blueprint animasi bottom tab bar** (Sliding Pill, Liquid Bulge, Floating Notch, Icon Fill, Expanding Label, Bubble Float), safe-area & `100dvh` |
| 02 | `premium-web-effects` | Frontend / Polish & Animasi | 16 efek micro-interaction & taktil, **8 gaya tombol siap pakai** (Soft UI, Glassmorphism, Neo-brutalism, Claymorphism, AI Gradient Border, Tactile 3D, Ghost Fill, Retro Pixel), *Scroll Pinning*, *Parallax*, plus Vanta.js, Rough Notation & Lottie |
| 03 | `ux-handoff-checklist` | UX / Usability & Audit | 4 UX Laws (Jakob, Fitts, Proximity, Miller), borderless separation, ergonomi form & input (`48px`, tandai `(Optional)` saja), 3-pilar error handler, polish UI buatan AI, & 5 aturan layar Settings |
| 04 | `ui-pagination-patterns` | UI & Backend / Pagination | Matriks 8 gaya pagination UI + optimasi backend (*time-range filter*, cursor/keyset komposit, query SQL *sargable* *half-open date ranges*, async export) |
| 05 | `draggable-dashboard-grid` | UI Interactions / Dashboard | Modular 12-kolom CSS Grid dengan FLIP spring reflow, Widget Palette, ghost snap placeholder, dan `touch-action: none` |
| 06 | `visual-layout-escape-hatch` | Workflow / Visual Layouting | Token `:root` rapi dan jalur keluar ke visual canvas **Recto** saat terjebak 2+ ronde *pixel tweaking* |
| 07 | `interactive-login-auth-ui` | UI Patterns / Authentication | 5 preset desain login & OTP interaktif lengkap dengan **template HTML siap pakai** (`templates/preset-*.html`) + integrasi keamanan **Better Auth** (`references/better-auth-security.md`) |
| 08 | `lean-engineering-workflow` | Engineering / Vibe Coding | 7 pilar disiplin (Grill Before Build, Laziness Protocol, Guard Clauses, S.O.L.I.D., anti-Fat Controller, TDD, Prove It Works, `antislop` + `DESIGN.md`, hemat token) |
| 09 | `ui-selection-controls` | UI Components / Inputs | Rumus cepat pemilihan 8 komponen pilihan & aksi (Segmented Control, Select, Combobox, Multi-Select, Context Menu, Command Palette `Cmd+K`) |
| 10 | `responsive-layout-foundations` | Frontend / Responsive CSS | Viewport meta, Mobile-First `@media`, Intrinsic Grid, `@container`, fluid `clamp()` WCAG 1.4.4, `min-width: 0`, dan `overflow-x: clip` |
| 11 | `desktop-navigation-patterns` | UI Architecture / Desktop Nav | Matriks 7 pola navigasi desktop + 8 gaya menu sidebar (Overlay, Push, Reveal, Icon Rail, Expanding Rail, Accordion, Two-Level, Floating) |
| 12 | `ui-color-and-spacing` | UI Design System | 4 level warna, 60-30-10, tinted neutrals, spacing 8pt, aturan gap presisi (*half-leading* `line-height` & `text-box: trim-both`), *Concentric Corner Radius*, *Softer Shadows*, `tabular-nums`, & ikon seragam |
| 13 | `perceived-performance-ux` | UX Psychology / Async UX | 5 pola *Perceived Performance* (Skeleton, Optimistic UI + rollback, Undo Send, Labor Illusion, Deliberate Verification) + 16 loader berbasis kode |
| 14 | `procedural-3d-sculta-workflow` | 3D / Headless Pipeline | Pipeline 3D pure-Rust `wrong.systems` (`Sculta`, `Hullyeah`, `BoneDry`, `Jolteon`) via `sculta-mcp` + routing ekspor GLB ke Three.js vs Blender/Mixamo |
| 15 | `redis-cache-aside-architecture` | Backend / Caching | Pola *Cache-Aside* Redis (RAM vs Disk) lengkap dengan TTL, invalidasi, pencegahan *cache stampede*, dan *graceful fallback* |
| 16 | `codegraph-local-indexing` | Dev Tools / MCP Token Saver | **CodeGraph** (SQLite knowledge graph 100% lokal via MCP) untuk hemat token + **Peta Denah Rumah Codebase** bahasa manusia (read-only) lengkap dengan tanda titik rawan aplikasi AI |
| 17 | `vibe-coding-security-guard` | Security / AppSec & AI Safety | 12 pilar AppSec (termasuk proteksi `/admin` & path sensitif via VPN/Zero-Trust/IP allowlist), OWASP A04:2025, mitigasi XSS/CSRF/Path Traversal/Clickjacking/Webhook HMAC/Mass Assignment, **OpenHack**, & 4 pagar anti-prompt-injection |
| 18 | `vibe-coding-framework-selector` | Architecture / Tech Stack | Panduan pemilihan stack berbasis platform (Astro, Next.js, TanStack, Vite + React SPA + struktur folder, Laravel + Filament, Expo, Flutter, Tauri) |
| 19 | `idempotent-transactions-prg` | Backend / Payment Safety | 3 lapis anti-double-charge: lock tombol frontend, HTTP `303 See Other` PRG, dan `Idempotency-Key` atomik di server |
| 20 | `saas-webapp-ui-patterns` | UI Architecture / SaaS UI | Matriks 8 pola workspace SaaS (*Modal vs Side Drawer*, *Bulk Actions*, *Inline Edit*, *Kanban Board*, *Data Table*, *Tooltip*, & *Empty-State Onboarding Checklist / Product Tours*) |
| 21 | `file-upload-ux` | UI & Async UX / Uploads | Uploader anti-menebak berbasis blueprint: drag-over glow, progres `%` + sisa waktu per file, queue independen, Retry & Cancel di tempat, validasi pra-upload, thumbnail bukti, & QA 5 keadaan HP/desktop |
| 22 | `anti-slop-ui` | UI Quality / Anti-Slop Audit | Kerangka 6 istilah UI presisi (Visual Hierarchy, Spacing 8px, Type Scale 3 ukuran, Semantic Color, Thumb Zone, Micro-Interaction 150-300ms), larangan eksplisit, audit 6 pertanyaan, & 2 prompt siap pakai |
| 23 | `project-kickoff-intake` | Orchestration / Kickoff | Kuesioner kickoff proyek baru dalam 1 pesan dilengkapi **gerbang wajib 4 pilihan landing page** (*Cinematic scroll*, *Klasik*, *Katalog/portofolio*, atau *Tanpa landing page*) terhubung ke `q-yay-router` |
| 24 | `cinematic-scroll-storytelling` | Frontend / Scrollytelling | Landing page cerita sinematik 6 babak (storyboard blueprint dulu, GSAP `ScrollTrigger` pin+scrub + Lenis, parallax berlapis, indikator bab, reduced-motion, kontras, anti-slop, bukti nyata, & QA screenshot per adegan) |
| 25 | `web-research-specialist` | Riset / Verifikasi | Riset web terstruktur berbasis bukti (dekomposisi kueri, hierarki otoritas sumber 4-tier, triangulasi multi-sumber, penandaan tanggal/versi, pelaporan konflik, sintesis bersitasi, & nol URL karangan) |
| 26 | `mira-video-transcript` | Media / Transkrip Video | Transkrip & ekstraksi terstruktur dari TikTok, Instagram Reels/carousel, YouTube, Pinterest, X, Facebook, & halaman web via Mira MCP (`parse_video`, `get_result`, `get_account`; diadaptasi dari `Mira-AI-Tools/mira-skill`, MIT) |
| 27 | `social-media-distribution-postiz` | Growth / Distribusi | Rencana, draf, persetujuan, & penjadwalan konten di 28+ kanal medsos via Postiz CLI/MCP + pipeline opsional SEO-ke-Shorts dengan gerbang publish ketat (`postiz-agent` / `postiz-content-skills`) |
| 28 | `design-system-governance` | UI System / Governance | Aturan & tata kelola design system di luar component library: lebar teks `45-75ch`, 5 state input & 3 checkbox, toast/banner/modal, default form, docs otomatis |
| 29 | `ui-audit-master` | UI QA / Master Audit | Audit UI menyeluruh 6 bagian A-F (`Pass/Fail/N/A` + bukti) termasuk **dashboard TV (`1920x1080`)**, alur kepercayaan, mobile, dan tata kelola |
| 30 | `csr-vs-ssr` | Architecture / Rendering | Panduan pilih CSR, SSR, SSG, atau ISR/Hybrid berdasarkan SEO, kecepatan tampil, interaktivitas, link preview, privasi data, dan biaya server |
| 31 | `ux-laws-practical` | UI/UX / Hukum Praktis | Tujuh hukum UX yang bisa dites: kartu ngintip (Closure), redupkan latar modal, peringatan anti-banner, isi otomatis (Parkinson), stepper tersambung garis, sedikit opsi dulu (Choice Overload), tampilkan 3 lalu "lihat semua" (Hick's Law) |
| 32 | `named-layout-patterns` | UI / Kosakata Layout | Sebut nama polanya, bukan "bikin keren": bento grid buat fitur, marquee buat logo/testimoni, sticky stacking cards buat langkah, lengkap dengan fallback mobile dan reduced-motion |
| 33 | `card-design-variants` | UI / Kosakata Kartu | 15 desain kartu bernama (simple, outline, accent, stacked, floating, split, fold, ticket, dashed, offset, glass, gradient, inset, cut-corner, glow) dipilih sesuai tugas konten, satu varian ekspresif per layar |
| 34 | `web-performance-diagnosis` | Performa / Diagnosis | Ukur waktu habis di mana (DNS, koneksi, TLS, byte pertama, transfer, rendering) beberapa kali di jaringan yang sama, lalu perbaiki fase terbesar dulu |
| 35 | `animated-ui-templates` | Frontend / Mikro-Interaksi | 11 template HTML animasi siap reskin (minuman, upload drag-drop, travel, toggle siang-malam, onboarding ritsleting, rumah pintar, dashboard AI, komplikasi jam, bank, anggaran, OTP) dengan `prefers-reduced-motion` |
| 36 | `local-ai-media-tools` | Media / AI Lokal | Katalog engine media AI lokal gratis (WanGP, Forma, NeonClipping, Reanimate, OpenMotion, Render Anything), pipeline motion video, library 3D/motion & utilitas pendamping lengkap dengan syarat GPU/VRAM jujur |
| 37 | `game-builder-3d` | 3D / Game Browser | Prototipe game browser 3D, voxel, dan 9:16 menggunakan templat OpenGame (`nexu-io/opengame`, Apache-2.0), tools QA MCP, tes Chrome headless, dan trailer MP4 |

---

## Struktur Direktori

```text
q-yay/
├── assets/
│   └── q-yay-logo.png
├── README.md                         # Dokumentasi utama (English)
├── README.id.md                      # Dokumentasi Bahasa Indonesia
├── CHANGELOG.md
├── LICENSE
├── .gitmodules                       # Submodule ke 24 repo upstream (vendor-skills/)
├── install.sh                        # Installer macOS / Linux / Git Bash
├── install.cmd                       # Launcher Windows (bebas error ExecutionPolicy)
├── install.ps1                       # Installer Windows PowerShell (tanpa Admin)
├── install-external.sh
├── scripts/
│   ├── validate.sh                   # Validator repo (macOS / Linux / Git Bash)
│   └── validate.ps1                  # Validator repo (Windows PowerShell)
├── skills/
│   ├── q-yay-router/                 # Master Orchestrator & peta direktori skill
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
│   │   └── templates/                # 11 template HTML mikro-interaksi animasi siap pakai
│   ├── local-ai-media-tools/
│   │   └── SKILL.md
│   └── game-builder-3d/
│       └── SKILL.md
└── vendor-skills/                    # Git Submodule ke 24 repo upstream (scripts, references, data & assets)
```

---

## Prinsip Pemakaian (Anti-Bloat)

1. **Pasang seperlunya**: Hindari mengaktifkan terlalu banyak skill sekaligus yang saling tumpang tindih; gunakan prinsip **maksimal 1 skill per kategori**.
2. **Audit sebelum pasang skill eksternal**: Selalu baca isi `SKILL.md` dan skrip di repositori pihak ketiga sebelum meng-install.
3. **Symlink untuk sinkronisasi cepat**: Dengan `install.sh` / `install.ps1`, `git pull` langsung memperbarui skill yang sudah ada di semua agent—dan `./install.sh --update` / `.\install.ps1 -Update` otomatis ikut menautkan folder skill baru dalam satu perintah.

---

## Kredit Upstream & Atribusi

**Q-Yay** dibangun di atas, mengintegrasikan praktik terbaik, dan berinteroperasi dengan berbagai proyek open-source, MCP server, library, framework, serta standar teknis dari komunitas. Seluruh hak cipta dan lisensi masing-masing proyek tetap berada pada pembuat aslinya.

### 1. External Agent Skills, Plugins & MCP Servers (26 Proyek Upstream)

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
<summary>📋 Lihat detail lengkap repositori, lisensi &amp; peran ekosistem (26 proyek)</summary>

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
| **MengTo/Skills (`cinematic-scroll-storytelling`)** | Meng To | `https://github.com/MengTo/Skills` | MIT | Skill cerita scroll sinematik editorial (`Lenis` + `GSAP ScrollTrigger`, kinetic text, sticky card stack, `REFERENCES.md` & demo) |
| **Visualize** | Aaryan1524 | `https://github.com/Aaryan1524/Visualize` | Open Source | Generator visualisasi & cutaway 3D WebGL offline lengkap dengan narasi suara |
| **claude-shorts-skills** | fahniazz | `https://github.com/fahniazz/claude-shorts-skills` | Open Source | Pipeline render lokal video pendek kartun 3D & Minecraft via Three.js + Remotion |
| **sprite-stacking** | loktar00 | `https://github.com/loktar00/sprite-stacking` | MIT | Resep pseudo-3D pixel art dari tumpukan slice 2D dalam satu file HTML |
| **mira-skill (`mira-video-transcript`)** | Mira-AI-Tools | `https://github.com/Mira-AI-Tools/mira-skill` | MIT | Skill transkrip video, teks layar, caption & ekstraksi terstruktur + konektor MCP jarak jauh (`TikTok`, `Instagram Reels`, `YouTube`, dll.; perlu langganan Mira) |
| **postiz-agent** | gitroomhq | `https://github.com/gitroomhq/postiz-agent` | AGPL-3.0 | CLI + MCP hosted + skill penjadwalan konten ke 28+ platform medsos (cocok dengan Cloud atau self-host `postiz-app`) |
| **postiz-content-skills** | gitroomhq | `https://github.com/gitroomhq/postiz-content-skills` | MIT | Pipeline konten artikel-ke-SEO & Short vertikal 30 detik (`remotion-shorts`, `gpt-image`, `heygen-avatar-video`, `seedance-video`) dengan gerbang persetujuan & penjadwalan Postiz |

</details>

### 2. Library Visual, Framework & Developer Tools

- **Vanta.js** (`https://www.vantajs.com`): Latar belakang hero animasi WebGL/Three.js.
- **Rough Notation** (`https://roughnotation.com`): Anotasi sorotan dan garis bawah SVG bergaya tulisan tangan.
- **Lottie / LottieFiles** (`https://lottiefiles.com`): Ekosistem animasi vektor JSON ringan.
- **Driver.js** (`https://driverjs.com`, MIT) & **Shepherd.js** (`https://shepherdjs.dev`, MIT): Library open-source ringan untuk product tour dan sorotan onboarding.
- **Midone UI** (`https://midone-ui.com`) & **Intro.js** (`https://introjs.com`, AGPL-3.0 / komersial): Pola UI checklist onboarding dashboard dan tool panduan interaktif.
- **GSAP (ScrollTrigger)**, **Lenis** (`https://lenis.darkroom.engineering`, MIT), **Three.js**, & **Remotion**: Mesin animasi scroll, smooth momentum scrolling, grafis 3D web, dan rendering video terprogram.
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

Seluruh berkas `SKILL.md`, skrip instalasi, dan dokumentasi asli di dalam **Q-Yay** dirilis di bawah lisensi **MIT** (lihat berkas `LICENSE`). Seluruh tool, skill, MCP server, dan library eksternal yang dirujuk tetap tunduk pada lisensi masing-masing proyek aslinya.
