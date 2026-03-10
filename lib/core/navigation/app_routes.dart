import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_note/core/di/service_locator.dart';
import 'package:smart_note/features/ai/presentation/pages/ai_summary_generator.dart';
import 'package:smart_note/features/notes/presentation/bloc/notes_cubit.dart';
import 'package:smart_note/features/notes/presentation/pages/note_list.dart';

class Routes {
  static const String noteList = '/noteList';
  static const String aiSummaryGenerator = '/aiSummaryGenerator';
}

Route<dynamic>? onGenerateRoute(RouteSettings settings) {
  switch (settings.name) {
    case Routes.noteList:
      return MaterialPageRoute(
        builder: (_) => BlocProvider(
          create: (_) => sl<NotesCubit>(),
          child: const NoteList(),
        ),
      );
    case Routes.aiSummaryGenerator:
      return MaterialPageRoute(builder: (_) => const AiSummaryGenerator());

    default:
      return null;
  }
}
