---
name: responsive-layout-foundations
description: Enforce rock-solid responsive web layout foundations so pages render cleanly on phones, tablets, and wide monitors without forced zooming or horizontal overflow. Use whenever building any new web page, fixing mobile layout overflow, setting up responsive grids/navigation, or writing media queries, container queries, and fluid typography.
---

# Responsive Layout Foundations (Viewport to Container Queries)

Build responsive pages from one unified codebase where no element is allowed to exceed its viewport or container width, layering modern CSS layout primitives on top of three non-negotiable foundations.

## Kapan Digunakan

- Setiap kali membangun halaman HTML/CSS/React baru agar langsung rapi di HP (`375px-390px`), tablet, dan desktop lebar.
- Saat memperbaiki bug tampilan HP yang terpotong, teks terlalu kecil (zoom paksa), atau halaman bisa digeser kanan-kiri (*horizontal scroll* tak disengaja).
- Sebagai fondasi dasar sebelum menambahkan interaksi khusus dari `mobile-app-feel-ui` atau `premium-web-effects`.

## Lapisan 1: 3 Fondasi Wajib (Anti-Overflow)

1. **Meta Viewport (Jujur soal lebar layar HP)**:
   - Wajib pasang di `<head>`: `<meta name="viewport" content="width=device-width, initial-scale=1">`
   - Tanpa ini, browser HP berpura-pura memiliki layar ~980px lalu mengecilkan seluruh halaman secara paksa. Rasio `initial-scale=1` menjaga skala 1:1 di mode portrait maupun landscape.
2. **Container Fleksibel + `border-box`**:
   - Terapkan `*, *::before, *::after { box-sizing: border-box; }` agar `padding` dan `border` tidak membuat lebar elemen meluber dari `100%`.
   - Jangan pernah mengunci lebar tetap (`width: 1200px`). Gunakan:
     `width: 100%; max-width: 1200px; margin-inline: auto; padding-inline: clamp(1rem, 4vw, 2rem);`
3. **Media & Gambar Responsif**:
   - Terapkan secara global: `img, picture, video, canvas, svg { display: block; max-width: 100%; height: auto; }`
   - Untuk kartu dengan rasio seragam, gunakan `aspect-ratio` + `object-fit: cover` agar gambar tidak pernah gepeng dan mencegah *Cumulative Layout Shift (CLS)*.

## Lapisan 2: Arsitektur Responsif Modern

| Lapisan | Teknik CSS | Kapan Dipakai | Contoh Pola Siap Pakai |
| :--- | :--- | :--- | :--- |
| **Macro Layout (Layar)** | Mobile-First `@media (min-width: ...)` | Mengubah struktur halaman penuh (misal menu hamburger/drawer di HP → navbar menyamping di desktop; 1 kolom → sidebar + konten) | Default CSS untuk HP; perluas bertahap di `640px`, `768px`, `1024px`, `1280px` berdasarkan titik konten mulai longgar |
| **Intrinsic Grid** | `auto-fit` + `minmax(min(...))` | Grid kartu yang otomatis menyesuaikan jumlah kolom tanpa menulis banyak breakpoint | `grid-template-columns: repeat(auto-fit, minmax(min(280px, 100%), 1fr));` |
| **Micro Layout (Komponen)** | Container Queries (`@container`) | Komponen reusable (kartu produk, widget) yang harus beradaptasi terhadap lebar wadah induknya (sidebar vs area utama), bukan lebar layar | Induk: `container-type: inline-size;` lalu `@container (min-width: 420px) { .card { display: flex; } }` |
| **Fluid Typography** | `clamp(min, preferred, max)` | Heading dan jarak yang membesar mulus mengikuti layar tanpa loncatan kaku antar breakpoint | `font-size: clamp(1.75rem, 1.2rem + 2.5vw, 3rem);` (wajib sertakan `rem` di nilai tengah agar tetap bisa di-zoom 200% sesuai WCAG 1.4.4) |
| **Device & Preference** | Capability & User Queries | Menyesuaikan interaksi sentuh vs mouse dan preferensi aksesibilitas | `@media (hover: hover) and (pointer: fine)` untuk efek hover; `@media (prefers-reduced-motion: reduce)` untuk mematikan animasi berat |

## Alur Kerja Verifikasi

1. **Cek fondasi**: Pastikan `<meta name="viewport">`, `box-sizing: border-box`, container `max-width`, dan media `max-width: 100%` sudah aktif.
2. **Uji di 3 lebar kritis**: Periksa tampilan di `375px` (HP kecil), `768px` (tablet), dan `1440px` (desktop lebar).
3. **Pastikan nol overflow horizontal**: Jalankan cek cepat (`document.documentElement.scrollWidth <= window.innerWidth`) di setiap breakpoint.
4. **Cek zoom 200%**: Pastikan teks tetap terbaca rapi dan tidak bertumpuk saat browser di-zoom hingga 200%.

## Gotchas (Jebakan Umum)

- **Memblokir zoom pengguna di Meta Viewport**: Jangan pernah menambahkan `user-scalable=no` atau `maximum-scale=1` karena melanggar aksesibilitas dan menghalangi pengguna memperbesar teks kecil.
- **Child Flex/Grid menembus batas kanan**: Item di dalam Flexbox/CSS Grid secara default punya `min-width: auto`. Tambahkan `min-width: 0` pada child yang berisi teks panjang, URL, atau blok kode agar mau membungkus (*wrap*) dan tidak mendorong halaman ke samping.
- **Menambal overflow dengan `overflow-x: hidden` di `body`**: Itu mematahkan `position: sticky` di dalam halaman. Gunakan `overflow-x: clip` sebagai pengaman terakhir sambil tetap memperbaiki elemen penyebab overflow-nya.
- **Tabel data lebar di HP**: Jangan memaksa tabel 7 kolom mengecil hingga teks bertumpuk; bungkus tabel dalam `<div style="overflow-x: auto">` agar hanya tabelnya yang bisa digeser horizontal, atau ubah menjadi tumpukan kartu di mobile.
