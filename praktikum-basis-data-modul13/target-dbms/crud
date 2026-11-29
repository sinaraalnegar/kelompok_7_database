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

// 2. READ: Membaca & mencari data lokasi berstatus disetujui
MATCH (l:Lokasi)-[:TERMASUK_KATEGORI]->(k:KategoriLokasi)
WHERE l.status_verifikasi = "disetujui"
RETURN l.id AS id_lokasi,
       l.nama_lokasi AS nama_lokasi,
       l.kecamatan AS kecamatan,
       k.nama_kategori AS kategori,
       l.status_operasional AS status_operasional
ORDER BY l.id;

// 3. UPDATE: Memperbarui properti node :Lokasi (misalnya status operasional & rating)
MATCH (l:Lokasi {id: 99})
SET l.status_operasional = "tutup",
    l.rating_rata_rata = 4.8,
    l.total_ulasan = 5
RETURN l.id AS id_lokasi, l.nama_lokasi, l.status_operasional, l.rating_rata_rata, l.total_ulasan;

// 4. DELETE: Menghapus node :Lokasi beserta relasi yang melekat (DETACH DELETE)
MATCH (l:Lokasi {id: 99})
DETACH DELETE l;
