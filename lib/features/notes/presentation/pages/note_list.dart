import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_note/core/constants/colors.dart';
import 'package:smart_note/core/constants/strings.dart';
import 'package:smart_note/core/navigation/app_routes.dart';
import 'package:smart_note/core/widgets/app_button.dart';
import 'package:smart_note/core/widgets/network_indicator.dart';
import 'package:smart_note/features/notes/presentation/bloc/notes_cubit.dart';
import 'package:smart_note/features/notes/presentation/bloc/notes_state.dart';
import 'package:smart_note/features/notes/presentation/widgets/add_edit_note_dialog.dart';
import 'package:smart_note/features/notes/presentation/widgets/delete_confirm_dialog.dart';
import 'package:smart_note/features/notes/presentation/widgets/note_card.dart';

class NoteList extends StatefulWidget {
  const NoteList({super.key});

  @override
  State<NoteList> createState() => _NoteListState();
}

class _NoteListState extends State<NoteList> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    context.read<NotesCubit>().loadInitialNotes();

    _scrollController.addListener(() {
      if (_scrollController.position.pixels >
          _scrollController.position.maxScrollExtent - 200) {
        context.read<NotesCubit>().loadMoreNotes();
      }
    });
  }

  @override
  void dispose() {
    super.dispose();
    _scrollController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            const NetworkIndicator(),

            /// AI Summary Button
            Padding(
              padding: const EdgeInsets.all(16),
              child: AppButton(
                title: AppStrings.aiSummaryGenerator,

                onPressed: () {
                  Navigator.pushNamed(context, Routes.aiSummaryGenerator);
                },
              ),
            ),
            Expanded(
              child: BlocBuilder<NotesCubit, NotesState>(
                builder: (context, state) {
                  if (state.isLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  return ListView.builder(
                    controller: _scrollController,
                    itemCount:
                        state.notes.length + (state.isLoadingMore ? 1 : 0),
                    itemBuilder: (context, index) {
                      if (index >= state.notes.length) {
                        return const Padding(
                          padding: EdgeInsets.all(16),
                          child: Center(child: CircularProgressIndicator()),
                        );
                      }

                      final note = state.notes[index];

                      return NoteCard(
                        title: note.title,
                        description: note.description,
                        tags: note.tags,
                        onEdit: () {
                          showAddEditNoteDialog(context, note: note);
                        },
                        onDelete: () async {
                          final confirm = await showDeleteConfirmDialog(
                            context,
                          );

                          if (confirm == true) {
                            context.read<NotesCubit>().deleteNote(note.id);
                          }
                        },
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showAddEditNoteDialog(context);
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
