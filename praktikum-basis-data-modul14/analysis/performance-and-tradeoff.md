# Analisis Performa Query, Transaksi, dan Trade-Off DBMS — Modul 14

## 1. Perbandingan Hasil Optimisasi Query (`EXPLAIN`)

| Indikator | Sebelum Optimisasi | Sesudah Optimisasi |
| :--- | :--- | :--- |
| **Query** | `SELECT * FROM tarif_lokasi tl JOIN lokasi l ON tl.lokasi_id = l.id JOIN jenis_sampah js ON tl.jenis_sampah_id = js.id WHERE l.status_verifikasi = 'disetujui' AND l.status_operasional = 'buka' AND tl.is_tersedia = 1;` | `SELECT l.id AS lokasi_id, l.nama_lokasi, js.kelompok, COUNT(tl.id) AS jumlah_item_tarif, ROUND(AVG(tl.harga_beli), 2) AS rata_rata_harga_beli FROM tarif_lokasi tl JOIN lokasi l ON tl.lokasi_id = l.id JOIN jenis_sampah js ON tl.jenis_sampah_id = js.id WHERE l.status_verifikasi = 'disetujui' AND l.status_operasional = 'buka' AND tl.is_tersedia = 1 GROUP BY l.id, l.nama_lokasi, js.kelompok ORDER BY l.id, js.kelompok;` |
| **Access type** | `tl: ALL`, `js: eq_ref`, `l: ALL` | `tl: ALL`, `js: eq_ref`, `l: ALL` |
| **Indeks digunakan** | `tl: NULL`, `js: PRIMARY`, `l: NULL` | `tl: NULL`, `js: PRIMARY`, `l: NULL` (`idx_lokasi_verif_ops` muncul pada `possible_keys`) |
| **Estimasi rows** | `tl: 8`, `js: 1`, `l: 5` | `tl: 8`, `js: 1`, `l: 5` |
| **Extra** | `tl: Using where`, `js: (kosong)`, `l: Using where; Using join buffer (flat, BNL join)` | `tl: Using where; Using temporary; Using filesort`, `js: (kosong)`, `l: Using where; Using join buffer (flat, BNL join)` |
| **Kesimpulan** | Kueri mengambil seluruh kolom (`*`) tanpa agregasi serta memindai `tl` dan `l` (`type: ALL`) tanpa memakai indeks pada langkah filter awal. | Kueri lebih hemat kolom dan menerapkan agregasi (`COUNT` dan `ROUND(AVG(...), 2)`) di tingkat basis data, serta mendaftarkan indeks komposit `idx_lokasi_verif_ops` pada `possible_keys`. Karena jumlah baris uji masih sedikit (8 baris `tarif_lokasi` dan 5 baris `lokasi`), *optimizer* mempertahankan `type: ALL` dan memunculkan `Using temporary; Using filesort` akibat `GROUP BY` dan `ORDER BY`. |

---

## 2. Evaluasi DBMS Tambahan (MySQL / MariaDB vs Neo4j)

| Aspek | Hasil Analisis Kelompok 7 |
| :--- | :--- |
| **Workload yang ditangani** | Penelusuran relasi (*graph traversal*) yang dominan baca (*read-heavy*) pada jaringan direktori titik *zero-waste* (`:User`, `:Lokasi`, `:KategoriLokasi`), seperti penelusuran keterhubungan mitra pengelola, lokasi berstatus verifikasi `'disetujui'` dan operasional `'buka'`, kategori layanan, serta kecamatan. |
| **Keunggulan DBMS (Neo4j)** | Neo4j menyimpan hubungan langsung sebagai *relationship* antar-node (*Index-Free Adjacency*) sehingga penelusuran jalur multi-entitas dilakukan langsung mengikuti garis relasi tanpa `JOIN` tabel berlapis, dengan sintaks Cypher yang ekspresif serta dukungan properti spasial (`point()`) dan waktu. |
| **Keterbatasan DBMS (Neo4j)** | Memerlukan sinkronisasi data agar tetap selaras dengan sumber utama dan tidak terjadi inkonsistensi lintas-DBMS, membutuhkan pemetaan struktur relasional ke graf serta alokasi memori tambahan, dan kurang optimal untuk transaksi relasional/ACID standar maupun rekapitulasi laporan tabular massal. |
| **Data yang tetap di MySQL** | Data transaksional, operasional, dan sensitif pada database `madiun_ecomaps_v2` (engine InnoDB), meliputi akun dan kredensial pengguna (`users`), sesi (`sessions`), tarif dan jenis sampah (`tarif_lokasi`, `jenis_sampah`), ulasan dan favorit (`ulasan_lokasi`, `favorit_lokasi`), promo (`promo_eco`), laporan lokasi (`laporan_lokasi`), riwayat verifikasi (`riwayat_verifikasi`), dan konten edukasi (`konten_edukasi`). |
| **Alasan pembagian data** | Menerapkan arsitektur *Polyglot Persistence* sesuai kebutuhan proyek: MariaDB/MySQL (InnoDB) menjadi *source of truth* yang menjaga konsistensi transaksi ACID, relasi *foreign key*, dan keamanan data sensitif, sementara Neo4j melengkapi untuk penelusuran relasi graf pada direktori pemetaan. |
