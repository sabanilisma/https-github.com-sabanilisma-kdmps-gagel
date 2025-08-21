import '../models/griya.dart';
import '../services/db.dart';

class GriyaRepo {
  Future<int> insert(Griya g) async { final db = await AppDb.database; return db.insert('griya', g.toMap()); }
  Future<List<Griya>> all() async { final db = await AppDb.database; final r = await db.query('griya', orderBy: 'nama ASC'); return r.map(Griya.fromMap).toList(); }
  Future<int> update(Griya g) async { final db = await AppDb.database; return db.update('griya', g.toMap(), where: 'id=?', whereArgs: [g.id]); }
  Future<int> delete(int id) async { final db = await AppDb.database; return db.delete('griya', where: 'id=?', whereArgs: [id]); }
}
