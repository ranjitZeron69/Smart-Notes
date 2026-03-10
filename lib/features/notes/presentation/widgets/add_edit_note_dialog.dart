import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_note/core/constants/strings.dart';
import 'package:smart_note/core/widgets/common_text_field.dart';
import 'package:smart_note/features/notes/domain/entities/note.dart';
import 'package:smart_note/features/notes/presentation/bloc/notes_cubit.dart';
import 'package:uuid/uuid.dart';

Future<void> showAddEditNoteDialog(BuildContext context, {Note? note}) async {
  final titleController = TextEditingController(text: note?.title ?? '');

  final descriptionController = TextEditingController(
    text: note?.description ?? '',
  );

  final tagsController = TextEditingController(
    text: note?.tags.join(',') ?? '',
  );

  final isEdit = note != null;

  await showDialog(
    context: context,
    builder: (_) {
      return AlertDialog(
        title: Text(isEdit ? AppStrings.editNote : AppStrings.addNote),
        content: SingleChildScrollView(
          child: Column(
            children: [
              /// Title
              CommonTextField(
                controller: titleController,
                hint: AppStrings.enterTitle,
              ),

              const SizedBox(height: 12),

              /// Description
              CommonTextField(
                controller: descriptionController,
                hint: AppStrings.enterDescription,
                maxLines: 3,
              ),

              const SizedBox(height: 12),

              /// Tags
              CommonTextField(
                controller: tagsController,
                hint: AppStrings.addTagsOptional,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(AppStrings.cancel),
          ),

          ElevatedButton(
            onPressed: () {
              final tags = tagsController.text.isEmpty
                  ? <String>[]
                  : tagsController.text
                        .split(',')
                        .map((e) => e.trim())
                        .toList();

              if (isEdit) {
                context.read<NotesCubit>().updateNote(
                  note.id,
                  titleController.text,
                  descriptionController.text,
                  tags,
                );
              } else {
                context.read<NotesCubit>().createNote(
                  Uuid().v4(),
                  titleController.text,
                  descriptionController.text,
                  tags,
                );
              }

              Navigator.pop(context);
            },
            child: Text(isEdit ? AppStrings.update : AppStrings.create),
          ),
        ],
      );
    },
  );
}
