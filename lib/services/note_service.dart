//import 'package:sqflite/sqflite.dart';
import '../modeles/DbManager.dart';

class NoteService {

  static Future<int> addNote(int utilId, String note) async {
    final db = await DatabaseManager.db;
    return await db.insert('notes', {
      'utilId': utilId,
      'note': note,
    });
  }

  static Future<List<Map<String, dynamic>>> getNotes(int utilId) async {
    final db = await DatabaseManager.db;
    return await db.query(
      'notes',
      where: 'utilId = ?',
      whereArgs: [utilId],
    );
  }

  static Future<int> deleteNote(int id) async {
    final db = await DatabaseManager.db;
    return await db.delete(
      'notes',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  static Future<int> updateNote(int idNote, String nouvNote) async {
    final db = await DatabaseManager.db;
    return await db.update(
      'notes',
      {'note': nouvNote},
      where: 'id = ?',
      whereArgs: [idNote],
    );
  }

}
