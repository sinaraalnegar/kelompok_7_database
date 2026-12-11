-- Pengaturan Kontrol Akses Berbasis Peran (RBAC - Least Privilege)
CREATE ROLE IF NOT EXISTS 
    'ecomaps_dba', 
    'ecomaps_web_service', 
    'ecomaps_verifikator', 
    'ecomaps_geo_analyst', 
    'ecomaps_auditor';

GRANT ALL PRIVILEGES ON madiun_ecomaps_v2.* TO 'ecomaps_dba' WITH GRANT OPTION;
GRANT SELECT, INSERT, UPDATE, DELETE ON madiun_ecomaps_v2.* TO 'ecomaps_web_service';

GRANT SELECT ON madiun_ecomaps_v2.lokasi TO 'ecomaps_verifikator';
GRANT UPDATE (status_verifikasi, status_operasional, catatan_admin, verified_by, verified_at) 
    ON madiun_ecomaps_v2.lokasi TO 'ecomaps_verifikator';
GRANT SELECT, INSERT ON madiun_ecomaps_v2.riwayat_verifikasi TO 'ecomaps_verifikator';

GRANT SELECT ON madiun_ecomaps_v2.lokasi TO 'ecomaps_geo_analyst';
GRANT SELECT ON madiun_ecomaps_v2.kategori_lokasi TO 'ecomaps_geo_analyst';
GRANT SELECT ON madiun_ecomaps_v2.tarif_lokasi TO 'ecomaps_geo_analyst';
GRANT SELECT ON madiun_ecomaps_v2.jenis_sampah TO 'ecomaps_geo_analyst';

GRANT SELECT ON madiun_ecomaps_v2.* TO 'ecomaps_auditor';
FLUSH PRIVILEGES;
