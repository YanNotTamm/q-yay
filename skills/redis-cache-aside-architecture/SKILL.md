---
name: redis-cache-aside-architecture
description: Design and implement Redis caching using the Cache-Aside pattern to speed up read-heavy APIs and reduce database load while preserving data consistency and resilience. Use whenever the user asks to speed up slow database queries, add Redis caching, design a cache-aside flow, configure TTL/invalidation, or prevent cache stampedes and Redis downtime outages.
---

# Redis Cache-Aside Architecture (Gudang vs Meja Kerja)

Treat the primary database as permanent disk storage (*gudang*, ~200 ms) and Redis as fast in-memory RAM cache (*meja kerja*, ~2 ms) that complements (never replaces) the database on read-heavy workloads.

## Kapan Digunakan

- Endpoint atau query baca (*read-heavy*) sering dipanggil berulang untuk data yang sama (katalog produk, profil publik, konfigurasi, hasil agregasi dashboard, sesi, atau *rate limit*).
- Database utama mulai terbebani oleh query berulang yang bisa dijawab dari RAM dalam hitungan milidetik.
- Jangan pasang Redis dulu jika dataset masih sangat kecil, query sudah < 20 ms dengan indeks database yang benar, atau data selalu berubah di setiap bacaan (*write-heavy* tanpa pengulangan baca).

## Alur Cache-Aside Standar

1. **Cek Redis terlebih dahulu (`GET key`)**:
   - **Cache Hit**: Data ditemukan di RAM -> langsung kembalikan ke user tanpa menyentuh database utama (*DB idle*).
   - **Cache Miss**: Data belum ada atau sudah kedaluwarsa -> lanjut ke langkah 2.
2. **Query Database Utama**: Ambil data otoritatif dari PostgreSQL/MySQL/MongoDB.
3. **Simpan ke Redis dengan TTL wajib (`SET key value EX <detik>`)**: Tulis hasil ke Redis lengkap dengan batas kedaluwarsa (*Time-To-Live*) + sedikit acakan (*jitter*) sebelum mengembalikannya ke user.
4. **Invalidasi saat Data Berubah (Write Path)**: Setiap kali terjadi `UPDATE` atau `DELETE` di database, hapus (`DEL key`) atau perbarui key terkait di Redis agar user tidak menerima data basi (*stale*).

## Gotchas (Jebakan Produksi Umum)

- **Menganggap Redis sebagai pengganti database utama**: Redis bersifat *in-memory* (volatil jika tanpa konfigurasi persistensi/replikasi khusus). Sumber kebenaran permanen tetap di database utama.
- **Menyimpan cache tanpa TTL**: RAM Redis akan penuh perlahan hingga memicu *Out-Of-Memory (OOM)* atau eviksi tak terduga. Setiap key cache wajib punya TTL eksplisit sesuai toleransi kesegaran data (misal 60 detik - 15 menit).
- **Aplikasi ikut mati saat Redis down (*Single Point of Failure*)**: Bungkus panggilan Redis dalam `try/catch` dengan timeout pendek (misal 100-300 ms). Jika Redis gagal dijangkau, log peringatan dan lakukan *graceful fallback* langsung ke database.
- **Cache Stampede pada key populer**: Saat satu key populer kedaluwarsa dan 100 request datang bersamaan, semuanya menghantam DB sekaligus. Cegah dengan menambahkan *TTL jitter* (acak +/- 10-20%) atau *singleflight / distributed lock* saat mengisi ulang cache.
- **Key tidak terstruktur (*key collision*)**: Gunakan konvensi namespace yang jelas dan deterministik, misal `app:v1:product:{id}` atau `tenant:{tid}:menu:list`, agar mudah diinvalidasi dan dibersihkan saat skema data berubah.
