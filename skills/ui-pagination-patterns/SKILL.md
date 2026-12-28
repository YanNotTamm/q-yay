---
name: ui-pagination-patterns
description: Choose and build the right UI pagination style based on dataset size, user context, and flow type. Use whenever the user asks to design or code pagination, page navigation, table paging, carousel indicators, or multi-step flows, or mentions styles such as classic, pills with ellipsis, dots, bordered, track, segmented, progress bar pagination, or connected steps.
---

# UI Pagination Patterns

Match pagination controls to how much page context and jumping flexibility users actually need instead of defaulting to one generic numbered bar everywhere.

## Kapan Digunakan

- Saat membangun tabel data, katalog produk, hasil pencarian, blog, galeri/carousel, atau alur multi-langkah (*wizard/checkout*).
- Saat user meminta referensi atau implementasi gaya pagination yang sesuai dengan jumlah halaman dan perangkat (desktop vs mobile).
- Jangan gunakan pagination manual jika kontennya adalah feed eksplorasi tanpa target posisi tertentu di mana *infinite scroll* atau tombol *"Muat lebih banyak"* lebih alami.

## Matriks Pemilihan 8 Gaya Pagination

| No | Gaya | Pola Visual | Paling Cocok Untuk | Batas Halaman Ideal |
| :--- | :--- | :--- | :--- | :--- |
| 1 | **Classic** | `< 1 [2] 3 4 5 >` | Blog, hasil pencarian, katalog umum dengan halaman sedang | 2-7 halaman |
| 2 | **Pills (Ellipsis)** | `< 1 ... 3 [4] 5 ... 9 >` | Tabel data besar, e-commerce, atau arsip yang butuh lompat cepat ke awal/akhir | 8-100+ halaman |
| 3 | **Dots** | `<< [==] o o o >>` | Carousel gambar, banner promo, slide onboarding (nomor halaman tidak penting) | 2-7 slide |
| 4 | **Bordered** | `<- [1] [2] [3] [4] [5] ->` | Dashboard admin & tabel terstruktur yang memakai gaya border tegas | 2-10 halaman |
| 5 | **Track** | `< 1 2_ 3 4 5 >` (garis bawah aktif) | Desain editorial, dokumentasi, atau katalog minimalis yang bersih | 2-7 halaman |
| 6 | **Segmented** | `< |1|2|3|4|5| >` (menyatu) | Toolbar tabel rapat (*compact*), panel filter, atau aplikasi utilitas | 2-6 halaman |
| 7 | **Progress** | `< [====----] 2 / 5 >` | Kuis, artikel berseri, onboarding, atau tampilan mobile sempit | 2-20 bagian |
| 8 | **Steps** | `1 - [2] - 3 - 4 - 5` | Alur berurutan (*sequential flow*) seperti checkout, registrasi, atau setup wizard | 3-6 langkah |

## Alur Kerja Implementasi

1. **Identifikasi jenis navigasi**:
   - **Lompat bebas ke halaman mana saja** → pilih `Classic`, `Pills`, `Bordered`, `Track`, atau `Segmented`.
   - **Progres / urutan wajib** → pilih `Steps` (untuk wizard) atau `Progress` (untuk reading/mobile).
   - **Visual ringan tanpa angka** → pilih `Dots` (maksimal 7 item).
2. **Terapkan pemotongan elipsis (*truncation*) untuk dataset besar**: Jika total halaman > 7, selalu tampilkan maksimal 5-7 slot angka dengan pola `First ... Prev Current Next ... Last`. Untuk tabel 100+ halaman, tambahkan input *"Lompat ke halaman"* atau pemilih jumlah baris per halaman (*rows per page*).
3. **Pastikan aksesibilitas & semantik HTML**:
   - Bungkus dalam `<nav aria-label="Pagination">`.
   - Tandai halaman aktif dengan `aria-current="page"`.
   - Nonaktifkan tombol `Previous` di halaman 1 dan `Next` di halaman terakhir (`disabled` + `aria-disabled="true"`).
   - Pastikan target klik/sentuh minimal `40x40px` (atau `44x44px` di mobile).
4. **Responsif di layar HP**: Jika di desktop memakai `Classic`, `Bordered`, atau `Pills`, ringkas di layar sempit (`< 480px`) menjadi `Progress` (`< 2 / 5 >`) atau hanya `Prev`, halaman aktif, dan `Next` agar tidak terpotong ke samping.

## Performa Backend Pagination (Anti-Lemot di Ribuan/Jutaan Data)

Aplikasi yang lancar dengan 10 data demo sering menjadi sangat lambat saat data mencapai ribuan/jutaan baris karena **`OFFSET` pagination** (`OFFSET 50000 LIMIT 20`) memaksa database memindai dan membuang puluhan ribu baris sebelumnya:

1. **Data berbasis waktu (invoice, transaksi, log)**: Ganti atau dampingi pagination dengan **filter rentang waktu** (*7 hari terakhir*, *1 bulan*, atau *custom date range*) agar query hanya memuat irisan waktu yang dicari.
2. **Data daftar umum bervolume besar (produk, karyawan, feed)**: Gunakan **Cursor-Based / Keyset Pagination** (`WHERE id > last_seen_id ORDER BY id ASC LIMIT 20`) yang kecepatannya konstan di halaman ke-1 maupun halaman ke-10.000.
3. **Query SQL ramah indeks (*sargable*)**: Untuk filter tanggal, gunakan **`WHERE created_at >= start AND created_at < end`** (atau `BETWEEN`), **JANGAN** membungkus kolom dengan fungsi seperti `WHERE MONTH(created_at) = 12` yang membuat indeks database tidak terpakai.
4. **Export data massal (tahunan/ribuan baris)**: Jangan jalankan export sinkron di request HTTP biasa yang berisiko bikin server timeout/down; pakai *streaming* atau *background job*.

## Gotchas (Jebakan Umum)

- **Merender puluhan tombol angka sekaligus**: Tabel 100 halaman dengan 100 pills akan merusak layout ("seperti tabel kedua"). Wajib pakai elipsis (`...`) dan batas slot maksimum.
- **Memakai `Steps` untuk daftar/tabel biasa**: Garis penghubung pada `Steps` memberi sinyal bahwa langkah 1 harus selesai sebelum langkah 2. Simpan `Steps` khusus untuk alur berurutan.
- **Memakai `Dots` untuk lebih dari 7 item**: Titik yang terlalu banyak sulit dibedakan dan mustahil diklik akurat di HP. Ganti ke `Progress` (`3 / 15`).
- **Lupa reset scroll saat berpindah halaman**: Setelah user klik halaman berikutnya pada daftar panjang, gulir otomatis ke puncak daftar/tabel agar user tidak terjebak di bagian footer.
