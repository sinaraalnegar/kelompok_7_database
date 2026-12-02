USE madiun_ecomaps_v2;

-- Membuat indeks komposit pada kolom status_verifikasi dan status_operasional
CREATE INDEX idx_lokasi_verif_ops
ON lokasi (status_verifikasi, status_operasional);
