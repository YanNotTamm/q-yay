---
name: saas-webapp-ui-patterns
description: Choose and implement the right SaaS and web application workspace patterns instead of misusing modals for everything. Use whenever the user asks to design or build a web app dashboard, admin panel, CRM, workspace, or mentions modal vs side drawer, bulk actions, inline edit, kanban board, data table, or icon tooltips.
---

# SaaS & Web App UI Patterns (Overlay & Workspace Architecture)

Prevent the most common web app UX mistake (using a blocking Modal when a Side Drawer or Inline Edit is needed) by matching each SaaS interaction to its proper workspace pattern.

## Kapan Digunakan

- User membangun aplikasi web SaaS, admin panel, CRM, manajemen proyek, atau operasional internal.
- User bingung memilih antara **Modal vs Side Drawer**, atau butuh pola **Bulk Actions**, **Inline Edit**, **Kanban Board**, **Data Table**, dan **Tooltip**.
- Untuk struktur **Sidebar** gunakan skill `desktop-navigation-patterns`, dan untuk **Command Palette (`Cmd+K`)** gunakan skill `ui-selection-controls`.

## Matriks 7 Pola Workspace & Overlay SaaS

| No | Pola | Fungsi Inti | Kapan Dipakai | Standar Teknis |
| :--- | :--- | :--- | :--- | :--- |
| 1 | **Modal** | Konfirmasi sebelum aksi penting/destruktif | Aksi berisiko atau *blocking* yang wajib diputuskan dulu (misal *"Delete Draft?"*, konfirmasi hapus permanen) | Fokus *trap* keyboard, tombol `Esc` menutup (kecuali proses kritis), aksi destruktif berwarna merah dengan teks spesifik (bukan sekadar "OK") |
| 2 | **Side Drawer** | Lihat/edit detail tanpa meninggalkan halaman | Inspeksi detail baris tabel, log aktivitas, atau form edit panjang sambil tetap melihat daftar induk di belakang | Panel geser dari kanan (`width: 400-560px`), header & tombol simpan sticky, klik luar/Esc menutup tanpa kehilangan posisi scroll tabel |
| 3 | **Kanban Board** | Menggeser progres kerja antar tahap | Pipeline penjualan, status tiket, atau alur produksi bertahap (*To Do -> In Progress -> Done*) | Scroll horizontal rapi antar kolom, indikator jumlah kartu per kolom, dukungan drag-and-drop + alternatif tombol/menu pindah status untuk aksesibilitas |
| 4 | **Data Table** | Sortir, filter, dan bandingkan banyak baris | Daftar order, transaksi, pengguna, atau inventaris dengan banyak kolom terstruktur | Sticky header, kolom angka rata kanan dengan `tabular-nums`, tombol sortir jelas, serta pagination/cursor (lihat `ui-pagination-patterns`) |
| 5 | **Bulk Actions** | Ubah banyak item sekaligus | Menghapus, mengubah status, atau mengekspor 5-100 baris terpilih dalam satu klik | Munculkan floating/contextual action bar hanya saat `>= 1` checkbox aktif, tampilkan jumlah item terpilih (`3 dipilih`), dan sediakan tombol *Clear selection* |
| 6 | **Tooltip** | Menjelaskan tombol ikon saat hover/focus | Tombol *icon-only* di toolbar atau singkatan/metrik yang butuh penjelasan singkat | Maksimal 1 baris singkat, muncul saat `:hover` dan `:focus-visible`, jangan menaruh link/form penting di dalam tooltip |
| 7 | **Inline Edit** | Perbaiki teks langsung di tempat | Mengubah judul dokumen, nama tugas, tag, atau catatan singkat tanpa buka halaman/modal baru | Klik teks -> berubah menjadi input di posisi sama, `Enter` menyimpan, `Esc` membatalkan, disertai indikator tersimpan halus |

## Rumus Cepat: Modal vs Side Drawer vs Inline Edit

1. **Butuh ubah 1 field kecil (judul/status)?** Gunakan **Inline Edit** (nol gangguan konteks).
2. **Butuh lihat/edit detail banyak field sambil tetap merujuk tabel utama?** Gunakan **Side Drawer**.
3. **Butuh menghentikan user sejenak demi konfirmasi keputusan krusial/destruktif?** Gunakan **Modal**.

## Gotchas (Jebakan Umum)

- **Memakai Modal untuk form detail panjang**: Modal kecil dengan scrollbar di dalamnya terasa sempit dan memutus konteks daftar. Pindahkan ke **Side Drawer** atau halaman penuh.
- **Menaruh tombol aksi massal permanen saat belum ada item terpilih**: Memenuhi toolbar dengan tombol mati (*disabled*). Munculkan **Bulk Actions** secara kontekstual hanya ketika user mencentang item.
- **Mengandalkan Tooltip di perangkat sentuh (HP/tablet)**: Hover tidak ada di layar sentuh. Untuk informasi penting di mobile, tampilkan label teks langsung atau pindahkan ke Bottom Sheet.
