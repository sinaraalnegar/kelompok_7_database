// Workload Query 1: Menelusuri lokasi terverifikasi & buka berdasarkan kategori dan kecamatan
MATCH (mitra:User)-[:MENGELOLA]->(l:Lokasi)-[:TERMASUK_KATEGORI]->(k:KategoriLokasi)
WHERE l.status_verifikasi = "disetujui"
  AND l.status_operasional = "buka"
  AND k.nama_kategori = "Bank Sampah"
RETURN l.id AS id_lokasi,
       l.nama_lokasi AS nama_lokasi,
       l.kecamatan AS kecamatan,
       k.nama_kategori AS kategori,
       mitra.nama AS pengelola,
       l.koordinat AS koordinat
ORDER BY l.nama_lokasi ASC;
