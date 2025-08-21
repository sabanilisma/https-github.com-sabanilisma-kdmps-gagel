class Pembayaran {
  final int? id; final int pinjamanId; final int jumlah; final DateTime tanggal;
  Pembayaran({this.id, required this.pinjamanId, required this.jumlah, required this.tanggal});
  Map<String, dynamic> toMap() => {'id': id, 'pinjaman_id': pinjamanId, 'jumlah': jumlah, 'tanggal': tanggal.toIso8601String()};
  static Pembayaran fromMap(Map<String, dynamic> m) => Pembayaran(id: m['id'] as int?, pinjamanId: m['pinjaman_id'] as int, jumlah: m['jumlah'] as int, tanggal: DateTime.parse(m['tanggal'] as String));
}
