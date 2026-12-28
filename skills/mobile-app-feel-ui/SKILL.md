---
name: mobile-app-feel-ui
description: Design and build mobile-first web interfaces that feel like native apps instead of long desktop web pages. Use whenever the user asks to build or improve a mobile web app, PWA, mobile UI, responsive phone layout, or mentions app-like interactions such as bottom sheet, bottom navigation, scroll snap, swipe to dismiss, pull to refresh, skeleton loading, floating action button (FAB), sticky header, toast, mobile stepper, speed dial, or hub-and-spoke launcher.
---

# Mobile App-Feel UI

Transform standard responsive web pages into native-feeling mobile experiences by applying explicit mobile interaction patterns instead of generic "make it mobile-friendly" CSS stacking.

## Kapan Digunakan

- User meminta pembuatan web app, katalog, toko online, dashboard, atau PWA yang diakses dominan lewat HP.
- User mengeluh tampilan web di HP terasa seperti "halaman panjang biasa" dan ingin terasa seperti aplikasi native.
- User menyebut salah satu dari 8 pola UI mobile: bottom sheet, bottom navigation, scroll snap, swipe to dismiss, pull to refresh, skeleton loading, floating action button, atau sticky header.
- Jangan gunakan untuk halaman desktop-only (misal: IDE kompleks, spreadsheet layar lebar) kecuali user secara khusus meminta versi mobile-nya.

## 12 Pola UI Mobile Inti

Pilih hanya pola yang relevan dengan tujuan layar (jangan memaksakan semua pola sekaligus di satu halaman):

| No | Nama Pola | Kapan Dipakai | Standar Implementasi Teknis |
| :--- | :--- | :--- | :--- |
| 1 | **Bottom Sheet** | Detail item, filter, opsi cepat, keranjang/checkout di HP (pengganti modal tengah yang sulit dijangkau ibu jari) | Panel `fixed bottom-0` dengan `border-radius` atas, *drag handle* di puncak, backdrop gelap, transisi `transform: translateY()`, dan bisa ditutup dengan klik backdrop atau tarik ke bawah |
| 2 | **Bottom Navigation** | Navigasi utama aplikasi dengan 3-5 menu inti yang sering berpindah | Bar `fixed bottom-0` setinggi 56-64px + `padding-bottom: env(safe-area-inset-bottom)`, ikon + label ringkas, indikator tab aktif jelas, dan beri `padding-bottom` pada konten utama agar tidak tertutup |
| 3 | **Scroll Snap** | Carousel produk, banner promo, kartu kategori horizontal, atau slide onboarding | Container `overflow-x: auto; scroll-snap-type: x mandatory; -webkit-overflow-scrolling: touch;` dengan item `scroll-snap-align: start` atau `center`; sembunyikan scrollbar kasar di mobile |
| 4 | **Swipe to Dismiss** | Menutup toast/notifikasi, menghapus item dari daftar/keranjang, atau menutup bottom sheet | Gunakan Pointer/Touch Events (`pointerdown`, `pointermove`, `pointerup`) dengan ambang batas (*threshold*) geser (misal 30-40% lebar/tinggi) plus animasi *spring/snap-back* jika dilepas sebelum batas |
| 5 | **Pull to Refresh** | Feed, daftar pesanan, atau data dinamis yang perlu dimuat ulang manual | Deteksi tarikan ke bawah hanya saat `scrollTop === 0`, tampilkan indikator spinner/panah dengan efek resistensi (*rubber-band*), lalu panggil fungsi reload data dan reset posisi dengan mulus |
| 6 | **Skeleton Loading** | Transisi saat fetch data API, gambar, atau daftar produk sedang dimuat | Tampilkan placeholder berbentuk struktur konten asli (kotak/lingkaran) dengan animasi shimmer halus (`@keyframes`) agar mencegah *Cumulative Layout Shift (CLS)* daripada spinner kosong di tengah layar |
| 7 | **Floating Action Button (FAB)** | Satu aksi utama paling sering dilakukan di layar (tambah data, pesan cepat, keranjang, chat) | Tombol melayang `fixed` di kanan bawah (di atas Bottom Navigation jika ada, misal `bottom: calc(76px + env(safe-area-inset-bottom))`), ukuran minimal 56x56px, bayangan jelas, maksimal 1 FAB per layar |
| 8 | **Sticky Header** | Judul halaman, tombol kembali, pencarian, atau tab kategori yang harus tetap terlihat saat scroll | Gunakan `position: sticky; top: 0; z-index: 40;` dengan latar semi-transparan + `backdrop-filter: blur(12px)` dan batas bawah tipis agar konten di bawahnya terasa mengalir rapi |
| 9 | **Toast** | Konfirmasi cepat tanpa memblokir layar (misal "Disimpan", "Tautan disalin", atau tombol *Undo*) | Tampilkan `role="status"` melayang di atas Bottom Nav selama 3-5 detik, bisa di-swipe untuk menutup, dan jangan pakai untuk pesan error kritis yang butuh aksi panjang |
| 10 | **Stepper** | Memecah form mobile panjang (checkout, registrasi, pengajuan) menjadi langkah bertahap | Tampilkan indikator langkah ringkas (misal `Langkah 2 dari 4`), simpan state antar langkah, dan jaga 1 topik fokus per layar agar form tidak terasa melelahkan |
| 11 | **Speed Dial** | Memperluas 1 FAB utama menjadi 2-4 aksi cepat yang masih satu keluarga (misal Tambah Catatan / Foto / Tugas) | Saat FAB ditekan, munculkan tombol aksi vertikal ke atas dengan label teks jelas + backdrop tipis; batasi maksimal 4 aksi agar tidak penuh sesak |
| 12 | **Hub & Spoke** | Layar beranda *superapp* atau layanan multi-fitur independen (Bayar, Scan, Tagihan, Riwayat) | Sajikan grid ikon rapi (3-4 kolom) di halaman Home yang masing-masing membuka alur mandiri dengan tombol kembali jelas ke Hub; cocok saat fitur tidak perlu sering berpindah antar tab |

## Alur Kerja Implementasi

1. **Audit kebutuhan layar**: Tentukan peran layar (feed, katalog, detail, form, atau dashboard) lalu pilih 3-5 pola paling tepat dari tabel di atas.
2. **Terapkan kerangka navigasi & ruang aman**: Pasang Sticky Header dan Bottom Navigation (jika multi-halaman) dengan `env(safe-area-inset-bottom)` dan `env(safe-area-inset-top)` agar tidak terpotong poni layar atau gesture bar iOS/Android.
3. **Bangun interaksi utama di zona ibu jari**: Ganti modal/dropdown kaku di mobile menjadi Bottom Sheet; pakai Scroll Snap untuk daftar kartu horizontal; tambahkan FAB hanya jika ada satu aksi primer yang dominan.
4. **Tambahkan umpan balik & loading state**: Sediakan Skeleton Loading untuk area data asinkron, Swipe to Dismiss untuk item/notifikasi yang bisa dibuang, serta Pull to Refresh hanya pada tampilan feed/list dinamis.
5. **Validasi ergonomi mobile**:
   - Semua target sentuh (tombol, tab, handle) minimal `44x44px`.
   - Tidak ada *horizontal overflow* yang tidak disengaja di viewport `375px` dan `390px`.
   - Hormati `@media (prefers-reduced-motion: reduce)` untuk animasi transisi dan shimmer.
   - Uji z-index: `Sticky Header < Bottom Navigation < FAB < Backdrop < Bottom Sheet < Toast`.

## Referensi Mendalam

- Baca [`references/mobile-ui-patterns.md`](references/mobile-ui-patterns.md) saat membutuhkan katalog detail pola, spesifikasi implementasi, atau contoh kode komponen mobile.

## Gotchas (Jebakan Umum)

- **Menumpuk semua 8 efek di satu layar**: Membuat UI penuh sesak. Gunakan seperlunya sesuai fungsi layar.
- **Konflik Pull to Refresh dengan browser**: Browser HP (Chrome/Safari) punya pull-to-refresh bawaan. Pasang `overscroll-behavior-y: contain` pada kontainer scroll jika membuat custom pull-to-refresh agar halaman tidak ikut reload penuh.
- **Konten terbawah tertutup Bottom Navigation atau FAB**: Selalu tambahkan ruang bawah (`padding-bottom`) pada kontainer utama minimal setinggi Bottom Nav + jarak aman.
- **Scroll bocor saat Bottom Sheet terbuka**: Kunci scroll pada `body` (`overflow: hidden`) saat Bottom Sheet aktif agar halaman di belakang tidak ikut bergerak ketika user menggeser isi sheet.
- **Viewport height (`100vh`) loncat di browser HP**: Gunakan `100dvh` (*dynamic viewport height*) agar layout tidak terpotong address bar Safari/Chrome mobile.
