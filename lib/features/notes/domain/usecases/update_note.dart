import 'package:smart_note/features/notes/domain/repositories/notes_repository.dart';

class UpdateNote {
  final NotesRepository repository;

  UpdateNote(this.repository);

  Future<void> call(
    String id,
    String title,
    String description,
    List<String> tags,
  ) {
    return repository.updateNote(id, title, description, tags);
  }
}
