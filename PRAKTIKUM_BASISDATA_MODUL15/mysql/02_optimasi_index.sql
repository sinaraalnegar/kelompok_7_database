-- Optimasi Indeks Madiun ECO-MAPS (Modul 13 & 14)
USE madiun_ecomaps_v2;

CREATE INDEX idx_lokasi_verif_ops ON lokasi (status_verifikasi, status_operasional);
CREATE INDEX idx_lokasi_kec_verif ON lokasi (kecamatan, status_verifikasi);
CREATE INDEX idx_ulasan_tampil ON ulasan_lokasi (lokasi_id, is_disembunyikan, created_at);
CREATE INDEX idx_tarif_aktif ON tarif_lokasi (lokasi_id, is_tersedia);  
