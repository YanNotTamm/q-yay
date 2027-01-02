# Changelog - Q-Yay

Seluruh pembaruan signifikan pada paket **Q-Yay** dicatat di sini.

## v1.15.1 (2027-01-03) - Audit Fine-Tune, 16 Motion Templates Upgrade & Validator Hardening

- **Redesign Visual & Motion 5 Template Auth (`interactive-login-auth-ui/templates/`)**: Merancang ulang total `preset-a` sampai `preset-e` (100% *offline self-contained*, tanpa CDN eksternal, tombol `Fill demo` sekali klik, hook `betterAuthAdapter` & guard `isBusy` tetap utuh):
  - `preset-a-soft-neumorphic-otp.html`: kartu neumorphic ber-specular rim, shield pulse + checkmark SVG `stroke-dashoffset`, digit pop & masking (`•`) saat sukses, circular SVG countdown ring, keypad fisik sinkron, toggle Light/Dark.
  - `preset-b-liquid-wave-split-auth.html`: tirai ombak cair 2 lapis berbasis `requestAnimationFrame` (*continuous two-edge wipe* tanpa pop), ambient light orb, bubble particles, field stagger reveal, show/hide password, strength meter 4 segmen, sheen + spinner + checkmark button, dan ombak bawah responsif di mobile.
  - `preset-c-brass-key-padlock-pin.html`: vault gunmetal glow adaptif, gembok baja & kunci kuningan *cutaway* metalik, 6 pin silinder naik berurutan + shockwave hijau + chime SFX (dan recoil jam + thud saat salah).
  - `preset-d-keylock-dual-mode.html`: tab pill pegas (`Password ↔ 6-Digit OTP`), kunci emas dinamis terpotong saat mengetik, show/hide password, spinner/checkmark submit, toggle Light/Dark.
  - `preset-e-orbital-ring-morph-otp.html`: cincin orbit SVG konsentris, busur energi hijau berputar saat orbit `rAF`, ripple + checkmark tile `stroke-dashoffset`, tombol `Continue` spring-in, `Replay animation`, dan masking digit (`•`).
- **Polish Animasi, Interaksi & Aksesibilitas 11 Template (`animated-ui-templates/templates/`)**: Mempertahankan 100% aset base64 asli sambil menambahkan `:focus-visible`, guard `prefers-reduced-motion` + tombol **`Play Motion Preview`** (muncul hanya saat *Reduce Motion* OS aktif agar referensi animasi tetap bisa diuji), serta perbaikan spesifik di `01` (`badgePop`), `02` (drag-drop/auto-loop guard), `03` (`viewIn`/`swapPulse`), `04` (auto-cycle guard), `05` (fix bentrok `rAF` + unified pointer drag), `06` (`domeBreathe` + drag scrub brightness), `07` (loop percikan & bar transition guard), `08` (`rAF` live loop guard), `09` (kartu USD/GBP/EUR interaktif + konversi saldo odometer `rAF` + `txIn`), `10` (odometer Euro + `.bag.active` + fly interval guard), dan `11` (paste 4 digit + error shake/gembok merah + masking `•`).
- **Fine-Tune Router & Skill**: Mendaftarkan 3 skill yatim (`ux-laws-practical`, `named-layout-patterns`, `card-design-variants`) ke Stage 4 `q-yay-router`, memisahkan label skill eksternal non-submodule dari `vendor-skills/`, memadatkan deskripsi frontmatter 16 skill (**`6868` → `5949 / 7000` karakter**, hemat **919 karakter**), memperjelas *Scope note* silang antara `ux-laws-practical` & `ux-handoff-checklist`, merapikan struktur `local-ai-media-tools`, dan memperluas `game-builder-3d` (*When to Use / Skip*, setup, gotchas).
- **Penguatan Validator, Sinkronisasi Dokumentasi & EOL**: Menambahkan pengecualian `vendor-skills/` di `scripts/validate.ps1` (paritas dengan `validate.sh`), menambahkan cek cakupan wajib skill di `q-yay-router`, `README.md`, dan `README.id.md`, menyinkronkan kedua README penuh ke `v1.15.x` (menghapus klaim `< 1 MB`, memperbaiki typo `Astro, Astro`, jumlah `16 runnable HTML templates`, katalog `35–37`, dan pohon direktori), serta menormalisasi EOL git index `install.cmd` & `install.ps1`.

## v1.15.0 (2027-01-02) - Animated Templates, Local AI Media & Game Builder (38 Skills)

- **Upgrade `local-ai-media-tools`**: 10 repo motion graphics dirinci dari videonya — lemari ~99 gaya, three.js, pixelfx, Blender MCP, prompt pack, starter kit p5.js emosi, React Three Rapier fisika, React Postprocessing glow/blur, librosa beat/BPM, pustaka shot recipes.
- **Upgrade `local-ai-media-tools`**: Keluarga repo motion graphics gratis buat agen coding per gaya — film, 3D, efek pixel, fisika, promo produk otomatis; pilih sesuai gaya, audit dulu, verifikasi frame demi frame.
- **Upgrade `local-ai-media-tools`**: Render Anything — bikin video, iklan, motion graphics, dan game di komputer sendiri, gratis tanpa akun, agen belajar dari skill bawaannya.
- **Upgrade `codegraph-local-indexing`**: Trik diagram repo publik dengan mengganti satu kata di URL GitHub, tanpa agen AI; repo privat jangan ditempel ke penampil pihak ketiga.
- **Upgrade `local-ai-media-tools`**: OpenMotion — video motion dari teks yang hasilnya tetap scene bisa diedit di canvas dan timeline, ekspor MP4; gratis selama pengembangan lewat langganan agen yang sudah ada.
- **Upgrade `local-ai-media-tools`**: Catatan model gratis DeepSeek V4.1 Flash di OpenCode — gratis terbatas, data diklaim tidak dipakai melatih model, konteks versi gratis ~200 ribu token bukan 1 juta; cek dulu masih gratis sebelum membangun alur di atasnya.
- **Skill Baru: `game-builder-3d` (Total 38 Skill)**: OpenGame mengubah agen coding jadi studio game 3D — 25 templat remix (3D, voxel, 9:16), 12 tools MCP QA otomatis, tes Chrome headless, trailer MP4; alur blueprint dulu, satu mekanik jalan, uji visual tiap tahap.
- **Upgrade `local-ai-media-tools`**: Pipeline motion video otomatis — agen CLI + model gratis, skill HyperFrames/GSAP/FFmpeg/Whisper, tiga folder referensi/footage/hasil, workflow.md + design.md biar gaya konsisten, kunci TTS di .env.
- **Upgrade `local-ai-media-tools`**: Firecrawl Local (scraper Rust satu binary, MCP), lima plugin agen (Superpowers, BugHunter, Diagram Design, App Store Compliance, CLI-Anything), dan Reanimate (bongkar animasi web jadi kode, verifikasi frame demi frame).
- **Upgrade `local-ai-media-tools`**: Skill diganti nama dari `wangp-local-ai-media` jadi lebih umum, WanGP jadi salah satu isinya.
- **Upgrade `local-ai-media-tools`**: Empat repo lokal gratis terkait — Forma (Blender headless Rust buat agen), PhoneBox (HP Android bekas jadi Stream Deck tanpa cloud), Yogurt (notulen meeting AI lokal), NeonClipping (alternatif OpusClip lokal) — lengkap syarat RAM/OS-nya.
- **Skill Baru: `local-ai-media-tools` (Total 37 Skill)**: WanGP, aplikasi AI lokal gratis 5-in-1 (video, gambar, musik, aset 3D, dunia 3D interaktif) dengan model Wan 2.2/Flux/LTX, sutradara AI, dan integrasi MCP; syarat jujur GPU lokal mulai ~4 GB VRAM, lisensi bebas pribadi/kerja tapi bukan dijual ulang jadi SaaS.
- **Upgrade `q-yay-router`**: Jumlah skill yang dibuka fleksibel per tahap, bukan dibatasi 2–3 — mulai dari yang dibutuhkan tahap awal, lalu panggil lagi skill lain saat tahap berubah (misalnya skill keamanan saat pengujian); aturannya relevansi, bukan angka tetap.
- **Upgrade `ux-handoff-checklist`**: 20 prinsip UI terasa hidup — 12 prinsip animasi (squash & stretch sampai appeal, timing 150–300 ms) dan 8 hukum UX (Fitts, hit area 44–48 px, Hick, Miller, Doherty <0,4 detik, Postel, Jakob, frequency of use).
- **Upgrade `ux-handoff-checklist`**: 5 detail sebelum rilis yang sering kelewat di layar buatan AI — validasi setelah kolom selesai diisi, keyboard angka + autofill OTP, siapkan tempat gambar biar layar tidak lompat, area tap minimal 44 pt/48 dp, kunci tombol bayar dan backend tolak transaksi dobel.
- **Upgrade `vibe-coding-security-guard`**: Jebakan SSH Endlessh — banner dikirim sebaris tiap ~10 detik tanpa henti biar bot penebak password nyangkut sebelum login; bukan pengganti pengaman, SSH asli tetap key-only dan login password mati.
- **Skill Baru: `animated-ui-templates` (Total 36 Skill)**: 11 templat HTML animasi siap pakai — minuman segar, upload drag-drop, travel hari libur, toggle siang-malam, onboarding ritsleting, rumah pintar, dashboard AI pabrik, komplikasi jam, bank multi mata uang, anggaran travel, verifikasi OTP — masing-masing satu mikro-interaksi utama, wajib di-reskin sebelum dipakai.

## v1.14.0 (2027-01-02) - Card Variants, Performance Diagnosis & Workflow Glossaries (35 Skills)

- **Upgrade `lean-engineering-workflow`**: Kamus 30 istilah vibe coding (membangun, bekerja dengan AI, menjalankan & merilis) dengan definisi bahasa awam.
- **Upgrade `lean-engineering-workflow`**: 7 cara debug lebih cepat pakai AI — baca baris pertama stack trace, reproduksi terkecil, minta 3 dugaan penyebab, log sebelum & sesudah, cek payload API asli, uji fix di edge case, catat bug jadi aturan permanen.
- **Upgrade `lean-engineering-workflow`**: Kamus 30 istilah backend & API dalam 3 kelompok (Dasar API & HTTP, Auth & Database, Production & Scale) dengan definisi bahasa awam.
- **Upgrade `lean-engineering-workflow`**: 21 CLI tools modern per level Easy/Medium/Hard (bat, eza, zoxide, fzf, ripgrep, fd, tldr; lazygit, delta, gh, jq, HTTPie, starship, tmux; lazydocker, k9s, btop, hyperfine, dive, mitmproxy, just) dengan aturan adopsi bertahap.
- **Upgrade `lean-engineering-workflow`**: Kamus error berpola Easy/Medium/Hard dan aturan konteks saat debugging — teks error persis, file/baris, perubahan terakhir, harapan; error sama dua kali berarti berhenti dan rencanakan ulang.
- **Upgrade `q-yay-router`**: 21 skill vendor dipetakan ke tahap router — Easy (pdf, docx, frontend-design, doc-coauthoring, requesting-code-review, web-design-guidelines, pptx), Medium (react-best-practices, webapp-testing, systematic-debugging, test-driven-development, playwright, supabase, composition-patterns), Hard (security-best-practices, security-threat-model, mcp-builder, supabase-postgres-best-practices, web-perf, workers-best-practices, notion-spec-to-implementation); vendor belum terpasang berarti router jatuh ke skill inti.
- **Upgrade `lean-engineering-workflow`**: Perpustakaan prompt copas per level Easy/Medium/Hard (halaman login, rancang tabel database, audit keamanan, cari query lemot) dengan aturan selalu isi konteks proyek sebelum kirim.
- **Upgrade `vibe-coding-security-guard`**: Checklist sebelum deploy, 7 celah dasar aplikasi hasil AI — API key di frontend, login tanpa rate limit, input langsung ke query SQL, CORS terbuka untuk semua domain, password polos tanpa hash, IDOR, package saran AI yang tidak pernah diaudit.
- **Upgrade `saas-webapp-ui-patterns`**: Layar pengaturan dalam 4 langkah — kelompokkan baris per seksi, tampilkan nilai saat ini di barisnya, panah berarti membuka layar, aksi berbahaya (hapus akun, log out) merah/di bawah/tanpa panah.
- **Upgrade `lean-engineering-workflow`**: 8 jenis tes yang disebut namanya saat meminta agen menguji — smoke, negative, boundary, regression, responsive, cross-browser, end-to-end, load — karena "tes dong" terlalu kabur.
- **Upgrade `codegraph-local-indexing`**: Pajak sesi baru (agen membaca ulang codebase dari nol membakar ribuan token), Graphify sebagai pengindeks alternatif gratis/open source, dan catatan klaim hemat paket murah tergantung besar proyek — ukur sendiri sebelum percaya.
- **Upgrade `web-performance-diagnosis`**: Latensi interaksi (INP) dan DOM besar — `startTransition` hanya menjeda fase render React, bukan DOM commit/layout/paint yang sinkron di main thread; solusinya render lebih sedikit elemen (slice/pagination/virtualisasi, contoh 2.500 node INP 420ms menjadi 50 per halaman 28ms).
- **Upgrade `lean-engineering-workflow`**: 4 kebiasaan vibe coding — PRD sebelum ngoding (fitur, batasan, non-goals), design system/DESIGN.md sebelum layar agar UI tidak jadi AI slop, level berpikir tinggi untuk perencanaan dan sedang untuk eksekusi demi hemat token, tes unit & integrasi sebelum push ke GitHub.

- **Upgrade `vibe-coding-security-guard`**: Firewall biasa (layer 3/4, cuma cek IP & port, port 443 wajib terbuka) vs WAF layer 7 yang memeriksa isi request HTTP dan memblokir SQLi/XSS, rate limiting, aturan OWASP; WAF tameng tambahan bukan pengganti perbaikan kode, dan IP server asli wajib dikunci.
- **Upgrade `ui-color-and-spacing`**: Hierarki visual dan tes blur — tombol utama warna paling kontras dan ukuran terbesar, sisanya kalem; saat layar diburamkan tulisan tak terbaca tapi tombol utama tetap terlihat. Resep kartu 8pt (padding 16, judul-deskripsi 8, deskripsi-tombol 24, tinggi tombol 48) dan aturan 8 vs 4 — mulai kelipatan 8, turun ke 4 hanya untuk pasangan mikro ikon+teks.
- **Upgrade `ux-laws-practical`**: Hukum ketujuh, Hick's Law — makin banyak pilihan disodorkan makin lama memutuskan; tampilkan beberapa yang paling dipakai dulu (contoh checkout: 3 dari 12 metode pembayaran), sisanya di "Lihat Semua"; pilihan yang mirip-mirip diringkas, bukan dilipat.
- **Skill Baru: `web-performance-diagnosis`**: Diagnosis website lambat dengan mengukur fase DNS, koneksi, TLS, waktu byte pertama, transfer, dan rendering — beberapa kali di jaringan yang sama, halaman utama vs halaman yang dikeluhkan — lalu perbaiki fase terbesar dulu. Byte pertama lambat berarti cek log server; respons cepat tapi layar lambat berarti cek performa browser.
- **Skill Baru: `card-design-variants` (Total 35 Skill)**: 15 desain kartu bernama — simple, outline, accent, stacked, floating, split, fold, ticket, dashed, offset, glass, gradient, inset, cut-corner, glow — dipilih berdasarkan tugas konten, dengan aturan satu varian ekspresif per layar.

## v1.13.0 (2026-12-31) - UX Laws Practical & Failure Recovery (33 Skills)

- **Skill Baru: `named-layout-patterns` (Total 33 Skill)**: Tiga nama layout biar prompt tidak generik — bento grid (fitur, kotak beda ukuran), marquee (logo/testimoni jalan terus), sticky stacking cards (langkah menumpuk saat scroll) — lengkap aturan pakai, contoh prompt, dan fallback mobile/reduced-motion.
- **Upgrade `ui-audit-master` + `perceived-performance-ux`**: Alur gagal-lalu-pulih (kasus Vite 8.4) — tombol Coba Lagi wajib memulihkan isi *dan* tampilan (CSS jangan tertinggal saat dynamic import dicoba ulang), tes offline→gagal→sambung→coba lagi di staging, dan rumus pesan gagal: apa yang terjadi + langkah berikutnya + keamanan data. Sengaja digabung, bukan skill baru.
- **Skill Baru: `ux-laws-practical` (Total 32 Skill)**: Enam hukum UX praktis — Law of Closure (kartu berikutnya ngintip ~32%), Figure & Ground (redupkan latar modal ke ~2,5:1), Banner Blindness (info penting jangan mirip iklan), Parkinson's Law (isi otomatis, 30→7 ketikan), Uniform Connectedness (sambung langkah dengan garis), Choice Overload (studi selai 24→3% vs 6→30%).

## v1.12.0 (2026-12-30) - CSR vs SSR Rendering Strategy & Context Menu UX Blueprint (31 Skills)

- **Skill Baru: `csr-vs-ssr` (Total 31 Skill: 1 Router + 30 Core Skills)**: Panduan publik tanpa nama proyek pribadi untuk memilih **CSR**, **SSR**, **SSG**, atau **ISR/Hybrid** berdasarkan SEO, kecepatan tampil pertama, interaktivitas, pratinjau tautan media sosial, perangkat lemah, privasi cache, dan biaya server.
- **Upgrade `ui-selection-controls`**: Menambahkan **Context Menu UX Blueprint (5 Rules)** tanpa membuat skill duplikat — *auto-flip* ukur layar, pengelompokan aksi & isolasi `Delete`, *safe triangle* submenu, navigasi keyboard penuh (termasuk pengembalian fokus `Esc`), serta padanan *long press -> Bottom Sheet* di HP.
- **Sinkronisasi**: Memperbarui `q-yay-router/SKILL.md`, `README.md`, dan `README.id.md` ke **31 skill**.

## v1.11.0 (2026-12-30) - Design System Governance & UI Audit Master (30 Skills)

- **Skill Baru: `design-system-governance` (Total 30 Skill: 1 Router + 29 Core Skills)**: Aturan tata kelola design system & komponen tanpa duplikasi `ui-color-and-spacing` (lebar baca `45-75ch`, heading margin atas > bawah, tombol fixed vs baris tabel fleksibel, padding optik ikon, 5 state input, 3 state checkbox, **Toast vs Banner vs Modal**, **Tooltip vs Popover**, modal checkout anti outside-click, `DD/MM/YYYY` birthdate, default dropdown sadar, konsistensi kata kerja aksi, dan template pola halaman).
- **Skill Baru: `ui-audit-master`**: Daftar periksa audit UI menyeluruh 6 bagian (**A–F**) berformat `Pass / Fail / N/A` + bukti layar, mencakup **aturan dashboard TV (`1920x1080`, teks `>= 14/18px`, padding bawah `>= 20px`)**, urutan prioritas perbaikan, dan format laporan audit siap pakai.
- **Sinkronisasi**: Memperbarui `q-yay-router/SKILL.md`, `README.md`, dan `README.id.md` ke **30 skill** (tanpa menyertakan catatan mentah atau handle media sosial).

## v1.10.2 (2026-12-30) - Core UI/UX Fundamentals Polish (Zero-Duplicate Integration)

- **`perceived-performance-ux`**: Menambahkan aturan kurva progres *Peak-End* (hindari bar ngebut di awal lalu macet di 99%; pakai skeleton/loader tak tentu jika durasi tak terukur).
- **`ux-handoff-checklist`**: Menambahkan 5 aturan baru — **Hick's Law** (tampilkan 3 opsi terpopuler + *View all*), **Anti-Dark-Pattern Checkout** (tanpa pre-checked add-on & total jujur di awal), **Swipe-to-Confirm** (khusus aksi permanen + alternatif WCAG), **User Flow vs User Journey** (desain masa tunggu pasca-submit), dan **5-User Usability Testing**.
- **`ui-color-and-spacing`**: Menambahkan rasio **`line-height`** (`1.5x` paragraf sesuai WCAG, `1.1-1.25x` judul besar) dan alasan matematis grid **`8pt` vs `10pt`** pada layar `1.5x`.
- **`anti-slop-ui`**: Menambahkan **Blur Test** pada verifikasi *Visual Hierarchy*.
- **`interactive-login-auth-ui`**: Menambahkan larangan menampilkan ulang kode OTP pada layar sukses.

## v1.10.1 (2026-12-30) - Vite + React Recommended Folder Structure

- **Upgrade `vibe-coding-framework-selector`**: Menambahkan opsi **Vite + React** (lightweight client-side SPA / fast prototype) pada matriks pemilihan stack tanpa menghapus **Astro**, lengkap dengan pohon direktori standar (`index.html`, `public/`, `src/{assets,components,hooks,context,services,utils}`, `App.jsx`, `main.jsx`, `index.css`, `App.css`, `package.json`, `vite.config.js`, `README.md`), tabel tanggung jawab wajib vs opsional, serta *gotchas* perbedaan `public/` vs `src/assets/` dan keamanan `VITE_*` env vars.

## v1.10.0 (2026-12-30) - Web Research, Mira Video Transcript & Postiz Social Distribution

- **Skill Baru: `web-research-specialist` (Total 28 Skill: 1 Router + 27 Core Skills)**: Alur kerja riset web terstruktur 5 fase (*Scope & Query Decomposition* → *Multi-Angle Search Strategy* → *4-Tier Source Authority Hierarchy* → *Cross-Verification / Triangulation & Conflict Resolution* → *Structured, Cited Synthesis*), 5 pagar wajib (nol URL/kutipan/metrik karangan, tanpa bypass paywall/login/CAPTCHA, penandaan tanggal/versi, pemisahan klaim marketing vs spek, higienitas prompt-injection), serta format output *Quick Lookup* dan *Deep Comparison / Decision Brief*.
- **Skill Baru: `mira-video-transcript` & Submodule `vendor-skills/mira-skill` (MIT)**: Diadaptasi dari **`Mira-AI-Tools/mira-skill`** untuk transkrip suara, teks layar, caption, ekstraksi terstruktur, dan tautan unduhan (21 hari) dari TikTok, Instagram Reels/carousel, YouTube, Pinterest, X/Twitter, Facebook, dan halaman web melalui konektor MCP Mira (`parse_video`, `get_result`, `get_account`) beserta 6 pagar wajib dan panduan setup/fallback.
- **Skill Baru: `social-media-distribution-postiz` & Submodule `postiz-agent` (AGPL-3.0) + `postiz-content-skills` (MIT)**: Skill MIT original untuk merencanakan, menyusun draf, menyetujui, dan menjadwalkan konten ke 28+ platform media sosial via Postiz CLI/MCP (mendukung Postiz Cloud & self-host `postiz-app`), dilengkapi **tabel pratinjau wajib (draft-first default)**, pipeline opsional *Article → SEO + 30s Short* dengan 3 gerbang persetujuan biaya/publish, dan 5 pagar wajib.
- **Sinkronisasi Router, Installer & Dokumentasi**: Menambahkan Stage **14–16** di `skills/q-yay-router/SKILL.md` (total **17 tahap dev**), mendaftarkan **3 submodule baru** di `.gitmodules` (total **24 submodule**), memperbarui `install-external.sh` (**26 proyek upstream**), serta menyinkronkan atribusi, lisensi, avatar, katalog, dan pohon direktori di `README.md` dan `README.id.md`.

## v1.9.0 (2026-12-29) - Cinematic Scroll Storytelling Skill & Locked 4-Mode Landing Page Intake

- **Skill Baru: `cinematic-scroll-storytelling` (Total 25 Skill: 1 Router + 24 Core Skills)**: Mengintegrasikan dan menyesuaikan skill upstream **Meng To (`MengTo/Skills`, MIT)** menjadi skill inti Q-Yay dengan:
  - Struktur baku **6 babak adegan** (*Hook -> Masalah -> 3–5 Adegan Solusi -> Bukti Nyata -> Klimaks -> CTA Akhir*).
  - Teknik gerak kamera scroll (**GSAP `ScrollTrigger` pin+scrub + Lenis**, parallax berlapis GPU `transform: translate3d()`, reveal teks editorial, dan indikator bab `aria-current="step"`).
  - **5 pagar wajib**: `prefers-reduced-motion` versi diam tetap 100% terbaca, kontras teks WCAG AA di atas visual pada tiap frame scrub, 6 aturan `anti-slop-ui`, bukti nyata dilarang karangan, dan verifikasi screenshot tiap adegan di HP (`375px–390px`) dan desktop (`1280px–1440px`).
  - Alur kerja 4 fase: tanya 4 input cerita (produk, penonton, CTA, aset) → blueprint storyboard adegan → persetujuan user → bangun per modul.
- **Gerbang Wajib 4 Pilihan Landing Page (`project-kickoff-intake` & `q-yay-router`)**: Mengunci pertanyaan wajib saat membuat app/landing page baru yang jenis landing page-nya belum ditentukan: (1) *Cinematic scroll storytelling*, (2) *Landing page klasik*, (3) *Landing page katalog/portofolio*, atau (4) *Tanpa landing page — langsung app/dashboard*.
- **Vendor Submodule, Installer & Atribusi**: Menambahkan `vendor-skills/mengto-skills` ke `.gitmodules` (total **21 submodule**), perintah instalasi di `install-external.sh`, referensi Stage 7 di `q-yay-router`, rujukan lintas skill di `premium-web-effects`, serta atribusi penuh **Meng To (`MengTo/Skills`, MIT)** dan **Lenis** di `README.md` & `README.id.md` (total **23 proyek upstream**).
- **Identitas & Wizard Installer 2 Bahasa (EN/ID)**: Menambahkan kepanjangan **Q-Yay (*Quality Your Agents Yield*)** di `README.md` & `README.id.md`, menambahkan **wizard interaktif 2 bahasa (English / Bahasa Indonesia)** lengkap dengan opsi `--wizard` / `-Wizard`, `--lang en|id` / `-Lang en|id`, `QYAY_LANG`, `--yes` / `-Yes`, dan **`--update` / `-Update`** (1 perintah otomatis `git pull --ff-only` + tautkan skill baru + jaga mode Zero-Bloat + update submodule) pada `install.sh` dan `install.ps1`, serta wrapper **`install.cmd`** agar pengguna Windows bebas error *ExecutionPolicy*.

## v1.8.0 (2026-12-29) - Full Audit, Context Optimization, Better Auth & WCAG AA Fixes, Zero-Bloat Installers

- **Optimasi Budget Konteks Frontmatter (`~58%` lebih ringkas)**: Memadatkan seluruh 24 field `description` di `skills/*/SKILL.md` (dari `10.637` karakter menjadi `< 4.600` karakter) sambil mempertahankan seluruh kata kunci pemicu utama agar tidak terkena batas *context budget* di AI coding agent.
- **Upgrade Cross-Agent Installers (`install.sh` & `install.ps1`)**:
  - Menambah dukungan ke 13 direktori skill global (termasuk `~/.gemini/config/skills`, `~/.agents/skills`, `~/.copilot/skills`, `~/.codeium/windsurf/skills`, dan `~/.config/opencode/skills`) dengan deteksi otomatis agar tidak mengotori `$HOME` dengan folder agent yang belum terpasang.
  - Menambah mode **`--router-only` / `-RouterOnly`** (Zero-Bloat: hanya memasang `q-yay-router` + pointer `.q-yay-root` agar skill saudara dan `vendor-skills/` tetap terbaca on-demand), **`--project <dir>`**, **`--all-agents`**, **`--copy`**, **`--uninstall`**, **`--list`**, **`--show-external`**, dan `-Help`.
- **Perbaikan Resolusi Path & Peta Routing (`q-yay-router` & `project-kickoff-intake`)**:
  - Mengubah path skill inti di tabel `q-yay-router` menjadi relatif saudara (`../<skill-name>/SKILL.md`) dengan dukungan `.q-yay-root` / realpath untuk mode `--router-only`, serta menambahkan sub-pemicu di Stage 4, 6, dan 9.
  - Melengkapi `Router Optimization Map` di `project-kickoff-intake` (`ux-handoff-checklist`, `draggable-dashboard-grid`, `perceived-performance-ux`, `responsive-layout-foundations`, `procedural-3d-sculta-workflow`).
- **Perbaikan Keamanan & Akurasi Teknis**:
  - `interactive-login-auth-ui/references/better-auth-security.md`: Memperbaiki alur OTP login tanpa password menjadi `sendVerificationOtp({ type: "sign-in" })` -> `signIn.emailOtp`, menambahkan `allowedAttempts: 5`, catatan `disableSignUp`, serta rate limit ketat untuk `/sign-in/email-otp`, `/email-otp/send-verification-otp`, `/email-otp/request-password-reset`, dan `/request-password-reset`.
  - `vibe-coding-security-guard`: Menambah mitigasi **Forged Webhooks (HMAC + `timingSafeEqual`)** dan **Mass Assignment & IDOR (DTO allowlisting)**.
  - `lean-engineering-workflow`: Memperbarui Pilar 5 dari `11` menjadi **`12 AppSec pillars`**.
  - `ui-pagination-patterns`, `redis-cache-aside-architecture`, `idempotent-transactions-prg`, `vibe-coding-framework-selector`, dan `anti-slop-ui`: Menambah composite tie-breaker cursor & half-open timestamp range, DB-first invalidation & negative caching, SPA `router.replace()` PRG equivalent, rekomendasi **Astro** untuk situs konten statis, serta penyelarasan target sentuh `44px`/`48px`.
- **Perbaikan WCAG AA, Mobile `375px` & UX pada Blueprint/Template**:
  - Memperbaiki seluruh 6 kegagalan kontras WCAG AA (`button-styles.md` Retro Pixel, `preset-a`, `preset-b`, `preset-d`), fokus keyboard `:focus-visible` & `prefers-reduced-motion` pada Ghost Fill.
  - Memperbaiki overflow `375px` pada `preset-e`, menambah guard `isBusy` anti double-submit di seluruh 5 template, memperbaiki leak `setInterval` di `preset-a`, menambah dukungan keyboard/paste di `preset-c`, serta menambah tombol `Send Code` + `Backspace` auto-retreat + `role="group"` di `preset-d`.
  - Menyelaraskan `z-index: 50` / clearance `76px` di `tab-bar-animations.md` dengan `mobile-ui-patterns.md`, serta melengkapi helper `moveLiquidBlob`, parameter `immediate` di Sliding Pill, safe-area Liquid Bulge, dan markup HTML/CSS Floating Notch.
- **Guardrail Line-Ending & Validator Otomatis**: Memperketat `.gitattributes` (`*.md`, `*.html` -> LF), menambahkan `skills/q-yay-router/.q-yay-root` ke `.gitignore`, dan menambah skrip validator `scripts/validate.ps1` & `scripts/validate.sh`.

## v1.7.0 (2026-12-29) - Project Kickoff Intake Skill (Router Optimizer)

- **Skill Baru: `project-kickoff-intake` (Total 24 Skill: 1 Router + 23 Core Skills)**: Kuesioner 1 pesan khusus untuk **pengembangan proyek baru** yang menanyakan jenis usaha/produk, fokus perangkat (mobile/desktop), bahasa & nada copy, gaya visual & warna brand, kebutuhan login/keamanan, fitur v1, stack, dan mode mulai (blueprint vs langsung kode). Otomatis dilewati untuk bug fix atau edit kecil, dan memuat *Router Optimization Map* agar `q-yay-router` langsung memilih 1-3 skill paling optimal.
- **Stage 0 di `q-yay-router`**: Menambahkan Stage **0. New Project Kickoff (Intake First)** pada tabel routing utama, serta menyinkronkan `README.md` dan `README.id.md` ke **v1.7.0** (24 skill).

## v1.6.0 (2026-12-29) - Anti-Slop UI 6-Term Precision Skill

- **Skill Baru: `anti-slop-ui` (Total 23 Skill: 1 Router + 22 Core Skills)**: Kerangka 6 istilah UI presisi agar hasil AI tidak generik (*Visual Hierarchy*, *Spacing System 8px*, *Type Scale 3 ukuran / 1 font / max 2 bobot*, *Semantic Color 2 dasar + 1 aksen kecil*, *Thumb Zone `>= 44px`*, dan *Micro-Interaction `150-300ms ease-out`*), daftar larangan eksplisit (tanpa gradien ungu dekoratif / 4 tombol ikon sama besar), uji audit mandiri 6 pertanyaan, serta 2 prompt siap pakai (bikin UI baru & audit UI yang sudah jadi).
- **Sinkronisasi Katalog**: Memperbarui `q-yay-router/SKILL.md`, `README.md`, dan `README.id.md` ke **23 skill**.

## v1.5.0 (2026-12-29) - File Upload UX Skill & Codebase Floorplan Map

- **Skill Baru: `file-upload-ux` (Total 22 Skill: 1 Router + 21 Core Skills)**: Standar upload file anti-menebak dengan aturan blueprint-per-modul sebelum coding, drop zone menyala saat drag-over, progres persen + sisa waktu (ETA) per file, tombol Retry & Cancel di tempat tanpa mereset file lain, queue multi-file independen, validasi tipe/ukuran pra-upload berbahasa manusia, bukti upload (thumbnail gambar, nama, tipe, ukuran), ergonomi tombol HP `>= 48px`, larangan ubah backend tanpa izin, serta verifikasi screenshot 5 keadaan di lebar HP dan desktop.
- **Upgrade `codegraph-local-indexing` (Part B: Human-Language Codebase Floorplan Map)**: Menambahkan workflow *read-only* pemetaan kode aplikasi seperti **denah rumah** (*ruang tamu*, *dapur*, *gudang*, *pintu masuk*) yang wajib menunjuk file asli (atau `"belum terverifikasi"`), mencantumkan nama/path/tugas 1 kalimat/koneksi antar ruangan, menandai titik rawan khas aplikasi AI (API key di kode, endpoint tanpa login, tabel DB terbuka, webhook tanpa verifikasi), serta menutup dengan ringkasan 5 baris dan pertanyaan terbuka sebelum membuat file peta/diagram.
- **Sinkronisasi Katalog**: Memperbarui `q-yay-router/SKILL.md`, `README.md`, dan `README.id.md` ke **22 skill**.

## v1.4.0 (2026-12-29) - Runnable Login HTML Templates & Better Auth Security Integration

- **5 Template HTML Login & OTP Siap Pakai (`interactive-login-auth-ui/templates/`)**: Menambahkan 5 file HTML/CSS/JS mandiri tanpa library eksternal (`preset-a-soft-neumorphic-otp.html`, `preset-b-liquid-wave-split-auth.html`, `preset-c-brass-key-padlock-pin.html`, `preset-d-keylock-dual-mode.html`, dan `preset-e-orbital-ring-morph-otp.html`) lengkap dengan hook `betterAuthAdapter` agar AI coding agent dapat langsung mencontoh dan mengintegrasikannya.
- **Integrasi Keamanan Better Auth (`interactive-login-auth-ui/references/better-auth-security.md`)**: Menambahkan panduan lengkap konfigurasi server/client Better Auth (`emailAndPassword`, `twoFactor`, `emailOTP`, strict `rateLimit`, `trustedOrigins`, cookie `HttpOnly`+`Secure`+`SameSite`, anti-enumeration, dan proteksi rute `/admin`), sekaligus memperbarui `interactive-login-auth-ui/SKILL.md`, `q-yay-router/SKILL.md`, `README.md`, dan `README.id.md`.

## v1.3.0 (2026-12-29) - 6 Core Skill Upgrades & Deep Implementation Blueprints

- **Admin Surface Hardening (`vibe-coding-security-guard`)**: Menambahkan **Pilar #12** untuk proteksi rute `/admin` dan path sensitif (`/backup`, `/panel-lama`, `/debug`) dengan IP allowlist, VPN, atau Zero-Trust Access (Cloudflare Access / Tailscale).
- **6 Animated Bottom Tab Bars (`mobile-app-feel-ui`)**: Menambahkan blueprint lengkap `references/tab-bar-animations.md` (HTML/CSS/SVG/JS tanpa library eksternal) untuk *Sliding Pill* (spring physics), *Liquid Bulge* (SVG gooey layer terpisah), *Floating Notch* (parabolic hop + SVG path dinamis), *Icon Fill*, *Expanding Label*, dan *Bubble Float*.
- **Precision Gap & Invisible Line-Height (`ui-color-and-spacing`)**: Menambahkan **Part D** berisi rasio `inside < outside`, rumus *half-leading* `(line-height - font-size) / 2`, pengecualian ritme seragam pada list/tabel, serta handoff `text-box: trim-both cap alphabetic;` dengan fallback `line-height: 1`.
- **8 High-Craft Button Styles (`premium-web-effects`)**: Menambahkan katalog CSS siap pakai `references/button-styles.md` (*Soft UI*, *Glassmorphism*, *Neo-brutalism*, *Claymorphism*, *Animated Gradient Border*, *Tactile 3D*, *Ghost Fill*, *Retro Pixel*).
- **Form Sign-Up & Input Ergonomics (`ux-handoff-checklist`)**: Menambahkan standar tinggi input minimum `48px` (`font-size: 16px` anti auto-zoom iOS) dan aturan hanya menandai field `(Optional)`.
- **Empty-State Onboarding & Tour Libraries (`saas-webapp-ui-patterns`)**: Menambahkan **Pola #8** (anatomi Setup Checklist dengan *endowed progress* + 4 referensi library: **Driver.js**, **Shepherd.js**, **Midone UI**, dan **Intro.js** beserta catatan lisensi AGPL-3.0 vs MIT), sekaligus memperbarui `q-yay-router`, `README.md`, dan `README.id.md`.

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
