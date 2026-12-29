CREATE TABLE tabel_produk (
  kode_produk TEXT PRIMARY KEY,
  nama_produk TEXT NOT NULL, kategori_produk TEXT NOT NULL, merek_produk TEXT NOT NULL,
  harga_produk NUMERIC(15,2) NOT NULL CHECK (harga_produk > 0),
  stok_produk INTEGER NOT NULL CHECK (stok_produk >= 0));
CREATE TABLE tabel_penjualan (
  kode_penjualan TEXT PRIMARY KEY, tanggal_penjualan DATE NOT NULL,
  nama_pelanggan TEXT NOT NULL, metode_pembayaran TEXT NOT NULL,
  total_harga NUMERIC(15,2) NOT NULL CHECK (total_harga >= 0));
CREATE TABLE tabel_detail_penjualan (
  id_detail BIGSERIAL PRIMARY KEY,
  jumlah_pembelian INTEGER NOT NULL CHECK (jumlah_pembelian > 0),
  harga_satuan NUMERIC(15,2) NOT NULL, subtotal NUMERIC(15,2) NOT NULL,
  kode_penjualan TEXT NOT NULL REFERENCES tabel_penjualan,
  kode_produk TEXT NOT NULL REFERENCES tabel_produk);
CREATE TABLE tabel_snapshot_produk (
  id_detail BIGINT PRIMARY KEY REFERENCES tabel_detail_penjualan,
  nama_produk TEXT, kategori_produk TEXT, merek_produk TEXT);
CREATE TABLE tabel_pengguna (
  username TEXT PRIMARY KEY, password_hash TEXT NOT NULL,
  role TEXT NOT NULL CHECK (role IN ('ADMIN','KASIR')), aktif BOOLEAN NOT NULL DEFAULT TRUE);
-- PRIMARY KEY mencegah VOID ganda
CREATE TABLE tabel_pembatalan (
  kode_penjualan TEXT PRIMARY KEY REFERENCES tabel_penjualan,
  waktu TIMESTAMPTZ NOT NULL DEFAULT now(),
  username TEXT NOT NULL REFERENCES tabel_pengguna, alasan TEXT);
