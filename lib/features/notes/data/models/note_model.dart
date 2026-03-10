import 'package:smart_note/features/notes/domain/entities/note.dart';

class NoteModel extends Note {
  @override
  final List<String> tags;

  NoteModel({
    required super.id,
    required super.title,
    required super.description,
    required super.createdDate,
    required this.tags,
  }) : super(tags: []);

  factory NoteModel.fromJson(Map<String, dynamic> json) {
    return NoteModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      createdDate: DateTime.parse(json['created_date']),
      tags: json['tags'] != null ? List<String>.from(json['tags']) : [],
    );
  }
}
