import 'package:smart_note/features/notes/domain/entities/note.dart';

abstract class NotesRepository {
  Future<List<Note>> getNotes(int start, int end);
  Future<void> deleteNote(String id);
  Future<void> createNote(
    String id,
    String title,
    String description,
    List<String> tags,
  );
  Future<void> updateNote(
    String id,
    String title,
    String description,
    List<String> tags,
  );
}
