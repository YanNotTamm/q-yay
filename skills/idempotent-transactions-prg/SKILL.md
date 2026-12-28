---
name: idempotent-transactions-prg
description: Prevent duplicate orders, double charges, and browser form-resubmission bugs on payment, checkout, transfer, and order-creation flows using three defense layers: Idempotency Keys on the server, HTTP 303 See Other Post-Redirect-Get (PRG), and frontend submit locking. Use whenever building payment endpoints, checkout buttons, wallet transfers, booking submissions, or retryable mutation APIs.
---

# Idempotent Transactions & PRG (Anti-Double-Charge)

Never blame the user for clicking "Pay" twice on a slow network or pressing Back/Refresh after checkout. Guarantee that repeating the same mutation request produces the exact same outcome without charging or creating duplicate records.

## Kapan Digunakan

- Setiap kali membangun endpoint **pembayaran, transfer saldo, pembuatan pesanan (checkout), booking, atau mutasi finansial/stok**.
- Saat memperbaiki bug pesanan dobel akibat koneksi lemot, *auto-retry* jaringan, tab dobel, atau pengguna menekan tombol `Back`/`Refresh` browser.

## 3 Lapis Pertahanan Wajib

| Lapis | Mekanisme | Peran | Standar Implementasi |
| :--- | :--- | :--- | :--- |
| **1 (UX Guard)** | **Kunci Tombol di Frontend** | Pembantu (*bukan* pengaman utama) | Nonaktifkan tombol (`disabled`) + tampilkan state loading segera setelah klik pertama agar mencegah klik beruntun tak disengaja |
| **2 (Web Form Guard)** | **PRG (`HTTP 303 See Other`)** | Mencegah *form resubmit* saat `Refresh` / `Back` | **Jangan pernah** merender halaman sukses langsung dari respons `POST`. Balas `POST` sukses dengan **`303 See Other`** ke URL hasil `GET /orders/:id` sehingga `Refresh` hanya mengulang `GET` |
| **3 (Server Truth)** | **Idempotency Key** | Pengaman utama lintas retry, tab dobel, & aplikasi mobile | Klien menghasilkan UUID unik (`Idempotency-Key` header/field) **per sesi transaksi** dan memakai ulang key yang sama saat retry. Server mengecek key secara atomik (indeks `UNIQUE` di DB atau lock Redis) sebelum memproses; jika key sudah ada, langsung kembalikan hasil transaksi awal tanpa memproses ulang |

## Alur Server Idempotent Standar

1. Terima `Idempotency-Key` dari klien (wajib ada pada endpoint mutasi kritikal).
2. Periksa tabel/store idempotensi secara atomik (`INSERT ... ON CONFLICT DO NOTHING` atau `SET NX` di Redis):
   - Jika key berstatus **`COMPLETED`**: langsung kembalikan status HTTP dan payload hasil transaksi sebelumnya.
   - Jika key berstatus **`IN_PROGRESS`**: kembalikan `409 Conflict` / `Retry-After` agar tidak terjadi eksekusi paralel (*race condition*).
   - Jika key baru: tandai `IN_PROGRESS`, jalankan transaksi dalam database transaction, simpan hasil dengan status `COMPLETED`, lalu kembalikan respons (atau `303 See Other` untuk form web).
3. Validasi bahwa payload request dengan `Idempotency-Key` yang sama cocok (tolak dengan `422` jika key lama dipakai untuk nominal/tujuan berbeda).

## Gotchas (Jebakan Umum)

- **Mengandalkan `disabled` tombol frontend saja**: Koneksi putus di tengah jalan, *auto-retry* HTTP client, atau dua tab terbuka tetap mengirim dua `POST` ke server. Pengaman sejati wajib di server lewat **Idempotency Key**.
- **Membuat UUID baru di dalam fungsi `onClick`**: Jika setiap klik atau retry menghasilkan UUID baru, server menganggapnya dua transaksi berbeda. Buat `idempotencyKey` sekali saat layar checkout/form dibuka (atau saat keranjang berubah), lalu pakai ulang key yang sama selama percobaan submit tersebut.
- **Memakai `302` alih-alih `303 See Other` atau merender HTML langsung dari `POST`**: Merender halaman sukses langsung dari `POST` membuat tombol `Refresh` memunculkan ulang dialog resubmit dan memotong saldo kedua kalinya. Gunakan **`303 See Other`** ke halaman `GET`.
- **Menyimpan kunci idempotensi tanpa masa simpan/cleanup**: Tetapkan retensi yang wajar (misal 24 jam - 7 hari untuk transaksi pembayaran) agar tabel idempotensi tidak membengkak tak terbatas.
