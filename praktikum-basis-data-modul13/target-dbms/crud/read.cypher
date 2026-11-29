// 2. READ: Membaca & mencari data lokasi berstatus disetujui
MATCH (l:Lokasi)-[:TERMASUK_KATEGORI]->(k:KategoriLokasi)
WHERE l.status_verifikasi = "disetujui"
RETURN l.id AS id_lokasi,
       l.nama_lokasi AS nama_lokasi,
       l.kecamatan AS kecamatan,
       k.nama_kategori AS kategori,
       l.status_operasional AS status_operasional
ORDER BY l.id;

