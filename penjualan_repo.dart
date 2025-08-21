import '../models/penjualan.dart';
import '../services/db.dart';

class PenjualanRepo {
  Future<int> insert(Penjualan p) async {
    final db = await AppDb.database;
    // kurangi stok barang
    final barang = await db.query('barang', where: 'id=?', whereArgs: [p.barangId], limit: 1);
    if (barang.isNotEmpty) {
      final stok = (barang.first['stok'] as int) - p.qty;
      await db.update('barang', {'stok': stok < 0 ? 0 : stok}, where: 'id=?', whereArgs: [p.barangId]);
    }
    return db.insert('penjualan', p.toMap());
  }

  Future<List<Penjualan>> all({DateTime? from, DateTime? to, int? griyaId}) async {
    final db = await AppDb.database;
    String? where; List<Object?>? args;
    if (from != null && to != null) {
      where = 'tanggal BETWEEN ? AND ?'; args = [from.toIso8601String(), to.toIso8601String()];
    }
    if (griyaId != null) { where = (where == null ? '' : where + ' AND ') + 'griya_id=?'; args = (args ?? [])..add(griyaId); }
    final res = await db.query('penjualan', where: where, whereArgs: args, orderBy: 'tanggal DESC');
    return res.map(Penjualan.fromMap).toList();
  }
}
