// 4. DELETE: Menghapus node :Lokasi beserta relasi yang melekat (DETACH DELETE)
MATCH (l:Lokasi {id: 99})
DETACH DELETE l;
