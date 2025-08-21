import '../models/anggota.dart';
import '../services/db.dart';

class AnggotaRepo {
  Future<int> insert(Anggota a) async { final db = await AppDb.database; return db.insert('anggota', a.toMap()); }
  Future<int> update(Anggota a) async { final db = await AppDb.database; return db.update('anggota', a.toMap(), where: 'id=?', whereArgs: [a.id]); }
  Future<int> delete(int id) async { final db = await AppDb.database; return db.delete('anggota', where: 'id=?', whereArgs: [id]); }
  Future<List<Anggota>> all({String? q}) async {
    final db = await AppDb.database;
    final res = await db.query('anggota', where: q != null ? 'nama LIKE ?' : null, whereArgs: q != null ? ['%$q%'] : null, orderBy: 'nama ASC');
    return res.map(Anggota.fromMap).toList();
  }
}
