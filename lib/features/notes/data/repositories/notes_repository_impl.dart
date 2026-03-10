import 'package:smart_note/core/utils/network_utils.dart';
import 'package:smart_note/features/notes/data/datasources/notes_local_datasource.dart';
import 'package:smart_note/features/notes/data/datasources/notes_remote_datasource.dart';
import 'package:smart_note/features/notes/domain/entities/note.dart';
import 'package:smart_note/features/notes/domain/repositories/notes_repository.dart';

class NotesRepositoryImpl implements NotesRepository {
  final NotesRemoteDatasource remoteDatasource;
  final NetworkUtils networkInfo;
  final NotesLocalDatasource localDatasource;

  NotesRepositoryImpl(
    this.remoteDatasource,
    this.networkInfo,
    this.localDatasource,
  );

  @override
  Future<List<Note>> getNotes(int start, int end) async {
    final connected = await networkInfo.isConnected;

    if (connected) {
      final remoteNotes = await remoteDatasource.getNotes(start, end);

      /// cache remote notes locally
      await localDatasource.cacheNotes(remoteNotes);

      return remoteNotes;
    } else {
      /// offline → load from SQLite
      return await localDatasource.getCachedNotes();
    }
  }

  @override
  Future<void> createNote(
    String id,
    String title,
    String description,
    List<String> tags,
  ) async {
    final connected = await networkInfo.isConnected;

    if (connected) {
      /// save in Supabase
      await remoteDatasource.createNote(id, title, description, tags);

      /// cache locally
      await localDatasource.insertNote(id, title, description, tags);
    } else {
      /// offline → save only locally
      await localDatasource.insertNote(id, title, description, tags);
    }
  }

  @override
  Future<void> updateNote(
    String id,
    String title,
    String description,
    List<String> tags,
  ) async {
    final connected = await networkInfo.isConnected;

    if (connected) {
      /// update in Supabase
      await remoteDatasource.updateNote(id, title, description, tags);

      /// update locally
      await localDatasource.updateNote(id, title, description, tags);
    } else {
      /// offline → update only locally
      await localDatasource.updateNote(id, title, description, tags);
    }
  }

  @override
  Future<void> deleteNote(String id) async {
    final connected = await networkInfo.isConnected;

    if (connected) {
      /// delete from Supabase
      await remoteDatasource.deleteNote(id);

      /// delete locally
      await localDatasource.deleteNote(id);
    } else {
      /// offline → delete only locally
      await localDatasource.deleteNote(id);
    }
  }
}
