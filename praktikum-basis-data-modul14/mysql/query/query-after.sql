USE madiun_ecomaps_v2;

-- Query setelah optimisasi (pemilihan kolom spesifik & agregasi)
SELECT
    l.id AS lokasi_id,
    l.nama_lokasi,
    js.kelompok,
    COUNT(tl.id) AS jumlah_item_tarif,
    ROUND(AVG(tl.harga_beli), 2) AS rata_rata_harga_beli
FROM tarif_lokasi tl
JOIN lokasi l ON tl.lokasi_id = l.id
JOIN jenis_sampah js ON tl.jenis_sampah_id = js.id
WHERE l.status_verifikasi = 'disetujui'
  AND l.status_operasional = 'buka'
  AND tl.is_tersedia = 1
GROUP BY l.id, l.nama_lokasi, js.kelompok
ORDER BY l.id, js.kelompok;

-- Analisis EXPLAIN setelah optimisasi
EXPLAIN
SELECT
    l.id AS lokasi_id,
    l.nama_lokasi,
    js.kelompok,
    COUNT(tl.id) AS jumlah_item_tarif,
    ROUND(AVG(tl.harga_beli), 2) AS rata_rata_harga_beli
FROM tarif_lokasi tl
JOIN lokasi l ON tl.lokasi_id = l.id
JOIN jenis_sampah js ON tl.jenis_sampah_id = js.id
WHERE l.status_verifikasi = 'disetujui'
  AND l.status_operasional = 'buka'
  AND tl.is_tersedia = 1
GROUP BY l.id, l.nama_lokasi, js.kelompok
ORDER BY l.id, js.kelompok;
