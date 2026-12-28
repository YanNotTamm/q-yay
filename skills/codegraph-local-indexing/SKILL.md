---
name: codegraph-local-indexing
description: Set up and use CodeGraph (100% local, MIT-licensed codebase knowledge graph via MCP) across any coding agent (Claude Code, Codex CLI, Gemini CLI, Cursor, Windsurf, OpenCode, GitHub Copilot, Antigravity) to map functions, callers, imports, and dependencies once so agents stop burning tokens on dozens of blind grep/read calls. Use whenever setting up a large repository, cutting coding-agent token costs, finding callers/impact before refactoring, or wiring CodeGraph MCP across coding agents.
---

# CodeGraph Local Indexing (Cross-Agent Token Saver)

Index a repository once into a 100% local SQLite knowledge graph (functions, call graph, imports, routes, and file dependencies) and query the graph first via MCP across any coding agent instead of burning dozens of blind `grep` and file-read tool calls.

## Kapan Digunakan

- Saat bekerja di codebase menengah hingga besar di mana coding agent sering melakukan 15-40 kali pemanggilan `grep`/`read` hanya untuk melacak alur fungsi atau dependensi.
- Saat user ingin menghemat pemakaian token/biaya langganan di **semua coding agent** (Claude Code, Cursor, Codex CLI, Gemini CLI, Windsurf, OpenCode, Copilot, Antigravity, dll.) dengan data tetap **100% lokal** (tanpa API key atau kirim kode ke server eksternal).
- Sebelum melakukan refactor lintas file agar seluruh pemanggil fungsi (*callers*) dan dampak perubahan langsung terlihat akurat.

## Alur Setup Lintas Semua Coding Agent (3 Langkah)

1. **Install CLI CodeGraph (bundel mandiri, tanpa syarat build native)**:
   - macOS / Linux: `curl -fsSL https://raw.githubusercontent.com/colbymchenry/codegraph/main/install.sh | sh`
   - Windows (PowerShell): `irm https://raw.githubusercontent.com/colbymchenry/codegraph/main/install.ps1 | iex`
   - Atau via npm: `npm i -g @colbymchenry/codegraph` (buka terminal baru setelah install agar `codegraph` terbaca di `PATH`).
2. **Sambungkan ke semua coding agent yang terpasang**:
   - Jalankan `codegraph install` (atau `npx @colbymchenry/codegraph` untuk install + wire sekaligus; atau non-interaktif `codegraph install --yes` / `codegraph install --target=claude,cursor,codex,gemini --yes`).
   - Installer otomatis mendaftarkan MCP server standar (`codegraph serve --mcp`) ke agent yang terdeteksi dan menambahkan blok instruksi ringkas ke `CLAUDE.md` / `AGENTS.md` / `GEMINI.md`.
   - **Restart coding agent** agar koneksi MCP aktif.
3. **Inisialisasi peta di setiap folder proyek (sekali per repo)**:
   - Jalankan `cd <folder-proyek> && codegraph init`.
   - Perintah ini membuat folder lokal `.codegraph/` dan langsung mengaktifkan *auto-sync* (file watcher otomatis memperbarui peta tiap kali ada file diubah/dihapus).

## Aturan Kerja Agent Saat `.codegraph/` Tersedia

1. **Tanya peta CodeGraph terlebih dahulu**: Sebelum membuka banyak file secara acak dengan `grep` atau `cat`, gunakan tool MCP CodeGraph untuk menemukan definisi fungsi, seluruh pemanggil (*callers*), rantai *import*, dan *route handler* yang terkait.
2. **Baca hanya file target yang relevan**: Setelah peta menunjuk lokasi eksak simbol dan barisnya, baru buka file yang benar-benar perlu dibaca atau diedit.
3. **Cek dampak sebelum refactor**: Query seluruh *dependents/callers* dari simbol yang diubah agar tidak ada referensi patah yang terlewat.

## Gotchas (Jebakan Umum)

- **Mengira `codegraph install` sudah mengindeks proyek**: `codegraph install` hanya menyambungkan konfigurasi MCP ke coding agent. Wajib jalankan `codegraph init` di dalam direktori proyek agar folder `.codegraph/` dan grafnya terbentuk.
- **Lupa memasukkan `.codegraph/` ke `.gitignore`**: Indeks SQLite lokal di `.codegraph/` hanya untuk mesin lokal. Tambahkan `.codegraph/` ke `.gitignore` agar tidak mengotori commit Git.
- **Indeks basi setelah upgrade versi CLI**: Setelah menjalankan `codegraph upgrade`, cek `codegraph status`; jika proyek masih memakai format indeks versi lama, jalankan `codegraph index` untuk membangun ulang graf.
- **Menguji klaim hemat token secara realistis**: Angka penghematan token sangat bergantung pada ukuran repo dan jenis tugas (paling terasa pada codebase multi-file menengah/besar, tidak signifikan pada proyek 1-3 file kecil).
- **Cara lepas bersih jika tidak dipakai lagi**: Jalankan `codegraph uninstall` untuk mencabut config MCP & blok instruksi di semua agent, lalu `codegraph uninit` di folder proyek bila ingin menghapus `.codegraph/`.
