import '../models/user.dart';
import '../services/db.dart';

class UserRepo {
  Future<AppUser?> authenticate(String username, String password) async {
    final db = await AppDb.database;
    final res = await db.query('users', where: 'username=? AND password=?', whereArgs: [username, password], limit: 1);
    if (res.isEmpty) return null;
    return AppUser.fromMap(res.first);
  }
}
