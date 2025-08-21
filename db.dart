import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class AppDb {
  static Database? _db;
  static const _dbName = 'koperasi_merah_putih.db';
  static const _dbVersion = 2;

  static Future<Database> get database async {
    if (_db != null) return _db!;
    final dir = await getApplicationDocumentsDirectory();
    final path = join(dir.path, _dbName);
    _db = await openDatabase(path, version: _dbVersion, onCreate: _onCreate, onUpgrade: _onUpgrade);
    return _db!;
  }

  static Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE griya(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nama TEXT NOT NULL,
        alamat TEXT
      );
    ''');

    await db.execute('''
      CREATE TABLE users(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        username TEXT NOT NULL UNIQUE,
        password TEXT NOT NULL,
        role TEXT NOT NULL
      );
    ''');

    await db.execute('''
      CREATE TABLE anggota(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nama TEXT NOT NULL,
        alamat TEXT,
        no_hp TEXT
      );
    ''');

    await db.execute('''
      CREATE TABLE pinjaman(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        griya_id INTEGER NOT NULL,
        anggota_id INTEGER NOT NULL,
        pokok INTEGER NOT NULL,
        bunga REAL NOT NULL,
        tenor_bulan INTEGER NOT NULL,
        tanggal TEXT NOT NULL,
        sisa INTEGER NOT NULL,
        lunas INTEGER NOT NULL DEFAULT 0,
        FOREIGN KEY(anggota_id) REFERENCES anggota(id),
        FOREIGN KEY(griya_id) REFERENCES griya(id)
      );
    ''');

    await db.execute('''
      CREATE TABLE pembayaran(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        pinjaman_id INTEGER NOT NULL,
        jumlah INTEGER NOT NULL,
        tanggal TEXT NOT NULL,
        FOREIGN KEY(pinjaman_id) REFERENCES pinjaman(id)
      );
    ''');

    await db.execute('''
      CREATE TABLE barang(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        griya_id INTEGER NOT NULL,
        nama TEXT NOT NULL,
        stok INTEGER NOT NULL,
        harga_modal INTEGER NOT NULL,
        harga_jual INTEGER NOT NULL,
        stok_min INTEGER NOT NULL DEFAULT 5,
        FOREIGN KEY(griya_id) REFERENCES griya(id)
      );
    ''');

    await db.execute('''
      CREATE TABLE penjualan(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        griya_id INTEGER NOT NULL,
        barang_id INTEGER NOT NULL,
        qty INTEGER NOT NULL,
        total INTEGER NOT NULL,
        tanggal TEXT NOT NULL,
        FOREIGN KEY(barang_id) REFERENCES barang(id),
        FOREIGN KEY(griya_id) REFERENCES griya(id)
      );
    ''');

    // seed
    await db.insert('griya', {'nama': 'Griya Pusat', 'alamat': '—'});
    await db.insert('users', {'username': 'admin', 'password': 'admin', 'role': 'admin'});
    await db.insert('users', {'username': 'pengurus', 'password': '1234', 'role': 'pengurus'});
  }

  static Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      await db.execute("""CREATE TABLE griya(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nama TEXT NOT NULL,
        alamat TEXT
      );""");
      await db.execute("""CREATE TABLE users(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        username TEXT NOT NULL UNIQUE,
        password TEXT NOT NULL,
        role TEXT NOT NULL
      );""");
      await db.execute("ALTER TABLE pinjaman ADD COLUMN griya_id INTEGER NOT NULL DEFAULT 1;");
      await db.execute("ALTER TABLE barang ADD COLUMN griya_id INTEGER NOT NULL DEFAULT 1;");
      await db.execute("ALTER TABLE penjualan ADD COLUMN griya_id INTEGER NOT NULL DEFAULT 1;");
      await db.insert('griya', {'nama': 'Griya Pusat', 'alamat': '—'});
      await db.insert('users', {'username': 'admin', 'password': 'admin', 'role': 'admin'});
      await db.insert('users', {'username': 'pengurus', 'password': '1234', 'role': 'pengurus'});
    }
  }
}
