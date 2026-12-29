#!/usr/bin/env python3
"""Pakai: python migrasi.py db_penjualan.db > data.sql  (SQLite hanya dibaca)"""
import sqlite3, sys
db = sqlite3.connect(f"file:{sys.argv[1]}?mode=ro", uri=True)
db.row_factory = sqlite3.Row
rows = db.execute("SELECT * FROM penjualan ORDER BY tanggal_penjualan, kode_penjualan").fetchall()
def q(v): return "NULL" if v is None else "'" + str(v).replace("'", "''") + "'"
def ins(t, *v): print(f"INSERT INTO {t} VALUES ({', '.join(map(q, v))});")
key = lambda r: (r["nama_produk"], r["kategori_produk"], r["merek_produk"])
produk = {}
for r in rows:  # harga master = harga transaksi terbaru
    kode = produk.get(key(r), (f"PRD-{len(produk)+1:03d}",))[0]
    produk[key(r)] = (kode, r["harga_produk"])
print("BEGIN;")
for k, (kode, harga) in produk.items():
    ins("tabel_produk", kode, *k, harga, 0)  # stok 0: belum ada data
for i, r in enumerate(rows, 1):
    k = r["kode_penjualan"]
    ins("tabel_penjualan", k, r["tanggal_penjualan"], r["nama_pelanggan"], r["metode_pembayaran"], r["total_harga"])
    ins("tabel_detail_penjualan", i, r["jumlah_pembelian"], r["harga_produk"], r["total_harga"], k, produk[key(r)][0])
    ins("tabel_snapshot_produk", i, *key(r))
total = sum(r["total_harga"] for r in rows)
print(f"""DO $$ BEGIN
 IF (SELECT count(*) FROM tabel_penjualan) <> {len(rows)}
 OR (SELECT count(*) FROM tabel_detail_penjualan) <> {len(rows)}
 OR (SELECT sum(total_harga) FROM tabel_penjualan) <> {total}
 THEN RAISE EXCEPTION 'Verifikasi migrasi gagal'; END IF;
END $$;
SELECT setval(pg_get_serial_sequence('tabel_detail_penjualan','id_detail'), {max(len(rows),1)});
COMMIT;""")
