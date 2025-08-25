import 'dart:io';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class DbHelper {
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;

    Directory directory = await getApplicationDocumentsDirectory();
    String path = join(directory.path, "notes.db");

    _database = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE Notes(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT,
            content TEXT
          )
        ''');
      },
    );

    return _database!;
  }

  Future<void> insertOrUpdateNote({
    int? id,
    required String title,
    required String content,
  }) async {
    final db = await database;
    if (id == null) {
      await db.insert(
        "Notes",
        {"title": title, "content": content},
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    } else {
      await db.update(
        "Notes",
        {"title": title, "content": content},
        where: "id = ?",
        whereArgs: [id],
      );
    }
  }

  Future<List<Map<String, dynamic>>> getNotes() async {
    final db = await database;
    return await db.query("Notes", orderBy: "id DESC");
  }

  Future<void> deleteNote(int id) async {
    final db = await database;
    await db.delete("Notes", where: "id = ?", whereArgs: [id]);
  }
}
