class Griya { final int? id; final String nama; final String? alamat; Griya({this.id, required this.nama, this.alamat});
  Map<String, dynamic> toMap() => {'id': id, 'nama': nama, 'alamat': alamat};
  static Griya fromMap(Map<String, dynamic> m) => Griya(id: m['id'] as int?, nama: m['nama'] as String, alamat: m['alamat'] as String?);
}
