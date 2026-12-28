---
name: perceived-performance-ux
description: Design asynchronous UI states that feel fast, forgiving, and trustworthy using five perceived-performance patterns: Skeleton Loading, Optimistic UI, Undo Send (grace period), Labor Illusion (transparent step progress), and Deliberate Verification Friction. Use whenever building loading states, like/save toggles, send/delete actions, multi-step searches, AI generation progress, or sensitive security/payment verification flows.
---

# Perceived Performance UX (Fast Feel & Trust Design)

Improve how fast and trustworthy an application feels (not just raw server latency) by choosing the right perceived-performance interaction for each asynchronous user action.

## Kapan Digunakan

- Saat mendesain status loading, pengiriman pesan/email, tombol like/bookmark, pencarian harga/driver, generasi AI, atau verifikasi keamanan/transaksi.
- Saat user meminta aplikasi terasa lebih instan, lebih jujur saat memuat, atau lebih menenangkan pada aksi berisiko tinggi.
- Selaras dengan `mobile-app-feel-ui` (Skeleton Loading) dan `ux-handoff-checklist` (Error Handler).

## 5 Pola Perceived Performance

| No | Pola | Tujuan Psikologis | Kapan Dipakai & Referensi | Standar Implementasi Teknis |
| :--- | :--- | :--- | :--- | :--- |
| 1 | **Skeleton Loading** | **Kerasa cepat** (alihkan fokus dari menunggu ke bentuk konten) | Muat feed, profil, kartu produk, atau dashboard data | Tampilkan placeholder berbentuk struktur konten asli dengan shimmer halus untuk mencegah *Cumulative Layout Shift (CLS)* |
| 2 | **Optimistic UI** | **Kerasa instan (0 ms)** | Aksi ringan berpeluang sukses tinggi: *Like*, *Bookmark*, centang todo, kirim pesan chat (*Instagram / Mike Krieger, 2011*) | Perbarui state UI seketika (`0 ms`) sebelum respons server kembali; wajib siapkan **rollback otomatis** + toast error jika request gagal |
| 3 | **Undo Send (Ruang Tunggu)** | **Kerasa aman & memaafkan** | Aksi pengiriman atau hapus yang sering bikin menyesal: kirim email, hapus item, arsip (*Yuzo Fujishima, Gmail Labs 2009*) | Tahan eksekusi API di *grace period* `5-10 detik` dengan snackbar **`Urungkan (Undo)`** dan timer yang bisa dibatalkan sebelum dikirim permanen |
| 4 | **Labor Illusion** | **Kerasa kerja & dipercaya** | Proses kompleks/bernilai tinggi: pencarian driver, perbandingan tiket/harga, audit data, generasi AI (*Buell & Norton, HBS 2011*) | Tampilkan checklist tahapan kerja nyata secara bertahap (`[done] Cek ketersediaan` -> `[done] Cocokkan rute` -> `[active] Konfirmasi`), atau tampilkan opsi transparan langsung (model inDrive) |
| 5 | **Deliberate Verification** | **Kerasa aman & teliti** | Aksi berisiko tinggi: verifikasi biometrik/login perbankan, transfer dana besar, cek keamanan (*studi perbankan / Wells Fargo*) | Tampilkan indikator progres verifikasi singkat yang jelas agar pengguna yakin sistem benar-benar memeriksa keamanan, bukan melewatkan validasi |

## Katalog 16 Loader Berbasis Kode (Pure CSS / SVG / Canvas)

Prinsip utama: **hilangkan waktu tunggu dulu** (pakai caching, Optimistic UI, prefetch). Jika menunggu tak terhindarkan, ganti spinner default kaku dengan loader berbasis kode ringan (bukan GIF/video berat) sesuai konteksnya:

| Kategori Konteks | Pilihan Gaya Loader (Drawn in Code) | Kapan Paling Tepat |
| :--- | :--- | :--- |
| **Transisi Aksi & Tombol** | **Button Morph**, **Check Morph** | Submit form, bayar, atau simpan: tombol berubah jadi indikator muat lalu *morph* ke ikon centang sukses di tempat yang sama |
| **Progres Terukur (Determinate)** | **Liquid Fill**, **Odometer**, **Skeleton Sweep** | Upload file, sinkronisasi angka/saldo, atau memuat struktur layout kartu (*Skeleton Sweep*) |
| **AI / Proses Berpikir** | **Thinking Text**, **Pulse Bars**, **Card Shuffle** | Streaming jawaban AI, pemrosesan multi-opsi, atau merakit rekomendasi |
| **Ambient / Indeterminate Ringkas** | **Comet Ring**, **Elastic Dots**, **Tilted Orbit**, **Infinity Trace**, **Grid Ripple**, **Halftone Blob**, **Hourglass Flip**, **Newton's Cradle** | Muat awal komponen atau modal singkat; pilih 1 gaya yang selaras dengan karakter brand dan wajib hormati `prefers-reduced-motion` |

## Alur Pemilihan Pola

1. **Aksi baca / muat halaman** -> gunakan **Skeleton Loading** (jangan spinner kosong di tengah layar kosong).
2. **Aksi tulis ringan & reversibel** (like, toggle, bookmark) -> gunakan **Optimistic UI** dengan *rollback* aman.
3. **Aksi tulis yang rawan salah pencet** (kirim email, hapus data) -> gunakan **Undo Send** (ruang tunggu 5-10 detik) daripada popup konfirmasi berulang.
4. **Aksi komputasi berat / pencarian / matching / AI** -> gunakan **Labor Illusion** dengan tahapan progres yang jujur.
5. **Aksi keamanan / finansial sensitif** -> gunakan **Deliberate Verification** dengan status pemeriksaan yang eksplisit.

## Gotchas (Jebakan Umum)

- **Optimistic UI tanpa *rollback***: Jika request server gagal (offline/timeout) tapi ikon hati tetap merah, state lokal dan database jadi tidak sinkron. Wajib kembalikan state semula dan tampilkan pesan error singkat.
- **Memalsukan delay Labor Illusion pada aksi rutin**: Jangan menambahkan jeda palsu 2-3 detik untuk sekadar berpindah tab, membuka menu, atau menyimpan pengaturan sederhana. Gunakan hanya pada proses asinkron multi-tahap yang nyata.
- **Undo Send tidak ikut mengeksekusi saat tab ditutup**: Jika user menutup halaman di tengah ruang tunggu 5 detik, pastikan ada penanganan `visibilitychange`/`pagehide` atau kirim langsung sesuai sifat aksinya agar aksi tidak hilang diam-diam.
- **Over-friction pada verifikasi harian**: Jangan memperlambat aksi rutin non-sensitif; simpan *deliberate verification* khusus untuk login berisiko, pembayaran, atau perubahan keamanan akun.
