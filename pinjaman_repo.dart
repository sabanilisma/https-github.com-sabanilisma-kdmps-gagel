import '../models/pinjaman.dart';
import '../models/pembayaran.dart';
import '../services/db.dart';

class PinjamanRepo {
  Future<int> insert(Pinjaman p) async { final db = await AppDb.database; return db.insert('pinjaman', p.toMap()); }
  Future<int> bayar(Pembayaran b) async {
    final db = await AppDb.database;
    final id = await db.insert('pembayaran', b.toMap());
    // update sisa & lunas
    final pinj = await db.query('pinjaman', where: 'id=?', whereArgs: [b.pinjamanId], limit: 1);
    if (pinj.isNotEmpty) {
      final sisa = (pinj.first['sisa'] as int) - b.jumlah;
      final lunas = sisa <= 0 ? 1 : 0;
      await db.update('pinjaman', {'sisa': sisa < 0 ? 0 : sisa, 'lunas': lunas}, where: 'id=?', whereArgs: [b.pinjamanId]);
    }
    return id;
  }
  Future<List<Pinjaman>> all({bool? lunas, int? griyaId}) async {
    final db = await AppDb.database;
    String? where;
    List<Object?>? args;
    if (lunas != null) { where = 'lunas=?'; args = [lunas ? 1 : 0]; }
    if (griyaId != null) { where = (where == null ? '' : where + ' AND ') + 'griya_id=?'; args = (args ?? [])..add(griyaId); }
    final res = await db.query('pinjaman', where: where, whereArgs: args, orderBy: 'tanggal DESC');
    return res.map(Pinjaman.fromMap).toList();
  }
}
