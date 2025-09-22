import 'package:flutter/material.dart';

import '../database/database_helper.dart';
import '../models/note_model.dart';
import 'folder_provider.dart';

class NoteProvider extends ChangeNotifier {
  List<NoteModel> _notes = [];
  List<NoteModel> get notes => List.unmodifiable(_notes);

  Future<void> init() async {
    await DatabaseHelper.instance.database; // Ensure DB is initialized
    await loadNotes();
  }

  Future<void> loadNotes() async {
    final db = await DatabaseHelper.instance.database;
    final List<Map<String, dynamic>> maps = await db.query('notes');
    _notes = maps.map((map) => NoteModel.fromMap(map)).toList();
    notifyListeners();
  }

  List<NoteModel> notesByFolder(String? folderId) {
    if (folderId == null) return notes;
    return notes.where((n) => n.folderId == folderId).toList();
  }

  Future<void> add(NoteModel note) async {
    final db = await DatabaseHelper.instance.database;
    final id = await db.insert('notes', note.toMap());
    final newNote = note.copyWith(id: id);
    _notes.add(newNote);
    notifyListeners();
  }

  Future<void> updateAt(int index, NoteModel updated) async {
    if (index < 0 || index >= _notes.length) return; // حماية

    final db = await DatabaseHelper.instance.database;
    final current = _notes[index];

    final noteWithId = updated.copyWith(id: current.id);

    final rows = await db.update(
      'notes',
      noteWithId.toMap(),
      where: 'id = ?',
      whereArgs: [current.id],
    );

    if (rows > 0) {
      _notes[index] = noteWithId;
      notifyListeners();
    } else {
      debugPrint("No rows updated for id ${current.id}");
    }
  }

  Future<void> toggleComplete(int index, bool value) async {
    final current = _notes[index];
    final updated = current.copyWith(isCompleted: value);
    await updateAt(index, updated);
  }

  Future<void> deleteAt(int index) async {
    final db = await DatabaseHelper.instance.database;
    final current = _notes[index];
    await db.delete('notes', where: 'id = ?', whereArgs: [current.id]);
    _notes.removeAt(index);
    notifyListeners();
  }

  Future<void> moveNoteToFolder(int index, String? folderId) async {
    final current = _notes[index];
    final updated = current.copyWith(folderId: folderId);
    await updateAt(index, updated);
  }

  Future<void> handleFolderDeletion(
    String folderId, {
    bool moveToUnfiled = true,
  }) async {
    final db = await DatabaseHelper.instance.database;
    if (moveToUnfiled) {
      await db.update(
        'notes',
        {'folderId': FolderProvider.unfiledId},
        where: 'folderId = ?',
        whereArgs: [folderId],
      );
    } else {
      await db.delete('notes', where: 'folderId = ?', whereArgs: [folderId]);
    }
    await loadNotes(); // Reload after bulk operation
  }
}
