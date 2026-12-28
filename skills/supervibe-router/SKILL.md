---
name: supervibe-router
description: Master orchestrator and directory map for the SuperVibe Skill pack. Use at the start of any software development, UI/UX design, backend, 3D, security audit, or debugging task, or whenever the user mentions SuperVibe, asks which skill/tool to use, or builds a full-stack app from scratch.
---

# SuperVibe Skill Router (Master Orchestrator)

Peta utama untuk memilih dan membaca hanya 1-3 skill paling relevan dari `skills/` (Core SuperVibe) atau `vendor-skills/` (repositori upstream lengkap dengan `scripts/`, `references/`, `data/`, dan `assets/`) sesuai tahap pengembangan.

## Aturan Routing Wajib

1. **Jangan memuat semua skill sekaligus**: Pilih maksimal 1-3 skill yang paling cocok dengan tugas aktif agar konteks tetap ringan.
2. **Prioritaskan `skills/` (Core) untuk panduan cepat**, dan buka `vendor-skills/` ketika membutuhkan skrip, template, dataset, hooks, atau panduan mendalam dari repo upstream.
3. **Verifikasi path sebelum membaca**: Selalu baca `SKILL.md` target (dan `references/` atau `scripts/` di dalamnya jika diperlukan) sebelum menulis kode.
4. **Resolusi path lintas mode instalasi**: Saat dipakai dari proyek lain (via `npx skills`, `./install.sh`, atau `.\install.ps1`), akses core skill sebagai folder saudara relatif terhadap lokasi `supervibe-router/SKILL.md` (`../<nama-skill>/SKILL.md`), dan akses `vendor-skills/` relatif dari root repo (`../../vendor-skills/...`) hanya jika direktori tersebut tersedia secara lokal. Jika `vendor-skills/` belum diunduh (`--with-vendor` / `-WithVendor` belum dijalankan), langsung gunakan core skill padanannya (`../<nama-skill>/SKILL.md`) tanpa gagal.

## Peta Direktori Berdasarkan Tahap Pengembangan

| Tahap / Kebutuhan | Core Skill (`skills/`) | Vendor Skill & Aset (`vendor-skills/`) |
| :--- | :--- | :--- |
| **1. Init Proyek & Pilih Stack** | `skills/vibe-coding-framework-selector/SKILL.md` | `vendor-skills/superpowers/skills/brainstorming/SKILL.md` |
| **2. Disiplin Kerja, Planning, TDD & Anti-Slop** | `skills/lean-engineering-workflow/SKILL.md` | `vendor-skills/ponytail/skills/`, `vendor-skills/mattpocock/skills/`, `vendor-skills/superpowers/skills/`, `vendor-skills/anti-slop/skills/`, `vendor-skills/cursor-plugins/pstack/` |
| **3. Codebase Besar & Hemat Token** | `skills/codegraph-local-indexing/SKILL.md` | `vendor-skills/codegraph/`, `vendor-skills/caveman/plugins/caveman/skills/`, `vendor-skills/claude-mem/.claude/skills/` |
| **4. Desain UI, Warna, Spacing & Polish** | `skills/ui-color-and-spacing/SKILL.md`, `skills/ux-handoff-checklist/SKILL.md`, `skills/responsive-layout-foundations/SKILL.md` | `vendor-skills/ui-ux-pro-max/.claude/skills/` (termasuk `data/`, `scripts/`, `templates/`), `vendor-skills/antialgorithm/SKILL.md` |
| **5. Mobile Web / PWA & Interaksi** | `skills/mobile-app-feel-ui/SKILL.md`, `skills/perceived-performance-ux/SKILL.md` | `vendor-skills/anti-slop/skills/antislop-layoutmobile/SKILL.md` |
| **6. Desktop, SaaS Workspace & Komponen UI** | `skills/saas-webapp-ui-patterns/SKILL.md`, `skills/desktop-navigation-patterns/SKILL.md`, `skills/ui-selection-controls/SKILL.md`, `skills/ui-pagination-patterns/SKILL.md`, `skills/draggable-dashboard-grid/SKILL.md` | `vendor-skills/ui-ux-pro-max/.claude/skills/design-system/SKILL.md` |
| **7. Efek Web, Scroll & Visual Escape Hatch** | `skills/premium-web-effects/SKILL.md`, `skills/visual-layout-escape-hatch/SKILL.md` | `vendor-skills/scrolltide-ai-studio/skills/scrolltide-ai-studio/SKILL.md` (`library/`, `patterns/`, `scripts/`) |
| **8. Login UI & Sistem Autentikasi** | `skills/interactive-login-auth-ui/SKILL.md` | `vendor-skills/better-auth/better-auth/` (`best-practices`, `create-auth`, `emailAndPassword`, `twoFactor`, `organization`) |
| **9. Backend: Cache, Transaksi & Pembayaran** | `skills/redis-cache-aside-architecture/SKILL.md`, `skills/idempotent-transactions-prg/SKILL.md`, `skills/ui-pagination-patterns/SKILL.md` | - |
| **10. Keamanan Aplikasi & Audit Pra-Deploy** | `skills/vibe-coding-security-guard/SKILL.md` | `vendor-skills/vibesec/SKILL.md`, `vendor-skills/better-auth/security/SKILL.md` |
| **11. Testing Browser & Verifikasi UI** | `skills/lean-engineering-workflow/SKILL.md` | `vendor-skills/playwright-skill/skills/playwright-skill/SKILL.md`, `vendor-skills/agent-browser/skills/agent-browser/SKILL.md` |
| **12. Model 3D, Visualisasi & Video Pendek** | `skills/procedural-3d-sculta-workflow/SKILL.md` | `vendor-skills/sculta/skills/sculta/SKILL.md`, `vendor-skills/visualize/SKILL.md`, `vendor-skills/claude-shorts-skills/skills/`, `vendor-skills/sprite-stacking/SKILL.md` |
| **13. Copywriting & Dokumentasi Alami** | `skills/ux-handoff-checklist/SKILL.md` | `vendor-skills/humanizer/skills/humanizer/SKILL.md`, `vendor-skills/anti-slop/skills/antislop-copywriting/SKILL.md` |

## Alur Eksekusi Singkat

1. Identifikasi fase tugas user dari tabel di atas.
2. Buka 1-3 `SKILL.md` tujuan (beserta `references/` atau `scripts/` yang relevan di direktori tersebut).
3. Jalankan tugas mengikuti aturan skill yang dipilih, dan wajib aktifkan `skills/vibe-coding-security-guard/SKILL.md` sebelum merilis fitur yang menyentuh auth, database, API key, atau pembayaran.

## Gotchas

- **Jangan membuka lebih dari 3 skill berat sekaligus**: Memuat seluruh `vendor-skills/` dalam satu sesi akan menghabiskan jendela konteks dengan cepat.
- **Jangan mencampur skill yang fungsinya sama**: Misalnya cukup pilih salah satu antara `skills/vibe-coding-security-guard` atau `vendor-skills/vibesec` sesuai kedalaman yang dibutuhkan.
