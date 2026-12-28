---
name: desktop-navigation-patterns
description: Choose and structure the right desktop web navigation architecture based on user intent (working vs browsing), menu depth, and screen focus. Use whenever the user asks to design desktop navigation, choose between sidebar and top nav, build a mega menu, breadcrumb trail, master-detail split view, collapsible sidebar, or architect navigation for a SaaS app, dashboard, LMS, e-commerce site, or company profile.
---

# Desktop Navigation Patterns

Pick desktop navigation by asking one question first: "What did the user come here to do?" Match the pattern to task mode (working vs browsing) instead of copying a popular app blindly.

## Kapan Digunakan

- Saat merancang struktur navigasi utama untuk aplikasi web desktop (SaaS, dashboard admin, LMS, portal internal, e-commerce, dokumentasi, atau company profile).
- Saat user bingung memilih antara **Sidebar** vs **Top Nav** atau perlu menggabungkan pola sekunder seperti **Breadcrumb** dan **Command Palette**.
- Untuk pengalaman mobile (`< 768px`), padukan dengan `mobile-app-feel-ui` (Bottom Nav / Drawer) dan `responsive-layout-foundations`.

## Matriks 7 Pola Navigasi Desktop

| No | Pola Navigasi | Kapan Dipakai | Alasan UX & Contoh Produk |
| :--- | :--- | :--- | :--- |
| 1 | **Sidebar** | Aplikasi kerja dengan banyak section/modul dan layar lebar punya cukup ruang | Menjaga daftar menu tetap terlihat permanen tanpa klik ekstra (*Notion, Linear, Dashboard Admin, LMS*) |
| 2 | **Top Nav** | Menu sedikit (4-6 item utama) dan konten perlu tampil selebar layar | Pengunjung lebih banyak melihat-lihat daripada bekerja di tool kompleks (*Tokopedia, Apple, Medium, Company Profile*) |
| 3 | **Mega Menu** | Katalog dengan puluhan hingga ratusan kategori yang perlu dipindai sekali buka | Memperlihatkan subkategori terkelompok dalam satu panel hover/klik tanpa klik bertingkat (*E-commerce besar, Portal Berita*) |
| 4 | **Breadcrumb** | Struktur halaman bertingkat dalam (> 2 level) agar user tahu posisi dan cepat lompat balik | Mencegah disorientasi pada halaman detail, folder, atau modul kursus (*Dokumentasi, File Manager, Halaman Produk*) |
| 5 | **Command Palette** | Aplikasi dengan *power user* yang lebih cepat mengetik daripada mengklik menu | Shortcut `Cmd+K` / `Ctrl+K` melompat langsung ke halaman atau aksi (lihat detail implementasi di `ui-selection-controls`) |
| 6 | **Master-Detail** | Alur membaca/memeriksa banyak item berurutan tanpa kehilangan konteks daftar | Panel kiri menampilkan daftar, panel kanan menampilkan isi item aktif (*Email, Chat, Inbox Tiket, Riwayat Order*) |
| 7 | **Collapsible Sidebar** | Aplikasi kerja yang butuh mode fokus saat membaca, menulis, atau mengedit canvas lebar | Sidebar bisa diciutkan menjadi kolom ikon ringkas (dengan tooltip saat hover) untuk memberi ruang konten maksimal |

## 8 Gaya Menu Sidebar (Saat Memilih Pola Sidebar)

| No | Gaya Sidebar | Perilaku Visual | Paling Cocok Untuk |
| :--- | :--- | :--- | :--- |
| 1 | **Overlay** | Drawer meluncur di atas konten dengan backdrop gelap | Aplikasi mobile sederhana atau menu sementara di layar sempit |
| 2 | **Push** | Sidebar mendorong konten utama bergeser ke samping | Saat konten halaman tetap perlu terlihat sambil membuka menu |
| 3 | **Reveal** | Konten utama mundur/mengecil sedikit untuk menyingkap menu di belakangnya | Aplikasi modern yang mengejar kesan *craft* / premium |
| 4 | **Icon Rail** | Kolom sempit berisi ikon permanen di sisi kiri | Aplikasi kerja yang butuh navigasi selalu terjangkau tanpa memakan lebar |
| 5 | **Expanding Rail** | Mulai sebagai *icon rail*, label teks muncul saat hover atau toggle expand | Dashboard yang butuh keseimbangan antara ruang kerja luas dan kejelasan label |
| 6 | **Accordion** | Sub-menu mengembang ke bawah di dalam grup yang sama | Struktur kategori sedang yang tetap nyaman diakses dalam 1 kolom |
| 7 | **Two-Level** | Kolom kiri untuk modul/section utama, kolom kedua di sebelahnya untuk daftar halaman | SaaS besar, LMS, atau dashboard admin dengan banyak halaman terkelompok |
| 8 | **Floating** | Panel sidebar mengambang dengan margin luar, radius sudut, dan bayangan halus | Workspace modern yang ingin nuansa ringan dan tidak kaku |

## Alur Pemilihan Cepat

1. **Identifikasi mode utama user**:
   - **Browsing / eksplorasi / baca** (company profile, toko online, media) -> mulai dari **Top Nav** (+ **Mega Menu** jika kategori sangat banyak).
   - **Bekerja / mengelola data / belajar terstruktur** (SaaS, dashboard, LMS) -> mulai dari **Sidebar** (+ **Collapsible Sidebar** jika butuh mode fokus).
2. **Tambahkan pola pendukung seperlunya**:
   - Tambahkan **Breadcrumb** jika kedalaman halaman >= 3 level.
   - Tambahkan **Master-Detail** untuk layar daftar-dan-baca berfrekuensi tinggi (inbox, tiket, log).
   - Tambahkan **Command Palette (`Cmd+K`)** untuk aplikasi yang dipakai rutin setiap hari.
3. **Validasi konsistensi & aksesibilitas**:
   - Tandai menu aktif secara jelas dengan `aria-current="page"`.
   - Pada **Collapsible Sidebar**, pastikan tombol toggle dan setiap ikon memiliki `aria-label` dan tooltip saat diciutkan.
   - Pastikan **Top Nav** tetap muat dalam 1 baris di lebar `1024px-1280px` tanpa membungkus ke 2 baris.

## Gotchas (Jebakan Umum)

- **Memaksa Sidebar di situs profil perusahaan atau landing page**: Memakan lebar layar percuma padahal menu hanya 4-5 item. Gunakan **Top Nav**.
- **Menaruh 10+ link di Top Nav**: Navbar menjadi sesak dan membungkus ke bawah. Pindahkan ke **Sidebar** atau kelompokkan ke **Mega Menu**.
- **Mega Menu langsung terbuka tak sengaja saat kursor melintas**: Tambahkan *hover intent delay* (~150ms) atau gunakan pemicu klik agar panel tidak berkedip mengganggu.
- **Master-Detail dipaksa berdampingan di layar sempit**: Di bawah `768px`, ubah Master-Detail menjadi dua tampilan bertumpuk (klik item di daftar masuk ke layar detail dengan tombol kembali).
