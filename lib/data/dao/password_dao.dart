import 'package:passger/data/database_helper.dart';
import 'package:passger/data/entity/password_entity.dart';
import 'package:sqflite/sqflite.dart';

class PasswordDao {
  final DatabaseHelper _dbHelper = DatabaseHelper();

  Future<int> insert(PasswordEntity password) async {
    final db = await _dbHelper.database;
    return await db.insert(
      'passwords',
      password.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<PasswordEntity>> getAll() async {
    final db = await _dbHelper.database;
    final List<Map<String, dynamic>> maps = await db.query(
      'passwords',
      orderBy: 'updated_at DESC',
    );
    return List.generate(maps.length, (i) {
      return PasswordEntity.fromMap(maps[i]);
    });
  }

  Future<int> update(PasswordEntity password) async {
    final db = await _dbHelper.database;
    return await db.update(
      'passwords',
      password.toMap(),
      where: 'id = ?',
      whereArgs: [password.id],
    );
  }

  Future<int> delete(int id) async {
    final db = await _dbHelper.database;
    return await db.delete('passwords', where: 'id = ?', whereArgs: [id]);
  }

  Future<List<PasswordEntity>> search(String query) async {
    final db = await _dbHelper.database;
    final List<Map<String, dynamic>> maps = await db.query(
      'passwords',
      where: 'title LIKE ? OR username LIKE ?',
      whereArgs: ['%$query%', '%$query%'],
      orderBy: 'updated_at DESC',
    );
    return List.generate(maps.length, (i) {
      return PasswordEntity.fromMap(maps[i]);
    });
  }
}
