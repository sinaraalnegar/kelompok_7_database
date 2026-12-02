USE madiun_ecomaps_v2;

-- 1. Transaksi berhasil (UPDATE + COMMIT)
START TRANSACTION;
UPDATE tarif_lokasi
SET harga_beli = 2000.00
WHERE id = 3;
SELECT id, lokasi_id, jenis_sampah_id, harga_beli FROM tarif_lokasi WHERE id = 3;
COMMIT;
SELECT id, lokasi_id, jenis_sampah_id, harga_beli FROM tarif_lokasi WHERE id = 3;

-- 2. Transaksi dibatalkan (UPDATE + ROLLBACK)
START TRANSACTION;
UPDATE tarif_lokasi
SET harga_beli = 99999.00
WHERE id = 3;
SELECT id, lokasi_id, jenis_sampah_id, harga_beli FROM tarif_lokasi WHERE id = 3;
ROLLBACK;
SELECT id, lokasi_id, jenis_sampah_id, harga_beli FROM tarif_lokasi WHERE id = 3;

-- 3. Beberapa operasi dalam satu transaksi + COMMIT
START TRANSACTION;
UPDATE tarif_lokasi
SET harga_beli = 1800.00
WHERE id = 3;
UPDATE tarif_lokasi
SET syarat_kondisi = 'Kardus kering, dilipat rapi, dan bebas minyak'
WHERE id = 3;
SELECT id, harga_beli, syarat_kondisi FROM tarif_lokasi WHERE id = 3;
COMMIT;
SELECT id, harga_beli, syarat_kondisi FROM tarif_lokasi WHERE id = 3;
