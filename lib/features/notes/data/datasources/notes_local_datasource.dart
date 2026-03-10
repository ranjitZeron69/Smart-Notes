import 'dart:convert';

import 'package:smart_note/core/database/database_helper.dart';
import 'package:smart_note/features/notes/data/models/note_model.dart';
import 'package:sqflite/sqflite.dart';

abstract class NotesLocalDatasource {
  Future<void> cacheNotes(List<NoteModel> notes);

  Future<List<NoteModel>> getCachedNotes();

  /// Insert a new note locally
  Future<void> insertNote(
    String id,
    String title,
    String description,
    List<String> tags,
  );

  /// Update a note locally
  Future<void> updateNote(
    String id,
    String title,
    String description,
    List<String> tags,
  );

  /// Delete a note locally
  Future<void> deleteNote(String id);
}

class NotesLocalDatasourceImpl implements NotesLocalDatasource {
  final dbHelper = DatabaseHelper.instance;

  @override
  Future<void> cacheNotes(List<NoteModel> notes) async {
    final db = await dbHelper.database;
    final batch = db.batch();

    for (var note in notes) {
      batch.insert('notes', {
        'id': note.id,
        'title': note.title,
        'description': note.description,
        'tags': jsonEncode(note.tags),
        'created_date': note.createdDate.toIso8601String(),
      }, conflictAlgorithm: ConflictAlgorithm.replace);
    }

    await batch.commit(noResult: true);
  }

  @override
  Future<List<NoteModel>> getCachedNotes() async {
    final db = await dbHelper.database;

    final maps = await db.query('notes');

    return maps.map((map) {
      return NoteModel(
        id: map['id'] as String,
        title: map['title'] as String,
        description: map['description'] as String,
        tags: List<String>.from(jsonDecode(map['tags'] as String)),
        createdDate: DateTime.parse(map['created_date'] as String),
      );
    }).toList();
  }

  //  insert single
  @override
  Future<void> insertNote(
    String id,
    String title,
    String description,
    List<String> tags,
  ) async {
    final db = await dbHelper.database;

    await db.insert('notes', {
      'id': id,
      'title': title,
      'description': description,
      'tags': jsonEncode(tags),
      'created_date': DateTime.now().toIso8601String(),
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  // update row
  @override
  Future<void> updateNote(
    String id,
    String title,
    String description,
    List<String> tags,
  ) async {
    final db = await dbHelper.database;

    await db.update(
      'notes',
      {'title': title, 'description': description, 'tags': jsonEncode(tags)},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  //  delete row
  @override
  Future<void> deleteNote(String id) async {
    final db = await dbHelper.database;

    await db.delete('notes', where: 'id = ?', whereArgs: [id]);
  }
}
