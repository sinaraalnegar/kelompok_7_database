MATCH (l:Lokasi {lokasi_id: 999})-[:TERMASUK_KATEGORI]->(k:KategoriLokasi)
RETURN l.lokasi_id AS id,
       l.nama_lokasi AS nama,
       l.kecamatan AS kecamatan,
       l.status_operasional AS status,
       k.nama_kategori AS kategori;
