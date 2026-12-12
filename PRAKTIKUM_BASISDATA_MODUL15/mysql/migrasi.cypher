// 1) Migrasi Node :User dari users.csv
WITH [
  {
    id: 1,
    nama: "Admin EcoMaps Madiun",
    email: "admin@ecomaps.id",
    password: "$2y$12$0EQs3qU2YA.1JA/rzWECBO6.mxJ4Wj.7y/2A51fBTH/6sNRNoCwx2",
    no_hp: "081234560001",
    role: "admin",
    avatar: null,
    is_active: true,
    created_at: "2026-11-24 22:16:21",
    updated_at: "2026-11-24 17:11:46"
  },
  {
    id: 2,
    nama: "Budi Santoso (Mitra Bank Sampah)",
    email: "budi.mitra@ecomaps.id",
    password: "$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi",
    no_hp: "081234560002",
    role: "mitra",
    avatar: null,
    is_active: true,
    created_at: "2026-11-24 22:16:21",
    updated_at: "2026-11-24 22:16:21"
  },
  {
    id: 3,
    nama: "Siti Rahmawati (Mitra Zero-Waste)",
    email: "siti.mitra@ecomaps.id",
    password: "$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi",
    no_hp: "081234560003",
    role: "mitra",
    avatar: null,
    is_active: true,
    created_at: "2026-11-24 22:16:21",
    updated_at: "2026-11-24 22:16:21"
  },
  {
    id: 4,
    nama: "Andi Pratama",
    email: "andi.warga@ecomaps.id",
    password: "$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi",
    no_hp: "081234560004",
    role: "warga",
    avatar: null,
    is_active: true,
    created_at: "2026-11-24 22:16:21",
    updated_at: "2026-11-24 22:16:21"
  },
  {
    id: 5,
    nama: "Nadia Putri",
    email: "nadia.warga@ecomaps.id",
    password: "$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi",
    no_hp: "081234560005",
    role: "warga",
    avatar: null,
    is_active: true,
    created_at: "2026-11-24 22:16:21",
    updated_at: "2026-11-24 22:16:21"
  }
] AS usersList
UNWIND usersList AS u
MERGE (usr:User {id: u.id})
SET usr.nama = u.nama,
    usr.email = u.email,
    usr.password = u.password,
    usr.no_hp = u.no_hp,
    usr.role = u.role,
    usr.avatar = u.avatar,
    usr.is_active = u.is_active,
    usr.created_at = datetime(replace(u.created_at, ' ', 'T') + '+07:00'),
    usr.updated_at = datetime(replace(u.updated_at, ' ', 'T') + '+07:00')

// 2) Migrasi Node :KategoriLokasi dari kategori_lokasi.csv
WITH count(usr) AS total_users
WITH total_users, [
  {
    id: 1,
    nama_kategori: "Bank Sampah",
    slug: "bank-sampah",
    ikon_marker: "marker-recycle-green",
    deskripsi: "Unit penimbangan dan tabungan sampah anorganik terpilah dari rumah tangga.",
    created_at: "2026-11-24 22:16:21",
    updated_at: "2026-11-24 22:16:21"
  },
  {
    id: 2,
    nama_kategori: "Kafe & Toko Zero-Waste",
    slug: "zero-waste-store",
    ikon_marker: "marker-leaf-emerald",
    deskripsi: "Kedai atau toko curah yang mendukung penggunaan wadah guna ulang dan diskon tumbler.",
    created_at: "2026-11-24 22:16:21",
    updated_at: "2026-11-24 22:16:21"
  },
  {
    id: 3,
    nama_kategori: "Thrift Shop & Preloved",
    slug: "thrift-shop",
    ikon_marker: "marker-hanger-amber",
    deskripsi: "Toko pakaian dan barang bekas layak pakai untuk mendukung fesyen berkelanjutan.",
    created_at: "2026-11-24 22:16:21",
    updated_at: "2026-11-24 22:16:21"
  },
  {
    id: 4,
    nama_kategori: "Drop Box E-Waste & Jelantah",
    slug: "drop-box-ewaste",
    ikon_marker: "marker-bolt-blue",
    deskripsi: "Titik pengumpulan khusus minyak jelantah dan limbah elektronik kecil.",
    created_at: "2026-11-24 22:16:21",
    updated_at: "2026-11-24 22:16:21"
  }
] AS kategoriList
UNWIND kategoriList AS k
MERGE (kat:KategoriLokasi {id: k.id})
SET kat.nama_kategori = k.nama_kategori,
    kat.slug = k.slug,
    kat.ikon_marker = k.ikon_marker,
    kat.deskripsi = k.deskripsi,
    kat.created_at = datetime(replace(k.created_at, ' ', 'T') + '+07:00'),
    kat.updated_at = datetime(replace(k.updated_at, ' ', 'T') + '+07:00')

// 3) Migrasi Node :Lokasi dari lokasi.csv & Relasi ke :User dan :KategoriLokasi
WITH total_users, count(kat) AS total_kategori
WITH total_users, total_kategori, [
  {
    id: 1,
    mitra_id: 2,
    kategori_id: 1,
    nama_lokasi: "Bank Sampah Melati Taman",
    slug: "bank-sampah-melati-taman",
    deskripsi: "Menerima setoran sampah plastik, kardus, kertas, dan kaleng logam dengan sistem buku tabungan maupun tunai langsung.",
    alamat: "Jl. Salak No. 42, Kel. Taman",
    kecamatan: "Taman",
    latitude: -7.63842000,
    longitude: 111.52415000,
    jam_operasional: '{"senin":"08:00-15:00","selasa":"08:00-15:00","rabu":"08:00-15:00","kamis":"08:00-15:00","jumat":"08:00-11:30","sabtu":"08:00-14:00","minggu":"Tutup"}',
    kontak_wa: "6281234560002",
    status_verifikasi: "disetujui",
    status_operasional: "buka",
    catatan_admin: "Lokasi dan dokumentasi foto terverifikasi.",
    verified_by: 1,
    verified_at: "2026-11-20 09:30:00",
    rating_rata_rata: 4.50,
    total_ulasan: 2,
    created_at: "2026-11-24 22:16:21",
    updated_at: "2026-11-24 22:16:21"
  },
  {
    id: 2,
    mitra_id: 3,
    kategori_id: 2,
    nama_lokasi: "Kedai Kopi Tumbler Pahlawan",
    slug: "kedai-kopi-tumbler-pahlawan",
    deskripsi: "Kedai kopi lokal bebas sedotan plastik sekali pakai dengan potongan harga khusus bagi pelanggan yang membawa tumbler pribadi.",
    alamat: "Jl. Pahlawan No. 88, Kel. Pangongangan",
    kecamatan: "Kartoharjo",
    latitude: -7.62695000,
    longitude: 111.52368000,
    jam_operasional: '{"senin":"09:00-22:00","selasa":"09:00-22:00","rabu":"09:00-22:00","kamis":"09:00-22:00","jumat":"13:00-23:00","sabtu":"09:00-23:00","minggu":"09:00-22:00"}',
    kontak_wa: "6281234560003",
    status_verifikasi: "disetujui",
    status_operasional: "buka",
    catatan_admin: "Mitra aktif program Bring Your Own Tumbler.",
    verified_by: 1,
    verified_at: "2026-11-20 10:15:00",
    rating_rata_rata: 5.00,
    total_ulasan: 1,
    created_at: "2026-11-24 22:16:21",
    updated_at: "2026-11-24 22:16:21"
  },
  {
    id: 3,
    mitra_id: 3,
    kategori_id: 3,
    nama_lokasi: "Madiun Preloved & Thrift Hub",
    slug: "madiun-preloved-thrift-hub",
    deskripsi: "Kurasi pakaian preloved berkualitas serta layanan tukar tambah pakaian layak pakai menjadi voucher belanja.",
    alamat: "Jl. Diponegoro No. 19, Kel. Oro-Oro Ombo",
    kecamatan: "Manguharjo",
    latitude: -7.63118000,
    longitude: 111.51592000,
    jam_operasional: '{"senin":"10:00-20:00","selasa":"10:00-20:00","rabu":"10:00-20:00","kamis":"10:00-20:00","jumat":"13:00-20:30","sabtu":"10:00-21:00","minggu":"10:00-20:00"}',
    kontak_wa: "6281234560003",
    status_verifikasi: "disetujui",
    status_operasional: "buka",
    catatan_admin: "Data alamat dan titik koordinat sesuai.",
    verified_by: 1,
    verified_at: "2026-11-21 14:00:00",
    rating_rata_rata: 5.00,
    total_ulasan: 1,
    created_at: "2026-11-24 22:16:21",
    updated_at: "2026-11-24 22:16:21"
  },
  {
    id: 4,
    mitra_id: 2,
    kategori_id: 4,
    nama_lokasi: "Drop Point Jelantah & E-Waste Kartoharjo",
    slug: "drop-point-jelantah-ewaste-kartoharjo",
    deskripsi: "Titik penyetoran minyak jelantah rumah tangga berbayar serta drop-box donasi limbah kabel, charger, dan gawai rusak.",
    alamat: "Jl. Dr. Sutomo No. 55, Kel. Kartoharjo",
    kecamatan: "Kartoharjo",
    latitude: -7.62154000,
    longitude: 111.53120000,
    jam_operasional: '{"senin":"08:00-16:00","selasa":"08:00-16:00","rabu":"08:00-16:00","kamis":"08:00-16:00","jumat":"08:00-11:00","sabtu":"08:00-13:00","minggu":"Tutup"}',
    kontak_wa: "6281234560002",
    status_verifikasi: "disetujui",
    status_operasional: "buka",
    catatan_admin: "Fasilitas penampungan jelantah aman dan terverifikasi.",
    verified_by: 1,
    verified_at: "2026-11-22 11:20:00",
    rating_rata_rata: 0.00,
    total_ulasan: 0,
    created_at: "2026-11-24 22:16:21",
    updated_at: "2026-11-24 22:16:21"
  },
  {
    id: 5,
    mitra_id: 2,
    kategori_id: 1,
    nama_lokasi: "Bank Sampah Hijau Manguharjo",
    slug: "bank-sampah-hijau-manguharjo",
    deskripsi: "Unit bank sampah warga kelurahan Manguharjo yang fokus pada pemilahan plastik kemasan dan kertas bekas.",
    alamat: "Jl. Hayam Wuruk No. 14, Kel. Manguharjo",
    kecamatan: "Manguharjo",
    latitude: -7.62480000,
    longitude: 111.51230000,
    jam_operasional: '{"senin":"08:30-14:00","selasa":"Tutup","rabu":"08:30-14:00","kamis":"Tutup","jumat":"08:30-11:00","sabtu":"08:30-14:00","minggu":"Tutup"}',
    kontak_wa: "6281234560002",
    status_verifikasi: "pending",
    status_operasional: "buka",
    catatan_admin: null,
    verified_by: null,
    verified_at: null,
    rating_rata_rata: 0.00,
    total_ulasan: 0,
    created_at: "2026-11-24 22:16:21",
    updated_at: "2026-11-24 22:16:21"
  }
] AS lokasiList
UNWIND lokasiList AS l
MERGE (lok:Lokasi {id: l.id})
SET lok.nama_lokasi = l.nama_lokasi,
    lok.slug = l.slug,
    lok.deskripsi = l.deskripsi,
    lok.alamat = l.alamat,
    lok.kecamatan = l.kecamatan,
    lok.latitude = l.latitude,
    lok.longitude = l.longitude,
    lok.koordinat = point({latitude: l.latitude, longitude: l.longitude}),
    lok.jam_operasional = l.jam_operasional,
    lok.kontak_wa = l.kontak_wa,
    lok.status_verifikasi = l.status_verifikasi,
    lok.status_operasional = l.status_operasional,
    lok.rating_rata_rata = l.rating_rata_rata,
    lok.total_ulasan = l.total_ulasan,
    lok.created_at = datetime(replace(l.created_at, ' ', 'T') + '+07:00'),
    lok.updated_at = datetime(replace(l.updated_at, ' ', 'T') + '+07:00')

// Relasi Mitra -> Lokasi (mitra_id)
WITH total_users, total_kategori, lok, l
MATCH (mitra:User {id: l.mitra_id})
MERGE (mitra)-[:MENGELOLA]->(lok)

// Relasi Lokasi -> KategoriLokasi (kategori_id)
WITH total_users, total_kategori, lok, l
MATCH (kat:KategoriLokasi {id: l.kategori_id})
MERGE (lok)-[:TERMASUK_KATEGORI]->(kat)

// Relasi Admin -> Lokasi (verified_by, hanya untuk lokasi yang sudah diverifikasi)
WITH total_users, total_kategori, lok, l
OPTIONAL MATCH (admin:User {id: l.verified_by})
FOREACH (_ IN CASE WHEN admin IS NOT NULL THEN [1] ELSE [] END |
  MERGE (admin)-[v:MEMVERIFIKASI]->(lok)
  SET v.verified_at = datetime(replace(l.verified_at, ' ', 'T') + '+07:00'),
      v.catatan_admin = l.catatan_admin
)

RETURN total_users, total_kategori, count(DISTINCT lok) AS total_lokasi;
