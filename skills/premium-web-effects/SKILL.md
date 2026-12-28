---
name: premium-web-effects
description: Elevate plain AI-generated websites with refined micro-interactions, scroll pinning (scrollytelling), and lightweight visual libraries so they look high-craft without becoming bloated AI slop. Use whenever the user asks to make a website look premium or alive, or mentions magnetic button, spotlight card, tilt card, scroll reveal, scroll pinning, GSAP ScrollTrigger, sticky header, hover feedback, custom cursor, smooth scrolling, Vanta.js, Rough Notation, or Lottie.
---

# Premium Web Effects & Visual Polish (Anti AI Slop)

Upgrade static, generic AI-generated web pages into high-craft interactive experiences using deliberate micro-interactions and selective visual libraries rather than vague prompts like "make it look cool".

## Kapan Digunakan

- User meminta landing page, portofolio, SaaS site, atau company profile yang terlihat premium, hidup, modern, dan interaktif.
- User mengeluh hasil web buatan AI terlihat polos, kaku, atau "biasa saja".
- User menyebut salah satu dari 10 efek micro-interaction atau 3 library visual (`Vanta.js`, `Rough Notation`, `Lottie`).
- Jangan gunakan secara berlebihan pada form transaksi kritikal atau tabel data padat di mana animasi justru mengganggu kecepatan kerja user.

## 16 Efek Micro-Interaction, Taktil & Scroll Storytelling Inti

Terapkan secara selektif (umumnya 3-5 efek per halaman) agar antarmuka terasa berkelas dan tetap ringan:

| No | Nama Efek | Peran Visual | Standar Implementasi Teknis |
| :--- | :--- | :--- | :--- |
| 1 | **Magnetic Button** | Tombol CTA utama sedikit tertarik mengikuti arah kursor saat didekati | Hitung offset kursor dari pusat tombol (`getBoundingClientRect`), geser terbatas 6-12px via `transform: translate(dx, dy)` dengan transisi lembut, lalu kembalikan ke `(0, 0)` saat `mouseleave` |
| 2 | **Spotlight Card** | Cahaya radial halus mengikuti posisi mouse dan menerangi border kartu | Update CSS variables `--mouse-x` dan `--mouse-y` pada kartu via `mousemove`, lalu render `radial-gradient(circle at var(--mouse-x) var(--mouse-y), ...)` pada overlay dan border wrapper |
| 3 | **Tilt Card** | Kartu miring 3D ringan mengikuti gerakan kursor | Gunakan `perspective(1000px) rotateX(...) rotateY(...)` dengan batas sudut kecil (maksimal 6-10 derajat) dan reset halus saat `mouseleave` agar tidak memusingkan |
| 4 | **Scroll Reveal** | Konten, kartu, dan teks muncul perlahan saat masuk viewport | Gunakan `IntersectionObserver` (`threshold: 0.15`, `once` unobserve) yang mengubah `opacity: 0; transform: translateY(20px)` menjadi `opacity: 1; transform: translateY(0)` dengan *stagger delay* ringan (60-90ms) |
| 5 | **Sticky Header (Shrinking)** | Navbar menempel di atas lalu menyusut lebih ringkas dengan blur saat di-scroll | Toggle class `.is-scrolled` saat `window.scrollY > 24` untuk mengurangi padding vertikal, menambah `backdrop-filter: blur(12px)`, dan memunculkan border/shadow halus |
| 6 | **Hover Feedback** | Respons instan dan taktil pada tombol, kartu, dan link | Kombinasikan transisi cepat (`150-220ms cubic-bezier(0.22, 1, 0.36, 1)`) pada `transform: translateY(-2px)`, pergeseran warna/border, atau panah ikon yang bergeser `translateX(3px)` |
| 7 | **Dropdown Menu** | Menu navigasi turun dengan animasi bersih dan aksesibel | Animasikan `opacity`, `transform: translateY(-6px) scale(0.98)`, dan `visibility`; dukung tutup via klik di luar area dan tombol `Escape`, serta atribut `aria-expanded` |
| 8 | **Custom Cursor** | Kursor titik/cincin kustom yang meluncur mulus dan membesar di elemen klik | Render elemen fixed `pointer-events: none` yang diinterpolasi via `requestAnimationFrame` (*lerp*), bereaksi saat hover `a, button, [data-cursor]`, dan wajib nonaktif di perangkat sentuh |
| 9 | **Smooth Scrolling** | Perpindahan antar section terasa mengalir mulus | Aktifkan `html { scroll-behavior: smooth; }` dengan `scroll-margin-top` pada tiap section target agar judul tidak tertutup Sticky Header |
| 10 | **Back to Top Button** | Tombol ringkas muncul di sudut bawah untuk kembali cepat ke puncak halaman | Tampilkan hanya setelah `window.scrollY > 400` dengan transisi `opacity` dan `translateY`; klik memicu `window.scrollTo({ top: 0, behavior: 'smooth' })` |
| 11 | **Scroll Pinning (Scrollytelling)** | Mengunci satu section di layar sambil memetakan jarak scroll menjadi progres langkah (`01 -> 02 -> 03`) untuk alur kerja, fitur unggulan, atau before/after | Gunakan **GSAP ScrollTrigger** (`pin: true, scrub: true`) atau wrapper tinggi + panel `position: sticky; top: 0; height: 100dvh;` dengan garis progres (`1/3`, `2/3`, lepas kunci saat penuh); beda dari parallax biasa karena panggung terkunci |
| 12 | **Parallax (Layered Depth)** | Latar bergerak lebih pelan daripada elemen depan sehingga layar terasa punya kedalaman | Gerakkan layer latar ~`0.3x` dan layer depan `1.0x` via `transform: translateY()` (GSAP ScrollTrigger / CSS Scroll-Driven Animations); hindari animasi `background-position` yang memicu repaint |
| 13 | **Horizontal Scroll Track** | Scroll ke bawah menggerakkan galeri atau daftar fitur secara mulus ke samping | Gunakan GSAP ScrollTrigger (`pin: true, scrub: true`, animasikan `xPercent`) pada desktop; di layar HP (`< 768px`) ubah ke *horizontal scroll-snap* alami (`overflow-x: auto`) atau tumpukan vertikal agar tidak membingungkan |
| 14 | **Hold to Confirm** | Tombol aksi destruktif (misal *Hapus semua*) harus ditahan `0.8-1.5 detik` agar tidak terpicu tak sengaja | Gunakan Pointer Events (`pointerdown` mulai *progress fill*, `pointerup/pointerleave` batal sebelum penuh) + sediakan *Undo* snackbar setelah selesai |
| 15 | **Before-After Slider** | Perbandingan interaktif dua visual (redesain, edit foto, hasil produk) dengan handle geser `<>` | Tumpuk dua layer dan kendalikan lebar/mask layer atas via `clip-path: inset(0 ... 0 0)` dengan Pointer Events + dukungan keyboard `ArrowLeft/Right` |
| 16 | **Drag to Reorder & Rubber Banding** | Mengurutkan item daftar lewat pegangan `≡` dan efek elastis halus di ujung scroll | Pasang `touch-action: none` hanya pada handle `≡` untuk drag list (sejalan dengan `draggable-dashboard-grid`), serta gunakan pegas halus saat menarik batas kontainer |

## 3 Library Visual Hidup Gratis (Hero & Aksen)

Tambahkan **maksimal 1 untuk bagian Hero** agar halaman terasa hidup tanpa berubah menjadi *AI slop* yang berat:

| Library | Situs Resmi | Fungsi Terbaik | Contoh Prompt & Aturan Pakai |
| :--- | :--- | :--- | :--- |
| **Vanta.js** | `https://www.vantajs.com` | Background hero WebGL/Three.js interaktif (efek `NET`, `WAVES`, `FOG`, `CELLS`) | `"Pakai Vanta.js efek NET di background hero, warna ikut brand"` - wajib panggil `.destroy()` saat unmount & sediakan fallback CSS gradient di perangkat lemah |
| **Rough Notation** | `https://roughnotation.com` | Coretan tangan (*highlight, underline, circle, box*) pada kata kunci headline | `"Pakai Rough Notation, highlight kata penting di judul saat muncul"` - sangat ringan (< 4KB), picu sekali lewat `IntersectionObserver`, maksimal 1-2 kata per judul |
| **Lottie** | `https://lottiefiles.com` | Animasi vektor JSON/dotLottie halus untuk section fitur atau empty/success state | `"Pasang animasi Lottie di section fitur, loop pelan"` - pakai aset < 100KB, lazy-load saat masuk viewport, dan pause saat keluar layar |

## Alur Kerja Implementasi

1. **Tetapkan budget animasi (Anti AI Slop)**: Pilih maksimal 1 elemen *hero centerpiece* (misal Vanta.js **atau** Rough Notation **atau** Lottie) ditambah 2-3 micro-interaction pendukung (Scroll Reveal, Shrinking Sticky Header, Hover Feedback, Spotlight/Magnetic).
2. **Gunakan properti GPU-friendly**: Animasikan hanya `transform` dan `opacity` (hindari menganimasikan `top`, `left`, `width`, atau `height` yang memicu reflow).
3. **Jaga kompatibilitas perangkat sentuh**: Bungkus semua efek berbasis kursor (`Magnetic Button`, `Spotlight Card`, `Tilt Card`, `Custom Cursor`) dengan pengecekan `window.matchMedia('(hover: hover) and (pointer: fine)').matches` agar tidak merusak pengalaman HP dan tidak bentrok dengan skill `mobile-app-feel-ui`.
4. **Hormati preferensi aksesibilitas & performa**: Bungkus animasi gerak, smooth scroll, dan background WebGL dengan `@media (prefers-reduced-motion: reduce)` agar halaman tetap ringan dan nyaman.
5. **Validasi performa**: Pastikan tidak ada lag frame (tetap 60fps), elemen Scroll Reveal tidak pernah macet di `opacity: 0`, dan teks tetap mudah dibaca (>= 4.5:1) di atas efek cahaya/WebGL.

## Referensi Mendalam

- Baca [`references/microinteractions.md`](references/microinteractions.md) saat membutuhkan detail implementasi micro-interaction, resep taktil, atau pola animasi scroll.

## Gotchas (Jebakan Umum)

- **Menumpuk semua efek & ketiga library sekaligus**: Kebanyakan efek justru terlihat seperti *AI slop* baru dan membuat browser berat/panas. Pilih 1 focal point untuk hero.
- **Vanta.js bocor memori (*memory leak*) di SPA React/Vue**: Selalu simpan instance Vanta di `useRef` dan jalankan `vantaEffect.destroy()` di cleanup function.
- **Custom Cursor menyembunyikan kursor asli di HP atau layar sentuh**: Selalu batasi hanya untuk perangkat pointer presisi (`pointer: fine`) dan sediakan fallback kursor bawaan pada input teks/form.
- **Scroll Reveal tidak muncul jika JS gagal atau di bagian atas layar**: Jangan pasang Scroll Reveal pada elemen *above-the-fold* (hero); elemen hero harus langsung terlihat tanpa menunggu scroll.
- **Tilt Card terasa "mabuk"**: Jangan pakai sudut rotasi lebih dari 10 derajat dan pastikan `transform-style: preserve-3d` tidak membuat teks buram.
- **Anchor link ketutupan Sticky Header**: Selalu beri `scroll-margin-top: 80px` (sesuaikan tinggi header) pada setiap section yang punya `id`.
- **Scroll Pinning macet atau terasa "menjebak" di mobile**: Jangan pasang `overflow: hidden` di elemen induk (mematahkan `sticky`, gunakan `overflow-x: clip`), jaga jarak scroll per langkah tetap nyaman (~250-400px), dan sediakan fallback tumpukan vertikal biasa pada layar sempit/pendek atau `prefers-reduced-motion: reduce`.
