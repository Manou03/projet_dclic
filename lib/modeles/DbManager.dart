import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseManager {
  static Database? _db;
  static const _dbVersion = 1;

  static Future<Database> init() async {
    if (_db != null) return _db!; 

    final path = join(await getDatabasesPath(), 'note_db.db');

    _db = await openDatabase(
      path,
      version: _dbVersion,
      onConfigure: (db) async {      
        await db.execute('PRAGMA foreign_keys = ON');
      },
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE utilisateurs (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            nomUtil TEXT NOT NULL,
            motpass TEXT NOT NULL
          );
        ''');

        await db.execute('''
          CREATE TABLE notes (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            utilId INTEGER NOT NULL,
            note TEXT NOT NULL,
            FOREIGN KEY(utilId) REFERENCES utilisateurs(id) ON DELETE CASCADE
          );
        ''');
      },
    );
    return _db!;
  }

  static Future<Database> get db async {
    if (_db != null) return _db!;
    _db = await init();
    return _db!;
  }
    
  
}
