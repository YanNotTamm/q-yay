---
name: lean-engineering-workflow
description: Enforce disciplined, anti-slop, secure software engineering habits for AI coding agents: clarify requirements before coding, apply Laziness Protocol (smallest diff, bias toward deletion, native-first), strip redundant restating comments (Comment Sicko), prove features work with real execution instead of just compiling (Prove It Works), run VibeSec security checks, support concise token-efficient mode, and write HANDOFF.md. Use whenever starting a non-trivial feature, eliminating AI code slop, refactoring, auditing security, or testing flows.
---

# Lean Engineering Workflow (Anti-Bloat & Vibe Coding Discipline)

Prevent AI coding agents from jumping straight into bloated, insecure, untested code from a one-sentence prompt by enforcing seven high-leverage engineering habits in one lightweight skill.

## Kapan Digunakan

- Saat memulai proyek baru atau fitur besar/multi-file (bukan perubahan 1 baris yang sepele).
- Saat user meminta klarifikasi desain ("grill me"), menghindari over-engineering, menguji UI frontend di browser nyata, audit keamanan cepat (*VibeSec*), mode jawaban ringkas hemat token, atau merangkum pekerjaan ke `HANDOFF.md` antar sesi.
- Saat menulis microcopy UI, README, atau dokumentasi agar bebas dari gaya bahasa kaku khas AI (*AI slop*).

## 7 Pilar Disiplin Kerja

1. **Grill Before Build (Klarifikasi Sebelum Coding)** - terinspirasi `mattpocock/skills` (`grill-me`):
   - Untuk permintaan fitur besar yang masih kabur, ajukan 3-5 pertanyaan tajam terlebih dahulu (siapa peran user, apakah login wajib, edge case utama, dan batasan data) sebelum menulis kode arsitektur.
2. **Laziness Protocol, Native-First & Comment Sicko (Anti Kode Slop)** - terinspirasi `pstack` (Lauren Tan) & `DietrichGebert/ponytail`:
   - **Bias toward deletion**: Buat perubahan (*diff*) sekecil mungkin yang memecahkan masalah; lebih pilih menghapus kode daripada menambah abstraksi baru.
   - **Native-First**: Utamakan fitur bawaan HTML/CSS/browser/standard library daripada ratusan baris komponen kustom (misal `<input type="date" />` 1 baris daripada `DatePicker.tsx` 335 baris).
   - **Guard Clauses (Early Return, Anti Nested `if/else`)**: Balik kondisi tidak valid dan langsung `return` di baris atas fungsi (`if (!user.isLoggedIn) return ...; if (!cart.items.length) return ...;`), lalu hapus semua blok `else` yang tidak perlu agar *happy path* berdiri lurus di baris paling bawah tanpa indentasi bersarang.
   - **Comment Sicko**: Hapus semua komentar sampah yang sekadar menceritakan ulang isi kode (misal `// increment counter`). Simpan komentar *hanya* untuk menjelaskan **mengapa** (*why*), *workaround*, atau batasan eksternal yang tidak terlihat dari kode.
3. **Structured Delivery untuk Fitur Besar** - terinspirasi `obra/superpowers`:
   - Jalankan alur berurutan: **Brainstorm -> Plan -> Tulis Test (TDD) -> Implementasi -> Self-Review** agar perubahan besar tetap terkendali dan minim regresi.
4. **Prove It Works (Bukti Eksekusi Nyata, Bukan Sekadar Compile)** - terinspirasi `pstack` (*Prove It Works*), `playwright-mcp`, `agent-browser`, & `lackeyjb/playwright-skill`:
   - **Dilarang mengklaim "beres" hanya karena lolos *compile* atau *lint***. Jalankan fiturnya secara nyata (tes unit/integrasi, eksekusi skrip/API, atau klik alur kritis frontend di browser), verifikasi output serta **Console/Network errors**, dan tunjukkan bukti hasil kerja aktual sebelum selesai.
5. **VibeSec Security Gate (Audit Keamanan Sebelum Ship)** - terinspirasi `BehiSecc/VibeSec-Skill`:
   - Sebelum menyatakan fitur selesai atau launch, jalankan checklist penuh pada skill **`vibe-coding-security-guard`** (10 pilar AppSec: `.env`, Auth, RLS, HTTPS, Rate Limit, CORS, Parameterized SQL, 2FA, Backup/Restore, serta 4 pagar anti *indirect prompt injection* saat membuka repo asing).
6. **Session Continuity & Anti-Slop Filter (`antislop + DESIGN.md`)** - terinspirasi `handoff`, `claude-mem`, `humanizer`, & `miqdadbadjuber/anti-slop`:
   - Di akhir sesi kerja panjang, buat `HANDOFF.md` (status selesai, file diubah, keputusan teknis, blocker, langkah berikutnya) agar tidak mengulang dari nol.
   - **Buang AI Slop (Filter)**: Hapus headline/label heboh (*"NEXT-GEN AI 2.0"*, *"Supercharge Your Workflow With Revolutionary..."*), angka statistik ngarang (misal `0.0001ms`), emoji berlebihan pada teks pengumuman/UI, dan template UI generik.
   - **Pasangkan dengan `DESIGN.md`**: Ingat bahwa *anti-slop* hanya filter untuk membuang yang jelek, bukan pengganti arah desain. Tentukan karakter gaya, palet, tipografi, dan tone di `DESIGN.md` agar hasil punya identitas nyata (`antislop + DESIGN.md = karakter`).
7. **Token-Efficient Output & Skill Hygiene** - terinspirasi `JuliusBrussee/caveman` & aturan keamanan komunitas:
   - Saat user meminta mode ringkas/hemat token, sampaikan isi teknis lengkap dengan kalimat super padat tanpa basa-basi (tanpa mengurangi akurasi kode).
   - Pasang **maksimal 1 skill per kategori** agar tidak tumpang tindih, dan **wajib baca isi `SKILL.md` secara penuh sebelum meng-install skill komunitas** guna mencegah *prompt injection* atau perintah berbahaya.

### Ringkasan Pragmatis 5 Prinsip S.O.L.I.D. (Untuk Modul Bisnis & Integrasi)

*"Kode rapi bukan soal pendek, tapi aman diubah tanpa efek domino bug."* Terapkan pada modul bisnis inti (jangan dipaksakan secara berlebihan pada skrip kecil 1 file):

- **S (Single Responsibility)**: Satu class/modul, satu tugas fokus dan satu alasan berubah (hindari class "All-in-1" atau *Fat Controller* / controller kegemukan seperti menumpuk `validasi()` dan `hitungDiskon()` di dalam satu `OrderController`; pisahkan ke FormRequest/Validator dan Service/Action class).
- **O (Open-Closed)**: Bisa menambah tipe/varian baru (misal `KamarVilla` baru) tanpa membedah kode inti yang sudah stabil.
- **L (Liskov Substitution)**: Implementasi anak harus bisa menggantikan induk tanpa merusak perilaku pemanggil.
- **I (Interface Segregation)**: Pecah kontrak/interface gemuk menjadi kecil-kecil agar tidak ada method kosong terpaksa diimplementasi.
- **D (Dependency Inversion)**: Modul bisnis (misal `BookingService`) dan vendor teknis (`Midtrans`, `QRIS`) sama-sama bergantung pada abstraksi (`PaymentGateway`) agar ganti vendor tinggal "tukar colokan".

## Gotchas (Jebakan Umum)

- **Memasang terlalu banyak skill eksternal sekaligus**: Membuat konteks penuh, agent lambat, dan aturan saling tabrak. Gunakan prinsip **1 skill per kategori** dan aktifkan hanya yang relevan dengan proyek berjalan.
- **Install skill komunitas tanpa membaca `SKILL.md`**: Skill pihak ketiga bisa menyisipkan instruksi eksfiltrasi data atau perintah shell destruktif. Selalu audit `SKILL.md` dan skrip di dalamnya sebelum dipasang.
- **Over-grilling untuk tugas kecil**: Jangan mewawancarai user 5 pertanyaan kalau permintaannya jelas dan kecil (misal: "ubah warna tombol jadi biru"). Langsung kerjakan.
- **Menganggap "berhasil compile = selesai"**: Kode bisa terkompilasi rapi tetapi gagal saat runtime atau tidak memenuhi perilaku yang diminta. Wajib jalankan dan verifikasi hasilnya.
- **Komentar slop yang mengulang kode**: Komentar seperti `// set loading to true` hanya menambah noise dan cepat basi saat kode diubah. Gunakan penamaan variabel/fungsi yang jelas dan hapus komentar redundan.
- **Mengabaikan Console Error saat tes UI**: Tampilan visual terlihat rapi belum tentu fungsinya jalan (misal `TypeError: pay is not a function` saat tombol diklik). Selalu cek console & interaksi nyata.
- **Keamanan cuma di frontend**: Menonaktifkan tombol atau menyembunyikan menu di React/HTML bukan pengamanan. Setiap endpoint mutasi wajib memverifikasi sesi & hak akses di server.
