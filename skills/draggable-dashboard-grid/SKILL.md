---
name: draggable-dashboard-grid
description: Build customizable modular dashboard grids where users drag widgets from a sidebar palette or rearrange cards while neighboring widgets spring smoothly out of the way and snap cleanly into grid slots. Use whenever the user asks for a draggable dashboard, customizable widget layout, snap-to-grid bento cards, FLIP reflow animations, or modular workspace views in vanilla HTML/CSS/JS or React.
---

# Draggable Snap-to-Grid Dashboard

Enable users to build their own dashboard view by dragging modular widgets into a responsive CSS Grid where neighboring cards smoothly spring aside (FLIP animation) and lock neatly into place.

## Kapan Digunakan

- User meminta dashboard modular yang bisa diatur sendiri oleh pengguna (misal: dashboard guru, admin, analitik, workspace personal, atau bento grid interaktif).
- User ingin interaksi drag-and-drop widget dengan animasi geser halus (*spring out of the way*) dan *snap to grid*.
- Jangan gunakan untuk halaman laporan statis yang tidak pernah perlu diatur ulang oleh pengguna.

## Arsitektur Komponen Inti

| Komponen | Peran | Standar Implementasi Teknis |
| :--- | :--- | :--- |
| **Responsive Grid Canvas** | Wadah utama kartu/widget | CSS Grid (`display: grid; grid-template-columns: repeat(12, minmax(0, 1fr)); gap: 16px;`) dengan span kolom per ukuran widget (`col-span-4`, `col-span-6`, `col-span-12`) |
| **Widget Palette / Dock** | Panel samping berisi katalog widget yang bisa ditarik masuk | Sidebar atau drawer berisi kartu pratinjau ringan; saat ditarik ke canvas, buat instance widget baru dan nonaktifkan/tandai jika widget bersifat unik |
| **Pointer Drag Engine** | Menangani drag seragam di mouse & touch | Gunakan Pointer Events (`pointerdown`, `pointermove`, `pointerup`, `setPointerCapture`) pada drag handle; kloning/angkat kartu melayang (`position: fixed`, `scale(1.03)`, bayangan elevasi) |
| **FLIP Spring Reflow** | Membuat widget lain bergeser mulus (*spring out of the way*) | Sebelum mengubah urutan DOM/slot, simpan `getBoundingClientRect()` semua sibling (**First**), pindahkan placeholder ke target baru (**Last**), hitung selisih `dx/dy` lalu pasang `transform: translate(dx, dy)` tanpa transisi (**Invert**), lalu animasikan ke `translate(0, 0)` dengan kurva spring `cubic-bezier(0.22, 1.2, 0.36, 1)` (**Play**) |
| **Snap Placeholder (Ghost)** | Menunjukkan persis ke mana widget akan jatuh | Slot bayangan berbingkai putus-putus (`border: 2px dashed`) seukuran widget yang diseret agar titik *snap* selalu jelas sebelum dilepas |
| **Layout Persistence & Controls** | Menyimpan susunan user dan mencegah geser tak sengaja | Simpan array urutan & ukuran widget (`[{ id, type, colSpan }]`) ke `localStorage` atau API; sediakan tombol **Customize / Done** (mode kunci) dan **Reset Default** |

## Alur Kerja Implementasi

1. **Definisikan skema data layout**: Simpan daftar widget aktif sebagai array state bersih (`id`, `type`, `colSpan`, `rowSpan`) agar grid selalu dirender dari satu sumber kebenaran (*single source of truth*).
2. **Bangun CSS Grid + Drag Handle eksplisit**: Sediakan ikon pegangan (`::` / `grip`) di header tiap widget agar tombol, link, atau input di dalam isi widget tetap bisa diklik normal tanpa memicu drag.
3. **Implementasikan FLIP reflow saat hover target**: Saat kursor melewati titik tengah widget target lain, jalankan siklus FLIP agar seluruh kartu tetangga bergeser mulus dan tidak melompat kasar (*layout jump*).
4. **Tambahkan *snap* saat lepas (`pointerup`)**: Animasikan kartu melayang menuju koordinat *ghost placeholder*, lalu hapus gaya melayang dan simpan state baru.
5. **Sediakan mode edit & kontrol aman**: Berikan toggle **Edit Layout** (opsional untuk dashboard produksi), tombol **Hapus/Sembunyikan widget**, **Reset Layout**, serta tombol naik/turun via keyboard (`ArrowUp/Down/Left/Right` + `Space`) untuk aksesibilitas.

## Gotchas (Jebakan Umum)

- **Layar HP tidak bisa di-scroll saat menyentuh widget**: Pasang `touch-action: none` HANYA pada elemen **drag handle**, bukan pada seluruh kartu widget.
- **Teks di dalam kartu ikut terblokir saat drag**: Tambahkan `user-select: none` pada `body` selama status `.is-dragging` aktif, lalu hapus saat `pointerup`.
- **FLIP patah jika ada transisi CSS lain pada `transform`**: Pastikan animasi hover pada kartu dimatikan saat `.is-dragging` berlangsung agar tidak bentrok dengan kalkulasi FLIP.
- **Widget yang ditarik dari sidebar gagal *cancel* jika dilepas di luar grid**: Jika titik lepas berada di luar bounding box grid canvas, animasikan kembali ke sidebar atau batalkan penambahan secara bersih tanpa meninggalkan *ghost placeholder* tersangkut.
- **Susunan rusak di layar sempit (mobile)**: Di viewport `< 768px`, ubah grid menjadi 1 kolom vertikal (`grid-template-columns: 1fr`) dan prioritaskan tombol urutan naik/turun daripada drag 2D yang sempit.
