import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';

import '../database/database_helper.dart';
import '../models/folder_model.dart';

class FolderProvider extends ChangeNotifier {
  static const String unfiledId = 'unfiled';

  List<FolderModel> _folders = [];
  List<FolderModel> get folders => List.unmodifiable(_folders);

  Future<void> init() async {
    await DatabaseHelper.instance.database; // Ensure DB is initialized
    await _ensureUnfiled();
    await loadFolders();
  }

  Future<void> _ensureUnfiled() async {
    final db = await DatabaseHelper.instance.database;
    final count = Sqflite.firstIntValue(
      await db.rawQuery('SELECT COUNT(*) FROM folders WHERE id = ?', [
        unfiledId,
      ]),
    );
    if (count == 0) {
      await db.insert(
        'folders',
        FolderModel(
          id: unfiledId,
          name: 'Unfiled',
          colorHex: 0xFF9E9E9E,
          createdAt: DateTime.now(),
        ).toMap(),
      );
    }
  }

  Future<void> loadFolders() async {
    final db = await DatabaseHelper.instance.database;
    final List<Map<String, dynamic>> maps = await db.query('folders');
    _folders = maps.map((map) => FolderModel.fromMap(map)).toList();
    notifyListeners();
  }

  Future<void> create(String id, String name, int colorHex) async {
    final db = await DatabaseHelper.instance.database;
    final folder = FolderModel(
      id: id,
      name: name,
      colorHex: colorHex,
      createdAt: DateTime.now(),
    );
    await db.insert('folders', folder.toMap());
    await loadFolders();
  }

  Future<void> rename(String id, String newName) async {
    final db = await DatabaseHelper.instance.database;
    await db.update(
      'folders',
      {'name': newName},
      where: 'id = ?',
      whereArgs: [id],
    );
    await loadFolders();
  }

  Future<void> changeColor(String id, int colorHex) async {
    final db = await DatabaseHelper.instance.database;
    await db.update(
      'folders',
      {'colorHex': colorHex},
      where: 'id = ?',
      whereArgs: [id],
    );
    await loadFolders();
  }

  Future<void> delete(String id) async {
    if (id == unfiledId) return;
    final db = await DatabaseHelper.instance.database;
    await db.delete('folders', where: 'id = ?', whereArgs: [id]);
    await loadFolders();
  }
}
