# Madiun ECO-MAPS — Proyek Basis Data (Kelompok 7)

Sistem Informasi Geografis (SIG) direktori titik pengelolaan sampah dan *zero waste* (Bank Sampah, TPS 3R, Drop Box, dan Mitra Eco-Friendly) di Kota Madiun. Proyek ini mengimplementasikan arsitektur **Polyglot Persistence** dengan memadukan **MySQL / MariaDB (`madiun_ecomaps_v2`)** sebagai basis data transaksional utama (*single source of truth*) dan **Neo4j (`madiunecomaps`)** sebagai *Graph Database* untuk mempercepat penelusuran keterhubungan jaringan direktori lokasi.

---

## Identitas Kelompok 7

* **Mata Kuliah:** Basis Data (`RPL24107`) & Praktik Basis Data (`RPL24108`)[cite: 6, 9]
* **Program Studi:** D4 Teknologi Rekayasa Perangkat Lunak (TRPL) — Politeknik Negeri Madiun[cite: 2, 3]
* **Kelas:** 1B[cite: 2, 3]

| No. | NIM | Nama Lengkap |
| :---: | :---: | :--- |
| 1 | `264311039` | Dewi Wasilatul Khoiriyah |
| 2 | `264311049` | Muhammad Mahlayan |
| 3 | `264311057` | Roefando Adji Ramadhan |
| 4 | `264311059` | Sinara Endrya Alnegar |

---

## Ringkasan Proses Bisnis Organisasi

**Madiun ECO-MAPS** memfasilitasi pengelolaan informasi titik layanan ramah lingkungan di Kota Madiun (Kecamatan Taman, Kartoharjo, dan Manguharjo) dengan alur proses bisnis utama sebagai berikut:
1. **Manajemen Akun & Peran:** Pendaftaran dan autentikasi pengguna dengan pembagian hak akses sebagai `admin`, `mitra` pengelola lokasi, dan `warga`.
2. **Pengajuan & Kurasi Lokasi:** Mitra mengajukan titik layanan pengelolaan sampah baru, kemudian admin memverifikasi kelayakan lokasi (`pending` $\rightarrow$ `disetujui` / `ditolak`) serta mencatat riwayat audit perubahan status[cite: 3, 6].
3. **Pengelolaan Tarif & Jenis Sampah:** Mitra memperbarui daftar jenis sampah yang diterima beserta harga beli per satuan secara transaksional.
4. **Penelusuran Direktori & Peta:** Warga menelusuri titik layanan aktif (`status_verifikasi = 'disetujui'` dan `status_operasional = 'buka'`) berdasarkan kategori layanan, kecamatan, maupun jarak koordinat[cite: 6, 7].
5. **Ulasan, Rating, & Pelaporan Warga:** Warga memberikan ulasan, bintang rating, menyimpan lokasi favorit, mengakses promo *eco-friendly*, dan melaporkan kondisi operasional titik layanan.

---

## Arsitektur & Rancangan Basis Data

Sistem membagi tanggung jawab penyimpanan data ke dalam dua mesin basis data sesuai karakteristik beban kerja (*workload*):

### 1. DBMS Sumber: MySQL / MariaDB (`madiun_ecomaps_v2` — InnoDB)
Berperan sebagai *source of truth* yang menjamin konsistensi transaksi **ACID**, penegakan *Foreign Key*, serta keamanan kredensial dan sesi pengguna. Terdiri dari **13 tabel** (52 baris data awal):
* **3 Tabel Inti Direktori (dimigrasikan secara selektif ke Neo4j):** `lokasi` (5 baris), `kategori_lokasi` (4 baris), dan `users` (5 baris profil non-sensitif)[cite: 6].
* **10 Tabel Operasional & Transaksional (tetap di MySQL):** `jenis_sampah`, `tarif_lokasi`, `ulasan_lokasi`, `riwayat_verifikasi`, `laporan_lokasi`, `foto_lokasi`, `favorit_lokasi`, `promo_eco`, `konten_edukasi`, dan `sessions`[cite: 6].

### 2. DBMS Tujuan Migrasi: Neo4j Graph Database (`madiunecomaps`)
Berperan sebagai mesin penelusuran graf yang bersifat *read-heavy* untuk menelusuri keterhubungan direktori peta tanpa beban `JOIN` berlapis (*Index-Free Adjacency*)[cite: 6]:
* **3 Label Node (14 Node):** `:Lokasi` (5), `:KategoriLokasi` (4), dan `:User` (5)[cite: 6].
* **2 Jenis Relationship (10 Relasi):** `(:Lokasi)-[:TERMASUK_KATEGORI]->(:KategoriLokasi)` (5) dan `(:Lokasi)-[:DIKELOLA_OLEH]->(:User)` (5)[cite: 6].
* **5 Unique Constraint:** `User(user_id)`, `User(email)`, `KategoriLokasi(kategori_id)`, `Lokasi(lokasi_id)`, dan `Lokasi(slug)`[cite: 6].

---

## Struktur Direktori Repositori

```text
kelompok_7_database/
├── README.md                        # Ringkasan proses bisnis, rancangan arsitektur, & panduan eksekusi
├── design/                          # ERD relasional (13 tabel) & diagram skema Property Graph Neo4j
├── mysql/                           # Skrip DDL madiun_ecomaps_v2.sql, data uji, indeks, & uji transaksi
├── target-db/                       # Skrip Cypher: constraint, migrasi LOAD CSV, indeks, & uji CRUD
├── evidence/                        # Screenshot bukti unjuk kerja EXPLAIN, PROFILE, & CRUD Neo4j
└── docs/
    └── lembar_kerja_modul_15.md     # Dokumen Lembar Kerja Praktikum Modul 15
