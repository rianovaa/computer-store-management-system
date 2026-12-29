# TechStore
Status: desktop lolos javac di Linux. Backend BELUM di-build. Belum ada uji end-to-end.

## Aplikasi Windows (.exe)
Tanpa instal apa pun: unggah folder ini ke repositori GitHub (termasuk .github), buka Actions > build > Run workflow, unduh TechStore-windows, jalankan TechStore\TechStore.exe.
Alternatif: pasang JDK 17 + Maven, klik build-windows.bat.

## Database (cloud PostgreSQL, mis. layanan terkelola)
    psql "<URL-database>" -v ON_ERROR_STOP=1 -f database/schema.sql -f database/data.sql
Jalankan sekali, pada database kosong. Stok awal 0: isi dari hitung fisik lewat menu Produk & Stok.

## Backend
Deploy folder backend (Dockerfile) ke hosting ber-HTTPS. Variabel:
DB_URL=jdbc:postgresql://HOST:5432/DB?sslmode=require, DB_USER, DB_PASSWORD, ADMIN_PASSWORD (min. 10 karakter).
Login pertama: username admin. Hapus ADMIN_PASSWORD setelahnya.

## Pemakaian
Isi alamat https server, login. Beberapa komputer memakai alamat yang sama. Data diperbarui saat halaman dibuka ulang.

## Backup / restore
    pg_dump -Fc "<URL>" -f techstore.dump
    pg_restore -d "<URL-kosong>" techstore.dump

## API (Basic Auth)
GET /api/me, /api/produk, /api/penjualan, /api/penjualan/{kode}; POST /api/penjualan
Admin: POST /api/produk, /api/penjualan/{kode}/void, /api/pengguna; GET /api/ringkasan

## Belum ada
Grafik dan produk terlaris, edit transaksi, filter kategori/merek, pagination, animasi, ikon, nonaktifkan pengguna, audit log, token sesi (kini Basic Auth lewat HTTPS), installer MSI, tes otomatis.
