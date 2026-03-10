import 'package:smart_note/features/notes/domain/repositories/notes_repository.dart';

class CreateNote {
  final NotesRepository repository;

  CreateNote(this.repository);

  Future<void> call(
    String id,
    String title,
    String description,
    List<String> tags,
  ) {
    return repository.createNote(id, title, description, tags);
  }
}
