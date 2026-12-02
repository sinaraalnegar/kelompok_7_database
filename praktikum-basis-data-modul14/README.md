# Praktikum Basis Data — Modul 14: Optimisasi Query, Transaksi, dan Evaluasi Jenis Basis Data

Dokumentasi praktikum optimisasi query SQL, pengujian kontrol transaksi ACID pada **MySQL / MariaDB**, serta evaluasi arsitektur *Polyglot Persistence* (**MySQL + Neo4j**) pada database **`madiun_ecomaps_v2`** proyek **Madiun ECO-MAPS**.

## A. Identitas Kelompok

| Komponen | Keterangan |
| :--- | :--- |
| **Nama kelompok** | Kelompok 7:<br>1. Dewi Wasilatul Khoiriyah<br>2. Roefando A. R.<br>3. M. Mahlayan<br>4. Sinara Endrya A. |
| **Nama proyek** | Madiun ECO-MAPS |
| **DBMS utama** | MySQL |
| **DBMS tambahan** | Neo4j (Graph Database — Neo4j Desktop 2.3.1 / Neo4j Kernel 2026.10.2) |
| **Bagian proyek yang diuji** | Fitur Pencarian & Rekapitulasi Tarif Sampah Lokasi Terverifikasi (`tarif_lokasi`, `lokasi`, `kategori_lokasi`, `jenis_sampah`), serta Transaksi Pembaruan Data Operasional/Tarif pada `madiun_ecomaps_v2` |

---

## Struktur Repository

```text
praktikum-basis-data-modul14/
├── mysql/
│   ├── query/
│   │   ├── query-before.sql
│   │   └── query-after.sql
│   ├── index/
│   │   └── index-optimization.sql
│   └── transaction/
│       └── transaction-test.sql
├── evidence/
│   ├── explain-before/
│   │   └── 01_explain_before.png
│   ├── explain-after/
│   │   ├── 02_create_index.png
│   │   ├── 03_hasil_query_after.png
│   │   └── 04_explain_after.png
│   └── transaction/
│       ├── 05_transaksi_commit_query.png
│       ├── 06_transaksi_commit_hasil.png
│       ├── 07_transaksi_rollback_query.png
│       ├── 08_transaksi_rollback_hasil.png
│       ├── 09_transaksi_multi_query.png
│       └── 10_transaksi_multi_hasil.png
├── analysis/
│   └── performance-and-tradeoff.md
└── README.md
```

---

