BEGIN;
INSERT INTO tabel_produk VALUES ('PRD-001', 'Mouse Wireless', 'Keyboard & Mouse', 'Logitech', '125000.0', '0');
INSERT INTO tabel_produk VALUES ('PRD-002', 'ASUS Vivobook S14', 'Laptop', 'ASUS', '13100000.0', '0');
INSERT INTO tabel_penjualan VALUES ('TRX-20261127-001', '2026-11-23', 'Riambara Nova Aulya D S', 'Tunai', '125000.0');
INSERT INTO tabel_detail_penjualan VALUES ('1', '1', '125000.0', '125000.0', 'TRX-20261127-001', 'PRD-001');
INSERT INTO tabel_snapshot_produk VALUES ('1', 'Mouse Wireless', 'Keyboard & Mouse', 'Logitech');
INSERT INTO tabel_penjualan VALUES ('TRX-20261127-002', '2026-11-27', 'Kanahya Aulya', 'Transfer Bank', '13100000.0');
INSERT INTO tabel_detail_penjualan VALUES ('2', '1', '13100000.0', '13100000.0', 'TRX-20261127-002', 'PRD-002');
INSERT INTO tabel_snapshot_produk VALUES ('2', 'ASUS Vivobook S14', 'Laptop', 'ASUS');
DO $$ BEGIN
 IF (SELECT count(*) FROM tabel_penjualan) <> 2
 OR (SELECT count(*) FROM tabel_detail_penjualan) <> 2
 OR (SELECT sum(total_harga) FROM tabel_penjualan) <> 13225000.0
 THEN RAISE EXCEPTION 'Verifikasi migrasi gagal'; END IF;
END $$;
SELECT setval(pg_get_serial_sequence('tabel_detail_penjualan','id_detail'), 2);
COMMIT;
