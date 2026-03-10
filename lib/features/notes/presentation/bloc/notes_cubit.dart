import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_note/features/notes/domain/usecases/create_note.dart';
import 'package:smart_note/features/notes/domain/usecases/delete_note.dart';
import 'package:smart_note/features/notes/domain/usecases/get_notes.dart';
import 'package:smart_note/features/notes/domain/usecases/update_note.dart';

import 'notes_state.dart';

class NotesCubit extends Cubit<NotesState> {
  final GetNotes getNotes;
  final DeleteNote deleteNoteUsecase;
  final CreateNote createNoteUsecase;
  final UpdateNote updateNoteUsecase;

  static const int pageSize = 10;
  int page = 0;

  NotesCubit(
    this.getNotes,
    this.deleteNoteUsecase,
    this.createNoteUsecase,
    this.updateNoteUsecase,
  ) : super(NotesState.initial());

  Future<void> loadInitialNotes() async {
    emit(state.copyWith(isLoading: true));

    final notes = await getNotes(0, pageSize - 1);

    emit(
      state.copyWith(
        notes: notes,
        isLoading: false,
        hasReachedMax: notes.length < pageSize,
      ),
    );
  }

  Future<void> loadMoreNotes() async {
    if (state.isLoadingMore || state.hasReachedMax) return;

    emit(state.copyWith(isLoadingMore: true));

    page++;

    final newNotes = await getNotes(
      page * pageSize,
      page * pageSize + pageSize - 1,
    );

    emit(
      state.copyWith(
        notes: [...state.notes, ...newNotes],
        isLoadingMore: false,
        hasReachedMax: newNotes.length < pageSize,
      ),
    );
  }

  //  delete cubit
  Future<void> deleteNote(String id) async {
    await deleteNoteUsecase(id);

    final updatedNotes = state.notes.where((note) => note.id != id).toList();

    emit(state.copyWith(notes: updatedNotes));
  }

  //  create note
  Future<void> createNote(
    String id,
    String title,
    String description,
    List<String> tags,
  ) async {
    await createNoteUsecase(id, title, description, tags);

    loadInitialNotes();
  }

  // update note
  Future<void> updateNote(
    String id,
    String title,
    String description,
    List<String> tags,
  ) async {
    await updateNoteUsecase(id, title, description, tags);

    loadInitialNotes();
  }
}
