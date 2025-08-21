class Anggota {
  final int? id; final String nama; final String? alamat; final String? noHp;
  Anggota({this.id, required this.nama, this.alamat, this.noHp});
  Map<String, dynamic> toMap() => {'id': id, 'nama': nama, 'alamat': alamat, 'no_hp': noHp};
  static Anggota fromMap(Map<String, dynamic> m) => Anggota(id: m['id'] as int?, nama: m['nama'] as String, alamat: m['alamat'] as String?, noHp: m['no_hp'] as String?);
}
