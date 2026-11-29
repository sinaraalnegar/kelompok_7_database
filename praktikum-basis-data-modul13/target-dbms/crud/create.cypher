// 1. CREATE: Menambahkan titik lokasi baru & menghubungkannya ke Mitra (:User) dan Kategori (:KategoriLokasi)
MATCH (mitra:User {id: 2})
MATCH (kat:KategoriLokasi {id: 1})
CREATE (l:Lokasi {
  id: 99,
  nama_lokasi: "Bank Sampah Uji Coba Madiun",
  slug: "bank-sampah-uji-coba-madiun",
  deskripsi: "Titik uji coba operasi CRUD pada Neo4j.",
  alamat: "Jl. Perintis Kemerdekaan No. 10, Madiun",
  kecamatan: "Taman",
  latitude: -7.63000000,
  longitude: 111.52000000,
  koordinat: point({latitude: -7.63000000, longitude: 111.52000000}),
  status_verifikasi: "disetujui",
  status_operasional: "buka",
  rating_rata_rata: 0.0,
  total_ulasan: 0
})
MERGE (mitra)-[:MENGELOLA]->(l)
MERGE (l)-[:TERMASUK_KATEGORI]->(kat)
RETURN l.id AS id_lokasi, l.nama_lokasi, l.status_verifikasi;
