import 'package:get_it/get_it.dart';
import 'package:smart_note/core/services/gemini_ai_service.dart';
import 'package:smart_note/core/utils/network_utils.dart';
import 'package:smart_note/features/notes/data/datasources/notes_local_datasource.dart';
import 'package:smart_note/features/notes/data/datasources/notes_remote_datasource.dart';
import 'package:smart_note/features/notes/data/repositories/notes_repository_impl.dart';
import 'package:smart_note/features/notes/domain/repositories/notes_repository.dart';
import 'package:smart_note/features/notes/domain/usecases/create_note.dart';
import 'package:smart_note/features/notes/domain/usecases/delete_note.dart';
import 'package:smart_note/features/notes/domain/usecases/get_notes.dart';
import 'package:smart_note/features/notes/domain/usecases/update_note.dart';
import 'package:smart_note/features/notes/presentation/bloc/notes_cubit.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final sl = GetIt.instance;

Future<void> init() async {
  /// Supabase Client
  sl.registerLazySingleton<SupabaseClient>(() => Supabase.instance.client);

  /// Datasource
  sl.registerLazySingleton<NotesRemoteDatasource>(
    () => NotesRemoteDatasourceImpl(sl()),
  );

  /// Repository
  sl.registerLazySingleton<NotesRepository>(
    () => NotesRepositoryImpl(sl(), sl(), sl()),
  );

  /// Usecase
  sl.registerLazySingleton(() => GetNotes(sl()));

  /// Cubit
  sl.registerFactory(() => NotesCubit(sl(), sl(), sl(), sl()));

  sl.registerLazySingleton(() => DeleteNote(sl()));

  sl.registerLazySingleton(() => CreateNote(sl()));
  sl.registerLazySingleton(() => UpdateNote(sl()));
  sl.registerLazySingleton(() => NetworkUtils());
  sl.registerLazySingleton<NotesLocalDatasource>(
    () => NotesLocalDatasourceImpl(),
  );
  sl.registerLazySingleton(() => GeminiAIService());
}
