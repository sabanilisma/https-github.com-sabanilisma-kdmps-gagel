class Penjualan {
  final int? id; final int barangId; final int griyaId; final int qty; final int total; final DateTime tanggal;
  Penjualan({this.id, required this.barangId, required this.griyaId, required this.qty, required this.total, required this.tanggal});
  Map<String, dynamic> toMap() => {'id': id, 'barang_id': barangId, 'griya_id': griyaId, 'qty': qty, 'total': total, 'tanggal': tanggal.toIso8601String()};
  static Penjualan fromMap(Map<String, dynamic> m) => Penjualan(id: m['id'] as int?, barangId: m['barang_id'] as int, griyaId: m['griya_id'] as int, qty: m['qty'] as int, total: m['total'] as int, tanggal: DateTime.parse(m['tanggal'] as String));
}
