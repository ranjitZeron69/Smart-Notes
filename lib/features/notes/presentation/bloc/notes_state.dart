import 'package:smart_note/features/notes/domain/entities/note.dart';

class NotesState {
  final List<Note> notes;
  final bool isLoading;
  final bool isLoadingMore;
  final bool hasReachedMax;
  final String? error;

  const NotesState({
    required this.notes,
    required this.isLoading,
    required this.isLoadingMore,
    required this.hasReachedMax,
    this.error,
  });

  factory NotesState.initial() {
    return const NotesState(
      notes: [],
      isLoading: false,
      isLoadingMore: false,
      hasReachedMax: false,
      error: null,
    );
  }

  NotesState copyWith({
    List<Note>? notes,
    bool? isLoading,
    bool? isLoadingMore,
    bool? hasReachedMax,
    String? error,
  }) {
    return NotesState(
      notes: notes ?? this.notes,
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      error: error,
    );
  }
}
