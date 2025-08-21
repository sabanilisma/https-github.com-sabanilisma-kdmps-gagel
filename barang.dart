class Barang {
  final int? id; final String nama; final int griyaId; final int stok; final int hargaModal; final int hargaJual; final int stokMin;
  Barang({this.id, required this.nama, required this.griyaId, required this.stok, required this.hargaModal, required this.hargaJual, this.stokMin = 5});
  Map<String, dynamic> toMap() => {'id': id, 'nama': nama, 'griya_id': griyaId, 'stok': stok, 'harga_modal': hargaModal, 'harga_jual': hargaJual, 'stok_min': stokMin};
  static Barang fromMap(Map<String, dynamic> m) => Barang(id: m['id'] as int?, nama: m['nama'] as String, griyaId: m['griya_id'] as int, stok: m['stok'] as int, hargaModal: m['harga_modal'] as int, hargaJual: m['harga_jual'] as int, stokMin: (m['stok_min'] ?? 5) as int);
  Barang copyWith({int? id, String? nama, int? griyaId, int? stok, int? hargaModal, int? hargaJual, int? stokMin}) => Barang(id: id ?? this.id, nama: nama ?? this.nama, griyaId: griyaId ?? this.griyaId, stok: stok ?? this.stok, hargaModal: hargaModal ?? this.hargaModal, hargaJual: hargaJual ?? this.hargaJual, stokMin: stokMin ?? this.stokMin);
}
