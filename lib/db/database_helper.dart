import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../models/buku.dart';

class DatabaseHelper {
  DatabaseHelper._();
  static final DatabaseHelper instance = DatabaseHelper._();
  static Database? _db;

  Future<Database> get database async {
    _db ??= await _init();
    return _db!;
  }

  Future<Database> _init() async {
    final path = join(await getDatabasesPath(), 'buku.db');
    return openDatabase(
      path,
      version: 1,
      onCreate: (db, v) => db.execute('''
        CREATE TABLE buku(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          judul TEXT NOT NULL,
          penulis TEXT NOT NULL,
          penerbit TEXT NOT NULL,
          tahun INTEGER NOT NULL,
          stok INTEGER NOT NULL
        )
      '''),
    );
  }

  // CREATE
  Future<int> tambah(Buku b) async {
    final db = await database;
    return db.insert('buku', b.toMap()..remove('id'));
  }

  // READ
  Future<List<Buku>> semua({String keyword = ''}) async {
    final db = await database;
    final rows = await db.query(
      'buku',
      where: keyword.isEmpty ? null : 'judul LIKE ? OR penulis LIKE ?',
      whereArgs: keyword.isEmpty ? null : ['%$keyword%', '%$keyword%'],
      orderBy: 'id DESC',
    );
    return rows.map(Buku.fromMap).toList();
  }

  // UPDATE
  Future<int> ubah(Buku b) async {
    final db = await database;
    return db.update('buku', b.toMap(), where: 'id = ?', whereArgs: [b.id]);
  }

  // DELETE
  Future<int> hapus(int id) async {
    final db = await database;
    return db.delete('buku', where: 'id = ?', whereArgs: [id]);
  }
}
