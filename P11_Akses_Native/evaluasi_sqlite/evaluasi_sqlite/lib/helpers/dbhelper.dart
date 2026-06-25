import 'dart:async';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../models/kabupaten.dart';

class DbHelper {
  static Future<Database> db() async {
    String path = await getDatabasesPath();
    return openDatabase(
      join(path, 'riau_governance.db'),
      onCreate: (database, version) async {
        await database.execute('''
          CREATE TABLE kabupaten (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            nama TEXT,
            logoUrl TEXT,
            pusatPemerintahan TEXT,
            bupati TEXT,
            luasWilayah REAL,
            jumlahPenduduk INTEGER,
            jumlahKecamatan INTEGER,
            jumlahKelurahan INTEGER,
            jumlahDesa INTEGER,
            linkOfficial TEXT
          )
        ''');
      },
      version: 1,
    );
  }

  static Future<List<Kabupaten>> getKabupatenList() async {
    final Database database = await DbHelper.db();
    final List<Map<String, dynamic>> maps = await database.query('kabupaten', orderBy: 'nama');
    return List.generate(maps.length, (i) => Kabupaten.forMap(maps[i]));
  }

  static Future<int> insert(Kabupaten kab) async {
    final database = await DbHelper.db();
    return await database.insert('kabupaten', kab.toMap(), conflictAlgorithm: ConflictAlgorithm.replace);
  }

  static Future<int> update(Kabupaten kab) async {
    final database = await DbHelper.db();
    return await database.update('kabupaten', kab.toMap(), where: 'id = ?', whereArgs: [kab.id]);
  }

  static Future<int> delete(int id) async {
    final database = await DbHelper.db();
    return await database.delete('kabupaten', where: 'id = ?', whereArgs: [id]);
  }
}