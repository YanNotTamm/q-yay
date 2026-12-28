---
name: ux-handoff-checklist
description: Audit and enforce foundational UX laws (Jakob's Law, Fitts's Law, Law of Proximity), core usability rules, human-centered error handling, validation timing, CTA hierarchy, WCAG contrast, and borderless visual cleanliness before UI handoff or frontend implementation. Use whenever designing or reviewing forms, checkout flows, error handlers, settings panels, lists, data tables, modals, or cluttered border-heavy UIs.
---

# UX Handoff, Usability & Visual Cleanliness Checklist

Ensure every interface is clear, forgiving, and visually breathable by enforcing five usability rules and seven border-restraint rules before handoff or shipping code.

## Kapan Digunakan

- Sebelum menyerahkan desain UI (*design handoff*) atau sebelum menyelesaikan komponen frontend (form, halaman pengaturan, tabel, daftar, modal, checkout, kartu produk).
- Saat user meminta review UX/UI ("UI rapi tapi user bingung", "setting penuh border dan ramai", "cek UX form ini", "audit usability").
- Sebagai gerbang kualitas wajib (*quality gate*) saat membangun UI bersama skill `mobile-app-feel-ui`, `premium-web-effects`, dan `responsive-layout-foundations`.

## 4 Hukum UX Fondasional (UX Law 101)

| Hukum UX | Prinsip Inti | Penerapan Praktis di UI |
| :--- | :--- | :--- |
| **Jakob's Law** | Pengguna menghabiskan mayoritas waktunya di aplikasi lain sehingga mengharapkan pola yang sudah familiar | Ikuti konvensi standar (keranjang di kanan atas, logo di kiri atas, navigasi familier) alih-alih memindahkan elemen standar demi terlihat unik |
| **Fitts's Law** (*Paul Fitts, 1954*) | Semakin besar dan dekat target, semakin cepat disentuh (*73% interaksi HP memakai jempol* - Hoober, 2013) | Tempatkan tombol aksi utama (seperti **Bayar / Checkout**) berukuran besar di **zona jempol bawah** (zona atas = susah, tengah = oke, bawah = nyaman) |
| **Law of Proximity** | Elemen yang berdekatan secara visual otomatis dianggap satu grup | Buat jarak label ke kolom inputnya jauh lebih rapat daripada jarak ke kolom berikutnya (misal label-ke-input `8-12px`, antar-field `24px`) tanpa perlu menambah garis atau kotak warna |
| **Miller's Law** (*George A. Miller, 1956*) | Memori kerja manusia terbatas **`7 +/- 2` butir** (5-9 slot aktif, ideal **5 slot inti aman**) | Terapkan **Chunking**: pecah deret angka panjang (nomor HP `0812-8675-3094`, kartu `4-4-4-4`, OTP `3-3`), batasi item menu/tab inti di 5-7 item, dan kelompokkan form panjang jadi 3-5 field per grup |

## 5 Aturan UX Wajib (Do & Don't)

| No | Aturan UX | Do (Lakukan) | Don't (Hindari) | Cara Verifikasi di Kode / UI |
| :--- | :--- | :--- | :--- | :--- |
| 1 | **Error Spesifik & Solutif** | Sorot langsung field yang bermasalah (`aria-invalid="true"` + border merah) dan sebutkan solusinya (misal: *"Minimal 8 karakter, kurang 2 lagi"*) | Menampilkan banner generik seperti *"Terjadi kesalahan. Coba lagi."* untuk error validasi input | Setiap field input punya slot pesan error inline terhubung lewat `aria-describedby` |
| 2 | **Satu Aksi Utama (Single Primary CTA)** | Tetapkan maksimal 1 tombol primary (solid/kontras tinggi) per layar, kartu, atau modal; jadikan aksi lain secondary (outline/ghost) atau text link | Memasang dua tombol solid bersebelahan dengan bobot visual sama (misal *+ Keranjang* dan *Beli sekarang* sama-sama solid) | Cek setiap kartu/modal/footer: hanya ada 1 elemen dengan gaya primary |
| 3 | **Kelompokkan Field per Topik (Chunking)** | Pecah form panjang menjadi kelompok logis dengan judul singkat (misal: *Info Kontak*, *Alamat*, *Pembayaran*) atau multi-step | Menumpuk 8-15 field berturut-turut dalam satu daftar datar tanpa pemisah topik | Maksimal 3-5 field per grup atau `<fieldset>` dengan spasi antar grup jelas |
| 4 | **Jangan Maksa (Jalan Keluar Jelas)** | Sediakan tombol keluar yang mudah dilihat (`X`, *Batal*, *Lewati*, *Nanti saja*), tutup lewat klik backdrop, dan tombol `Escape` | Menyembunyikan tombol close, memaksa user mendaftar tanpa opsi tutup, atau memakai teks manipulatif (*confirmshaming*) | Setiap modal, popup, bottom sheet, dan alur opsional punya aksi keluar yang langsung terlihat |
| 5 | **Kontras Cukup (WCAG AA)** | Pastikan rasio kontras teks normal minimal **4.5:1** dan teks besar (18pt+ / 14pt bold+) atau ikon UI aktif minimal **3:1** | Memakai teks abu-abu muda di atas latar putih atau teks tipis di atas foto tanpa overlay gelap | Uji pasangan warna teks & latar (termasuk label, error text, dan placeholder penting) >= 4.5:1 |

## 7 Aturan Pemisah Konten (Kurangi Border, Panel Lega)

Prinsip inti: *"Garis itu cara paling malas. Garis dikit, panel lega."* Pisahkan konten secara bertahap dengan urutan prioritas berikut sebelum menambah garis:

| No | Aturan | Implementasi Praktis | Alasan UX & Contoh Pemakaian |
| :--- | :--- | :--- | :--- |
| 1 | **Jarak (Spacing)** | Pisahkan grup konten memakai ruang kosong (`gap` / `margin` lebih besar antar grup daripada antar item) | Hirarki langsung terbaca alami tanpa menambah noise visual |
| 2 | **Background Tipis** | Ganti kotak ber-border menjadi perbedaan warna latar halus (misal permukaan `#F7F7F5` di atas putih, atau elevasi tipis di dark mode) | Grup tetap terbaca jelas sebagai satu blok tanpa garis pembungkus |
| 3 | **Satu Garis per Level** | Batasi maksimal 1 divider per level hierarki; jangan menumpuk border luar kartu dengan border dalam tiap baris | Garis dobel membuat panel terasa kaku seperti spreadsheet Excel (*List, Menu, Pengaturan*) |
| 4 | **Garis Tipis (6-8% Opacity)** | Buat divider sisa sangat halus di kisaran `6-8%` opacity (misal `rgba(0, 0, 0, 0.07)` di light mode atau `rgba(255, 255, 255, 0.08)` di dark mode) | Cukup terbaca untuk memisahkan baris tanpa "berteriak" merebut fokus teks (*Divider, Pemisah row*) |
| 5 | **Inset Divider** | Mulai divider sejajar dengan awal teks, bukan dari pinggir kiri (offset mengikuti lebar ikon/avatar + gap, misal `inset` 56px-96px) | Ikon/avatar menyatu jadi satu kolom bersih sehingga daftar lebih rapi (*Kontak, Chat, Pengaturan*) |
| 6 | **Tabel Horizontal Saja** | Gunakan garis pemisah horizontal tipis saja dan buang seluruh garis vertikal (`0` garis vertikal) | Mata membaca data per baris, bukan per kotak kaku (*Riwayat transaksi, Invoice*) |
| 7 | **Border Khusus State** | Simpan border tegas khusus untuk state interaktif seperti fokus (`:focus-visible`), item terpilih (`selected`), atau error | Border langsung bermakna sebagai sinyal interaksi aktif, bukan hiasan permanen |

## 3 Pilar Error Handler & Timing Validasi (Anti "Error 5002")

Kode seperti `"Error 5002"` adalah log untuk developer, bukan pesan untuk pengguna. Setiap error UI wajib memenuhi 3 pilar:

1. **Bahasa manusia**: Jelaskan apa yang terjadi dengan bahasa sehari-hari yang jernih (simpan kode error teknis di log atau detail tersembunyi bila perlu untuk tim support).
2. **Kasih jalan keluar nyata (Actionable Recovery)**: Jangan berhenti di `"Gagal"` + tombol `"OK"` yang membuat user bingung harus berbuat apa. Berikan konteks dan tombol pemulihan langsung (contoh: `"Saldo kamu kurang Rp12.000 buat bayar ini"` dengan tombol **`Top up`** dan **`Ganti metode`**).
3. **Tempat & waktu yang pas (*Reward Early, Punish Late* - Nielsen Norman Group)**:
   - **Tempat**: Tampilkan pesan error inline tepat di bawah/dekat field yang bermasalah, bukan sekadar banner generik di puncak form.
   - **Waktu**: Jangan memunculkan error sebelum user selesai mengetik (validasi prematur per ketikan membuat user merasa disalahkan sebelum selesai). Picu error saat `onBlur` (keluar dari field) atau `onSubmit`, lalu hapus error segera secara *real-time* begitu user memperbaiki inputnya.

## 3 Langkah Polish UI Buatan AI (Hierarki, Spacing & UX Copy Bahasa User)

UI hasil 1 prompt AI sering terlihat "oke sekilas", tetapi belum siap dipakai pengguna. Selalu jalankan 3 perbaikan ini sebelum handoff:

1. **Hierarki Informasi (Naikkan yang Paling Dicari User)**: Letakkan angka/fakta penentu keputusan di posisi paling atas. Contoh halaman kos: naikkan **Harga (`Rp1.500.000/bln`) & Jarak** ke atas deretan tag fasilitas (`WiFi`, `AC`, `KM Dalam`).
2. **Spacing & Margin Konsisten**: Kunci margin tepi (misal `24px`) dan ritme `8pt` agar seluruh layar sejajar (ikuti standar `ui-color-and-spacing`).
3. **UX Copy Bahasa User (Hapus Bahasa Sistem/Generik)**:
   - Judul generik `"Detail Properti Kos"` -> spesifik **`"Kos Melati, Dago"`**.
   - Metrik mentah `"Jarak 2.3 km"` -> kontekstual yang langsung terbayang **`"8 menit jalan kaki ke kampus"`**.
   - CTA kaku `"Submit Inquiry"` -> aksi konkret yang dituju user **`"Chat pemilik kos"`**.
   - Tambahkan sinyal kepercayaan nyata pada visual produk bila relevan (misal badge **`"Video terverifikasi"`**).

## 5 Aturan Layar Settings & Daftar Pengaturan Bersih (iOS / Android / Web)

1. **Kelompokkan baris dalam section berjudul singkat**: Pisahkan *Akun*, *Preferensi*, *Penyimpanan*, dan *Bantuan* agar cepat dipindai.
2. **Satu gaya ikon seragam (`24px`, satu warna abu-abu)**: Jangan mewarnai setiap ikon baris dengan warna berbeda karena membuat semua baris saling "berteriak".
3. **Label rata kiri, nilai saat ini rata kanan**: Contoh `Language` (kiri) -> `English` (kanan), `Storage` -> `3.4 GB used`.
4. **Kontrol tepat sasaran**: Gunakan **Switch** khusus untuk pengaturan *On/Off*, dan tampilkan **Chevron (`>`)** hanya bila baris tersebut membuka halaman baru.
5. **Isolasi Danger Zone di paling bawah**: Taruh aksi destruktif seperti **`Delete account`** sendirian di paling bawah berwarna merah (jangan pernah meletakkannya di sebelah `Profile` atau di atas `Password`).

## Alur Audit UX & Kebersihan Visual (6 Langkah Cepat)

1. **Pindai titik friksi**: Periksa semua form, state error, modal, dan kartu aksi pada layar.
2. **Audit hierarki tombol**: Tentukan satu aksi paling bernilai bagi user di tiap konteks, lalu turunkan bobot visual tombol lain ke secondary/tertiary.
3. **Perbaiki struktur form**: Kelompokkan input per topik, gunakan label eksplisit di atas field (bukan hanya placeholder), dan tampilkan format yang diharapkan sejak awal.
4. **Pangkas border berlebihan**: Ganti kotak ber-border dengan jarak atau latar tipis, pastikan maksimal 1 divider tipis (6-8% opacity) per level, pakai inset pada list berikon, dan hapus garis vertikal tabel.
5. **Cek kontrol user & aksesibilitas**: Pastikan ada jalan keluar tanpa jebakan dan semua teks/elemen interaktif lolos kontras WCAG.
6. **Laporkan temuan secara konkret**: Jika diminta melakukan review, sebutkan nomor aturan yang dilanggar, elemen spesifiknya, dan perbaikan persisnya.

## Gotchas (Jebakan Umum)

- **Pengecualian keamanan untuk Error Spesifik saat Login**: Pada kegagalan autentikasi server-side (login), **JANGAN** membedakan pesan *"Email tidak terdaftar"* vs *"Password salah"* karena mempermudah *account enumeration* dan serangan *brute-force*. Gunakan pesan gabungan yang aman seperti *"Email atau password tidak cocok"*, sementara validasi format di sisi klien (misal field kosong atau format email tidak valid) tetap boleh spesifik menunjuk field-nya.
- **Divider tipis (6-8%) vs border kontrol interaktif (WCAG 1.4.11)**: Divider dekoratif antar baris memang ideal di `6-8%` opacity, tetapi border input form aktif, checkbox, switch, dan focus ring tetap wajib memenuhi kontras elemen UI non-teks minimal `3:1` agar pengguna tahu elemen tersebut bisa berinteraksi.
- **Mengandalkan warna merah saja untuk error**: Pengguna buta warna bisa melewatkan indikator warna. Selalu kombinasikan warna dengan ikon peringatan dan teks pesan yang jelas.
- **Placeholder dijadikan satu-satunya label**: Begitu user mulai mengetik, placeholder menghilang dan user lupa apa isi field tersebut. Selalu gunakan `<label>` permanen.
- **Kontras jebol di Dark Mode atau di atas gambar**: Warna abu-abu atau tombol transparan yang aman di Light Mode sering turun di bawah 4.5:1 di Dark Mode. Selalu cek kontras di kedua tema.
- **Hardcode lebar `inset` divider di mobile**: Sesuaikan offset `inset` dengan ukuran aktual avatar/ikon + gap di tiap breakpoint agar garis tetap sejajar dengan awal teks dan tidak menimbulkan overflow.
- **Validasi terlalu dini saat user masih mengetik**: Memunculkan pesan merah `"Format email belum benar"` sejak huruf pertama diketik memicu frustrasi. Tunggu `onBlur` atau `onSubmit` untuk menampilkan error pertama kali, lalu hilangkan error seketika saat input menjadi valid.
