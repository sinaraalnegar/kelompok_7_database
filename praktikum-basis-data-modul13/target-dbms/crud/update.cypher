// 3. UPDATE: Memperbarui properti node :Lokasi (misalnya status operasional & rating)
MATCH (l:Lokasi {id: 99})
SET l.status_operasional = "tutup",
    l.rating_rata_rata = 4.8,
    l.total_ulasan = 5
RETURN l.id AS id_lokasi, l.nama_lokasi, l.status_operasional, l.rating_rata_rata, l.total_ulasan;

