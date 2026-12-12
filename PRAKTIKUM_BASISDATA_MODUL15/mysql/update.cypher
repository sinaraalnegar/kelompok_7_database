MATCH (l:Lokasi {lokasi_id: 999})
SET l.status_operasional = 'tutup',
    l.nama_lokasi = 'Bank Sampah Uji Demo (Update)'
RETURN l.lokasi_id, l.nama_lokasi, l.status_operasional;
