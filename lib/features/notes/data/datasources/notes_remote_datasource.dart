import 'package:smart_note/features/notes/data/models/note_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract class NotesRemoteDatasource {
  Future<List<NoteModel>> getNotes(int start, int end);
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

class NotesRemoteDatasourceImpl implements NotesRemoteDatasource {
  final SupabaseClient client;

  NotesRemoteDatasourceImpl(this.client);

  @override
  Future<List<NoteModel>> getNotes(int start, int end) async {
    final response = await client
        .from('notes')
        .select()
        .order('created_date', ascending: false)
        .range(start, end);

    return (response as List).map((e) => NoteModel.fromJson(e)).toList();
  }

  // delete
  @override
  Future<void> deleteNote(String id) async {
    await client.from('notes').delete().eq('id', id);
  }

  //  create new
  @override
  Future<void> createNote(
    String id,
    String title,
    String description,
    List<String> tags,
  ) async {
    await client.from('notes').insert({
      'title': title,
      'description': description,
      'tags': tags,
      'id': id,
    });
  }

  //  update
  @override
  Future<void> updateNote(
    String id,
    String title,
    String description,
    List<String> tags,
  ) async {
    await client
        .from('notes')
        .update({'title': title, 'description': description, 'tags': tags})
        .eq('id', id);
  }
}
