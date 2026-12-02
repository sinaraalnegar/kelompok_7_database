USE madiun_ecomaps_v2;

-- Query sebelum optimisasi
SELECT *
FROM tarif_lokasi tl
JOIN lokasi l ON tl.lokasi_id = l.id
JOIN jenis_sampah js ON tl.jenis_sampah_id = js.id
WHERE l.status_verifikasi = 'disetujui'
  AND l.status_operasional = 'buka'
  AND tl.is_tersedia = 1;

-- Analisis EXPLAIN sebelum optimisasi
EXPLAIN
SELECT *
FROM tarif_lokasi tl
JOIN lokasi l ON tl.lokasi_id = l.id
JOIN jenis_sampah js ON tl.jenis_sampah_id = js.id
WHERE l.status_verifikasi = 'disetujui'
  AND l.status_operasional = 'buka'
  AND tl.is_tersedia = 1;
