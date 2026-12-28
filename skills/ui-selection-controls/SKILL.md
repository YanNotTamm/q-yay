---
name: ui-selection-controls
description: Choose and build the exact UI selection or action-menu component instead of defaulting to a generic gray dropdown box. Use whenever the user asks for a dropdown, select input, searchable list, multi-select tags, autocomplete, segmented toggle, three-dot action menu, right-click context menu, or Cmd+K command palette.
---

# UI Selection Controls & Action Menus

Stop defaulting to a generic gray `<select>` box whenever a user says "make a dropdown". Match the control to the number of options and whether the user is picking a value or triggering an action.

## Rumus Pemilihan Cepat

- **Opsi 2-5 (nilai eksklusif)** → **tampilkan semua langsung** dengan **Segmented Control** (jangan sembunyikan di balik klik).
- **Opsi 5-15 (pilih 1 nilai)** → gunakan **Select**.
- **Opsi > 15 (daftar panjang)** → **biarkan user mengetik** dengan **Combobox** atau **Autocomplete**.
- **Memicu perintah/aksi (bukan memilih nilai form)** → gunakan **Menu (`...`)**, **Context Menu**, atau **Command Palette (`⌘K` / `Ctrl+K`)**.

## Matriks 8 Komponen Pilihan & Aksi

| No | Komponen | Fungsi Utama | Kapan Dipakai | Standar Aksesibilitas & Interaksi |
| :--- | :--- | :--- | :--- | :--- |
| 1 | **Select** | Memilih 1 opsi dari daftar tertutup pendek | 5-15 opsi tetap (misal: kategori, metode bayar, zona waktu) | Native `<select>` (ringan) atau custom `role="listbox"` dengan navigasi `ArrowUp/Down`, `Enter`, `Escape` |
| 2 | **Combobox** | Input ketik untuk menyaring daftar panjang lalu memilih opsi valid | > 15 opsi (misal: daftar kota/provinsi, negara, daftar produk) | `role="combobox"` + `aria-expanded` + pesan *"Tidak ditemukan"* saat hasil filter kosong |
| 3 | **Multi-select** | Memilih banyak item sekaligus yang muncul sebagai *chips/tags* | Filter tag, penerima pesan, kategori ganda | Setiap chip punya tombol `x` tersendiri dan tombol `Backspace` di input kosong menghapus chip terakhir |
| 4 | **Autocomplete** | Saran dinamis muncul saat user mengetik (mendukung pencarian bebas/async) | Pencarian alamat, search bar katalog, pencarian user dari API | Debounce input `200-300ms`, tampilkan loading/empty state ringan, sorot potongan kata yang cocok |
| 5 | **Segmented Control** | 2-5 opsi eksklusif yang semuanya terlihat sejajar | Switch tampilan (*List / Grid*), periode (*Harian / Mingguan / Bulanan*), tema | Indikator pil aktif bergeser mulus; dukung `role="radiogroup"` atau tab keyboard |
| 6 | **Menu (Action Menu)** | Daftar aksi di balik tombol titik tiga (`...`) atau tombol aksi | Aksi sekunder per baris tabel/kartu (*Edit, Duplikat, Hapus*) | `role="menu"` & `role="menuitem"`, pisahkan aksi destruktif (merah) dengan divider di bagian bawah |
| 7 | **Context Menu** | Menu aksi kontekstual lewat klik kanan (atau *long-press* di mobile) | Workspace, file manager, canvas, tabel canggih | Posisikan ulang otomatis (*viewport clamping*) agar menu tidak terpotong tepi kanan/bawah layar |
| 8 | **Command Palette** | Pusat pencarian & eksekusi seluruh aksi/navigasi aplikasi via keyboard | Aplikasi produktivitas, dashboard admin, developer tools | Buka dengan `⌘K` / `Ctrl+K` + tombol trigger terlihat di header, fuzzy search, tampilkan hint shortcut di sisi kanan |

## Alur Kerja Implementasi

1. **Bedakan "Pilih Nilai" vs "Jalankan Aksi"**: Jika elemen berada di dalam form untuk menyimpan data, pilih dari kelompok 1-5; jika untuk menjalankan perintah langsung, pilih dari kelompok 6-8.
2. **Hitung jumlah opsi**: Terapkan rumus cepat (`< 5` tampilkan semua, `5-15` Select, `> 15` Combobox/Autocomplete).
3. **Pastikan ergonomi keyboard & mobile**:
   - Keyboard: `ArrowUp/Down` pindah sorotan, `Enter` pilih, `Escape` tutup, dan klik di luar area menutup panel.
   - Mobile: untuk `Select`, `Combobox`, atau `Action Menu` yang daftarnya panjang di HP, tampilkan sebagai **Bottom Sheet** (selaras dengan skill `mobile-app-feel-ui`).

## Gotchas (Jebakan Umum)

- **Menyembunyikan 2-3 opsi di dalam Dropdown**: Memaksa user melakukan 2 klik untuk sesuatu yang bisa dilihat dalam 1 pandangan. Ganti ke **Segmented Control**.
- **Daftar 100+ item tanpa kolom ketik**: Memaksa user menggulir panjang di `<select>`. Wajib ganti ke **Combobox** dengan filter ketik.
- **Memakai Select untuk aksi (seperti Edit/Hapus)**: Membingungkan screen reader dan UX. Gunakan **Action Menu (`...`)**.
- **Memblokir klik kanan di seluruh halaman untuk Context Menu**: Batasi `oncontextmenu` hanya pada zona target (misal item file/kartu) agar klik kanan bawaan browser tetap berfungsi normal di area teks lainnya.
