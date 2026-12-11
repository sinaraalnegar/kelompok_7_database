START TRANSACTION;

-- Operasi 1: Perbarui status verifikasi & operasional lokasi id = 2
UPDATE lokasi 
SET status_verifikasi = 'disetujui', 
    status_operasional = 'buka', 
    catatan_admin = 'Terverifikasi lapangan oleh tim Madiun ECO-MAPS',
    verified_by = 1, 
    verified_at = NOW() 
WHERE id = 2;

-- Operasi 2: Catat jejak audit ke tabel riwayat_verifikasi
INSERT INTO riwayat_verifikasi (id, lokasi_id, admin_id, status_sebelumnya, status_baru, catatan, created_at)
VALUES (5, 2, 1, 'pending', 'disetujui', 'Terverifikasi lapangan oleh tim Madiun ECO-MAPS', NOW());

COMMIT;
