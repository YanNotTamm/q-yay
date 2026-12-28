---
name: interactive-login-auth-ui
description: Design and build memorable, tactile login, PIN, and OTP verification screens using four proven interactive presets (Soft Neumorphic OTP, Liquid-Wave Split Auth, Brass Key 3D Cutaway Padlock PIN, and KeyLock Dual-Mode Password+OTP). Use whenever the user asks for a login page, auth screen, OTP verification UI, PIN admin access, or interactive authentication animations.
---

# Interactive Login & Auth UI Presets

Build high-craft authentication screens that feel tactile and unmistakable by choosing one of four battle-tested interactive presets instead of a plain generic login box.

## Kapan Digunakan

- User meminta desain atau kode halaman **Login**, **Register / Forgot Password**, **Verifikasi OTP 6-digit**, atau **PIN Akses Owner/Admin**.
- User ingin layar autentikasi punya karakter visual kuat, animasi umpan balik error/sukses yang memuaskan, serta tetap aman dan rapi di HP maupun desktop.
- Jika user tidak menyebutkan gaya spesifik, tawarkan secara singkat 4 preset di bawah ini (atau pilih langsung yang paling cocok dengan konteks produk).

## 5 Preset Desain Login & Auth

| Preset | Nama Gaya | Cocok Untuk | Ciri Visual & Micro-Interaction Utama |
| :--- | :--- | :--- | :--- |
| **A** | **Soft Neumorphic OTP** | Verifikasi 2FA / SMS / WhatsApp OTP pada aplikasi mobile & fintech | Kartu *soft UI* timbul/cekung (Light & Dark toggle), ikon perisai (*shield*) di puncak, 6 kotak digit membulat (fokus lavender/ungu, error merah + *shake*, sukses mengalir + hijau), timer `Resend code in 0:xx`, dan keypad numerik T9 timbul lengkap dengan ikon biometrik & *backspace* |
| **B** | **Liquid-Wave Split Auth** | Portal perusahaan, SaaS, & aplikasi konsumen dengan alur Login + Register + Lupa Sandi | Panel gelombang cair (*liquid wave* kurva *quadratic Bézier* penuh) yang menyapu kartu saat berpindah **Login ↔ Register**, ilustrasi brand ber-efek *parallax*, validasi error bergetar, serta animasi status terhubung saat berhasil masuk |
| **C** | **Brass Key & 3D Cutaway Padlock PIN** | Akses Owner Admin, brankas keuangan, atau panel kontrol internal berkeamanan tinggi | Nuansa *neumorphic* taktil dengan visual kunci kuningan & gembok *cutaway* 3D; tiap digit PIN 6-angka memahat kedalaman gerigi bilah kunci, lalu menyatu menguji 6 pin silinder berurutan (*jam* + mundur jika salah; tangkai gembok terbuka jadi lencana emerald + konfeti + SFX mekanis halus jika benar) |
| **D** | **KeyLock Dual-Mode (Password + OTP)** | Aplikasi yang menyediakan opsi masuk via Password maupun OTP 6-digit dalam satu layar | Tab switch **Password** & **OTP 6-Digit** dengan mekanisme kunci emas + gembok menyatu (tiap karakter password memotong gerigi kunci; efek *shatter*/buka saat benar & *jam* saat salah; animasi angka terbang untuk autofill OTP), plus Light/Dark mode dan SFX mekanis opsional |
| **E** | **Orbital Ring Morph OTP** | Verifikasi OTP / Passcode 4-6 digit yang sangat halus & *zero-dependency* di web | Pure HTML/CSS/JS tanpa library (`inputmode="numeric"`, `autocomplete="one-time-code"`): setelah kode benar diketik/di-paste, baris kotak melayang membentuk lingkaran (*orbit* via `cos`/`sin` + `transform`), berputar mengelilingi pusat, menyala hijau (`#30d158`), lalu melipat menjadi satu *glowing tile* centang sukses + tombol `Continue` |

## Alur Kerja Implementasi

1. **Pilih preset sesuai konteks**:
   - Hanya verifikasi kode OTP → **Preset A (Soft Neumorphic OTP)**.
   - Portal/brand butuh Login + Daftar + Lupa Sandi + identitas brand kuat → **Preset B (Liquid-Wave Split Auth)**.
   - Akses khusus Admin/Owner berbasis PIN 6-digit → **Preset C (Brass Key & Padlock PIN)**.
   - Butuh fleksibilitas Password + OTP sekaligus → **Preset D (KeyLock Dual-Mode)**.
2. **Terapkan state umpan balik lengkap**:
   - **Focus**: sorotan warna aksen yang jelas pada field/kotak aktif.
   - **Error**: animasi *shake* singkat (300-400ms), border & pesan merah jelas, lalu reset input atau fokus ulang ke kotak pertama.
   - **Success**: transisi keluar/buka yang mulus dengan indikator hijau/segel sukses sebelum redirect.
3. **Pastikan kenyamanan input nyata**:
   - Pada input OTP/PIN: dukung *auto-advance* antar kotak, *backspace* mundur ke kotak sebelumnya, dan **paste 6 digit sekaligus** (`onpaste` memecah string ke semua kotak).
   - Pada efek suara mekanis (Preset C & D): gunakan Web Audio API ringan yang baru aktif setelah interaksi user (patuh kebijakan autoplay browser) dan sediakan tombol *mute*.
4. **Gabungkan dengan standar keamanan UX (`ux-handoff-checklist`)**:
   - Validasi format (field kosong, panjang minimal) boleh menunjuk field spesifik.
   - Kegagalan autentikasi server (kombinasi salah) wajib memakai pesan gabungan generik (*"Email atau password tidak cocok"* / *"Kode tidak valid"*) agar tidak membuka celah *account enumeration*.

## Gotchas (Jebakan Umum)

- **Sisi atas kartu terpotong di layar HP (kasus nyata Liquid-Wave)**: Jangan menaruh `align-items: center` mentah pada wrapper `height: 100vh` karena saat tinggi kartu melebihi layar HP, bagian atas kartu terdorong keluar viewport. Gunakan `min-height: 100dvh; overflow-y: auto; padding: 24px 16px;` dan tengahkan kartu dengan `margin: auto` agar selalu bisa di-scroll utuh dari atas ke bawah.
- **Sudut patah pada tepi kiri gelombang mobile**: Pastikan rumus kurva *quadratic Bézier* pada animasi *liquid wave* menghitung titik ujung kiri (`x = 0`) hingga ujung kanan secara seragam, bukan menempelkan garis lurus di tepi.
- **Neumorphism kehilangan kontras (melanggar WCAG 4.5:1)**: Gaya *soft UI* sering membuat teks/ikon terlalu samar. Pastikan label, angka keypad, dan pesan error tetap memakai warna teks gelap/kontras tinggi (>= 4.5:1) di atas permukaan lembut.
- **Indikator sukses OTP kurang tegas**: Selain animasi angka mengalir keluar, selalu ubah status perisai/border menjadi hijau sukses (seperti masukan UX komunitas) agar pengguna langsung yakin verifikasi berhasil.
