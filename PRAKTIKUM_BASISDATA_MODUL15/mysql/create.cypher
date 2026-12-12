MERGE (l:Lokasi {lokasi_id: 999})
SET l.nama_lokasi = 'Bank Sampah Uji Demo',
    l.slug = 'bank-sampah-uji-demo',
    l.kecamatan = 'Taman',
    l.status_verifikasi = 'disetujui',
    l.status_operasional = 'buka',
    l.koordinat = point({latitude: -7.6298, longitude: 111.5239})
WITH l
MATCH (k:KategoriLokasi)
WITH l, k LIMIT 1
MERGE (l)-[:TERMASUK_KATEGORI]->(k);
