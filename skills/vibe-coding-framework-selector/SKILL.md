---
name: vibe-coding-framework-selector
description: Recommend and scaffold the right production framework for vibe coding based on target platform (Web SaaS, SPA, Mobile iOS/Android, Admin/Business CRUD, or Desktop) instead of blindly defaulting to one stack. Use whenever starting a new app from scratch or choosing between Next.js, TanStack, Expo, Flutter, Laravel (+ Filament), and Tauri.
---

# Vibe Coding Framework Selector (Right Stack First)

Choose the framework with the strongest AI coding-agent ergonomics, ecosystem conventions, and fastest path to a working first version based on what platform the user is actually building.

## Matriks Pemilihan Framework Utama

| Target Aplikasi | Rekomendasi Utama | Keunggulan untuk Vibe Coding | Catatan Praktis |
| :--- | :--- | :--- | :--- |
| **Web Full-Stack, SaaS, SEO Landing + API** | **Next.js** (React + Tailwind) | Data latihan AI paling melimpah, App Router + SSR + API Routes menyatu, ekosistem deploy (Vercel/Node) sangat matang | Jangan over-engineering Server Actions jika REST/Route Handler sederhana sudah cukup |
| **Web App Interaktif / Dashboard SPA Type-Safe** | **TanStack** (*TanStack Start / Router / Query*) | Routing & data-fetching *end-to-end type-safe* yang eksplisit dan ringan tanpa "sihir" tersembunyi | Cocok untuk aplikasi interaktif kaya state yang butuh kontrol penuh di klien maupun full-stack |
| **Aplikasi Bisnis, CRUD, Admin Panel, Monolit Cepat** | **Laravel** (+ **Filament**) | *Batteries-included* (Auth, ORM Eloquent, Migration, Queue, Mail bawaan) + **Filament** melahirkan panel admin profesional dalam hitungan menit | Ideal untuk sistem operasional perusahaan, POS/backoffice, dan MVP bisnis yang butuh stabilitas cepat |
| **Aplikasi Mobile (iOS & Android) berbasis JS/TS** | **Expo** (React Native) | Berbagi bahasa TypeScript dengan web, *hot reload* cepat, dan ekosistem modul native terkelola | Jika **Expo Go** gagal *scan* atau butuh library native kustom, segera pindah ke *Development Build* (`npx expo prebuild` / EAS) |
| **Aplikasi Mobile / Multi-Platform UI Kustom Tinggi** | **Flutter** (Dart) | Rendering UI konsisten 60/120fps lintas iOS, Android, dan web dengan widget lengkap bawaan | Cocok bila fokus utama adalah pengalaman mobile native-feel dengan animasi kustom berat |
| **Aplikasi Desktop Ringan (Windows / macOS / Linux)** | **Tauri** (Rust backend + Web UI) | Ukuran *installer* jauh lebih kecil dan RAM jauh lebih hemat dibanding Electron, tetap bisa memakai frontend React/HTML/Tailwind | Pilih jika butuh akses file lokal/OS dengan performa native namun tetap membangun UI memakai web stack |

## Alur Pemilihan Cepat (Sebelum Init Proyek)

1. **Tentukan platform prioritas pertama**: Web publik/SEO -> **Next.js**; Dashboard SPA *type-safe* -> **TanStack**; Backoffice/CRUD/Bisnis cepat -> **Laravel + Filament**; Mobile JS/TS -> **Expo**; Mobile UI kustom -> **Flutter**; Desktop ringan -> **Tauri**.
2. **Utamakan ekosistem stabil, bukan eksperimen beta**: Jangan memilih *port* atau framework yang belum stabil (`< 1.0`) untuk proyek produksi pertama hanya karena tren.
3. **Kunci stack sebelum menulis kode**: Setelah stack disepakati, padukan dengan `lean-engineering-workflow` (Pilar 1-2) dan `vibe-coding-security-guard` sejak inisialisasi repo.

## Gotchas (Jebakan Umum)

- **Memilih framework baru yang minim dokumentasi untuk vibe coding**: AI agent menghasilkan kode jauh lebih akurat pada framework berkonvensi jelas (Next.js, Laravel, Expo, Flutter, TanStack) dibanding framework eksperimental yang jarang muncul di data latihan.
- **Terjebak di Expo Go saat memakai modul native**: Expo Go punya batas modul bawaan dan kadang terkendala jaringan saat scan QR. Siapkan fallback *Development Build* sejak awal jika memakai kamera/Bluetooth/SDK native.
- **Membangun panel admin CRUD dari nol di React padahal butuh cepat**: Jika fokusnya aplikasi bisnis/operasional internal, **Laravel + Filament** bisa memangkas berminggu-minggu pekerjaan boilerplate form & tabel.
