---
name: ui-color-and-spacing
description: Establish disciplined UI color hierarchies (1 to 3+ color levels, 60-30-10 balance, tinted neutrals, monochromatic charts, semantic state separation, 5-step color cleanup), a strict 8pt spacing and concentric radius system, and premium micro-polish details (softer shadows, formatted currency/tabular numbers, single uniform icon set without emoji). Use whenever choosing or cleaning up a cluttered UI palette, fixing cheap-looking cards/shadows/numbers, or standardizing spacing.
---

# UI Color Levels & 8pt Spacing System

Make any interface look intentional and immediately tidy without changing the content by controlling how many colors compete for attention and enforcing one consistent 8pt spacing scale.

## Kapan Digunakan

- Saat memilih palet warna awal untuk aplikasi, dashboard, landing page, atau design system.
- Saat layar terasa berantakan, penuh warna yang saling berebut fokus, atau tombol terasa terlalu rapat/melenceng.
- Saat warna brand (misal merah, hijau, atau kuning) berisiko bentrok dengan warna status `error`, `success`, atau `warning`.

## Bagian A: 4 Level Warna di UI

Prinsip inti: *"Jumlah warna = jumlah hal yang diminta untuk diperhatikan user."*

| Level | Skema Warna | Karakter & Kapan Dipakai | Aturan Menjaga Keseimbangan |
| :--- | :--- | :--- | :--- |
| **01** | **1 Warna (Monokrom + Netral)** | Kalem, premium, editorial, atau fintech minimalis | Bangun hierarki dari kontras gelap-terang, tipografi, dan variasi *shade* satu warna utama |
| **02** | **2 Warna (Brand + Aksi)** | Paling aman dan mudah diingat untuk mayoritas produk | 1 warna untuk identitas brand, 1 warna kontras khusus tombol aksi utama (CTA) |
| **03** | **3 Warna (Rasio 60-30-10)** | Lebih berkarakter untuk produk konsumen atau dashboard kaya fitur | Jaga disiplin **60%** permukaan netral, **30%** warna sekunder/pendukung, dan **10%** warna aksen/CTA (jangan biarkan 10% menyusup jadi dominan) |
| **04** | **3+ Warna (Multi-Fungsi)** | Analitik, kategori label, atau produk kolaborasi kompleks | Boleh memakai > 3 warna hanya jika setiap warna punya **tepat satu fungsi tetap** (misal warna per kategori/chart, bukan hiasan acak) |

### Aturan Wajib Warna Semantik (Anti-Tabrakan Brand)

- **Jangan biarkan brand mencuri warna status**: Warna `error` (merah), `success` (hijau), dan `warning` (kuning/amber) adalah sinyal sistem, bukan aksen dekoratif.
- **Jika warna brand sama dengan warna status** (misal brand merah): geser *hue/shade* error agar berbeda, dan **wajib bedakan lewat ikon + bentuk + label teks eksplisit** (bukan warna semata) supaya user langsung bisa membedakan tombol brand vs pesan gagal.

### Prosedur 5 Langkah Merapikan Warna UI yang Terlalu Ramai (Color Cleanup)

Saat mengaudit dashboard/aplikasi yang fiturnya lengkap tetapi warnanya penuh (tombol warna-warni, grafik pelangi, abu-abu belang):

1. **Tarik semua tombol ke 1 warna utama**: Beri warna brand utama HANYA pada 1 aksi primer (misal `+ Tambah Order`) dan tab aktif; ubah seluruh tombol sekunder menjadi abu-abu netral.
2. **Seragamkan warna grafik (Monokromatik)**: Ubah grafik batang warna-warni menjadi gradasi satu warna utama, lalu sorot hanya batang tertinggi/fokus dengan *shade* paling gelap.
3. **Selaraskan suhu abu-abu (*Tinted Neutrals*)**: Jangan mencampur abu-abu kekuningan/krem dengan abu-abu kebiruan. Beri sentuhan *tint* tipis dari *hue* brand utama ke seluruh latar kartu dan tombol netral agar satu layar terasa menyatu.
4. **Ganti garis tebal tabel dengan latar tipis**: Hapus *gridlines* kotak gelap pada tabel daftar dan ganti dengan *zebra striping* (warna latar baris selang-seling tipis) atau pemisah horizontal halus.
5. **Simpan merah khusus masalah**: Jangan pakai merah untuk badge biasa (misal status `"Baru"` -> ubah ke warna brand/netral). Untuk alert error (misal `Pembayaran gagal`), hindari blok merah penuh yang terlalu bising; gunakan latar bersih dengan **ikon merah** yang tegas.

## Bagian B: 5 Aturan Spacing UI (Sistem 8pt)

| No | Aturan Spacing | Standar Teknis | Dampak Visual |
| :--- | :--- | :--- | :--- |
| 1 | **Satu Skala (8pt Grid)** | Gunakan kelipatan 8 (`8px, 16px, 24px, 32px, 48px`; boleh `4px` khusus micro-gap ikon-teks). Hentikan angka acak seperti `13px`, `19px`, atau `27px` | Ritme vertikal dan horizontal langsung terasa teratur |
| 2 | **Kelompokkan (Hukum Kedekatan)** | Jarak di dalam satu grup rapat (`8px` atau `12px`), jarak antar grup jauh lebih lega (`24px` atau `32px`) | User langsung menangkap elemen mana yang saling berhubungan tanpa butuh garis pembatas |
| 3 | **Satu Garis Margin** | Semua judul, paragraf, kartu, dan aksi dalam satu kolom dimulai dari sumbu tepi kiri yang sama | Mata memindai dari atas ke bawah dalam satu garis lurus tanpa tersendat |
| 4 | **Padding Card Rata** | Samakan padding di keempat sisi dalam kartu (`padding: 16px` atau `24px`, bukan atas 12px kiri 20px bawah 8px) | Kartu terlihat seimbang, kokoh, dan profesional |
| 5 | **Ruang Jempol (Touch Ergonomics)** | Tinggi tombol primer ideal `48px` (minimal `44px`) dengan jarak antar tombol minimal `8px` (`gap: 8px` atau `12px`) | Mencegah salah pencet (*fat-finger error*) di layar HP |
| 6 | **Concentric Corner Radius** | Sudut kartu luar dan elemen/gambar di dalamnya **tidak boleh sama**: wajib **`R_inner = R_outer - padding`** (misal card `24px`, padding `8px` -> gambar `16px`) | Lengkungan sudut luar dan dalam tetap konsentris/sejajar tanpa celah diagonal yang terasa janggal |

## Bagian C: 3 Detail Visual Polish (Cheap -> Premium)

Layout dan isi yang sama bisa terlihat murahan atau premium hanya dari 3 detail mikro ini (melengkapi *Tinted Neutrals* di Bagian A dan *Concentric Corner Radius* di Bagian B):

1. **Bayangan Halus & Menyebar (*Softer Shadows*)**: Gunakan `box-shadow` yang terang, lebar, dan berlapis halus (opacity rendah 4-10%, *blur* dan *y-offset* lembut), bukan noda bayangan hitam pekat (*dark smudge*).
2. **Format Angka & Mata Uang Rapi**: Selalu pakai pemisah ribuan, 2 desimal konsisten, dan ukuran sen/desimal lebih kecil atau sedikit lebih redup (misal `$12,480.50`, `-$4.50`, `+$2,500.00` bukan `$12480.5` atau `-4.5`). Terapkan `font-variant-numeric: tabular-nums` agar daftar angka sejajar vertikal.
3. **Satu Set Ikon Seragam (Tanpa Emoji)**: Kunci ke satu famili ikon (misal Lucide, Tabler, atau Heroicons) dengan ukuran dan ketebalan *stroke* konsisten; jangan mencampur emoji sistem sebagai ikon fitur atau navigasi UI.

## Alur Kerja Implementasi

1. **Tetapkan token CSS di `:root`**: Definisikan skala spasi (`--space-1: 4px`, `--space-2: 8px`, `--space-4: 16px`, `--space-6: 24px`, `--space-8: 32px`) dan token warna (netral 60%, sekunder 30%, aksen 10%, serta token semantik terpisah `--color-error`, `--color-success`, `--color-warning`).
2. **Audit dominasi warna**: Pastikan warna aksen (10%) hanya muncul pada CTA utama, indikator aktif, dan sorotan penting.
3. **Rapikan spasi sebelum menambah dekorasi**: Samakan margin tepi, buat padding card rata 4 sisi, pisahkan grup dengan `24px` vs `8px` internal, lalu cek tinggi tombol (`48px`) dan gap antar tombol (`>= 8px`).

## Gotchas (Jebakan Umum)

- **Warna aksen 10% bocor jadi dominan**: Saat layar makin ramai, developer sering menaruh warna aksen di header, badge, ikon, sekaligus tombol. Kembalikan warna aksen hanya untuk fokus utama agar hierarki tidak runtuh.
- **Angka spacing "kira-kira" yang saling bertabrakan**: Mencampur `10px`, `14px`, `18px`, dan `22px` membuat layar terasa "aneh" walau sulit ditunjuk penyebabnya. Kunci ke skala kelipatan 8.
- **Dua tombol berdempetan tanpa jarak (`gap: 0-4px`)**: Di HP, tombol batal dan simpan yang terlalu rapat membuat user sering salah tekan. Wajib beri `gap >= 8px` dan tinggi target `44-48px`.
- **Mencampur suhu abu-abu (*warm gray* vs *cool gray*)**: Kartu berlatar krem hangat di sebelah tombol abu-abu kebiruan membuat UI terlihat "kotor" tanpa sebab yang jelas. Turunkan semua warna netral dari satu *tint* hue brand yang sama.
- **Grafik pelangi (*rainbow chart*) untuk satu metrik**: Memberi warna berbeda pada tiap hari (Sen-Min) hanya karena ingin "ramai" mengaburkan titik puncak data. Gunakan gradasi satu warna dan sorot nilai tertinggi saja.
