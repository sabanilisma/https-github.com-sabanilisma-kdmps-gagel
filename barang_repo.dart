import '../models/barang.dart';
import '../services/db.dart';

class BarangRepo {
  Future<int> insert(Barang b) async { final db = await AppDb.database; return db.insert('barang', b.toMap()); }
  Future<int> update(Barang b) async { final db = await AppDb.database; return db.update('barang', b.toMap(), where: 'id=?', whereArgs: [b.id]); }
  Future<int> delete(int id) async { final db = await AppDb.database; return db.delete('barang', where: 'id=?', whereArgs: [id]); }
  Future<List<Barang>> all({String? q, int? griyaId}) async {
    final db = await AppDb.database;
    String? where; List<Object?>? args;
    if (q != null && q.isNotEmpty) { where = 'nama LIKE ?'; args = ['%$q%']; }
    if (griyaId != null) { where = (where == null ? '' : where + ' AND ') + 'griya_id=?'; args = (args ?? [])..add(griyaId); }
    final res = await db.query('barang', where: where, whereArgs: args, orderBy: 'nama ASC');
    return res.map(Barang.fromMap).toList();
  }
}
