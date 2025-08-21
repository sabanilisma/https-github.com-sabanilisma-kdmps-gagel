class Pinjaman {
  final int? id; final int anggotaId; final int griyaId; final int pokok; final double bunga; final int tenorBulan; final DateTime tanggal; final int sisa; final bool lunas;
  Pinjaman({this.id, required this.anggotaId, required this.griyaId, required this.pokok, required this.bunga, required this.tenorBulan, required this.tanggal, required this.sisa, required this.lunas});
  Map<String, dynamic> toMap() => {'id': id, 'anggota_id': anggotaId, 'griya_id': griyaId, 'pokok': pokok, 'bunga': bunga, 'tenor_bulan': tenorBulan, 'tanggal': tanggal.toIso8601String(), 'sisa': sisa, 'lunas': lunas ? 1 : 0};
  static Pinjaman fromMap(Map<String, dynamic> m) => Pinjaman(id: m['id'] as int?, anggotaId: m['anggota_id'] as int, griyaId: m['griya_id'] as int, pokok: m['pokok'] as int, bunga: (m['bunga'] as num).toDouble(), tenorBulan: m['tenor_bulan'] as int, tanggal: DateTime.parse(m['tanggal'] as String), sisa: m['sisa'] as int, lunas: (m['lunas'] as int) == 1);
}
