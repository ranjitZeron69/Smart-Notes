import 'package:flutter/material.dart';
import 'package:smart_note/core/constants/strings.dart';

class NoteCard extends StatelessWidget {
  final String title;
  final String description;
  final List<String>? tags;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const NoteCard({
    super.key,
    required this.title,
    required this.description,
    this.tags,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Note Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// Title
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 6),

                  /// Description
                  Text(
                    description,
                    style: TextStyle(fontSize: 14, color: Colors.grey[700]),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),

                  /// Tags UI
                  if (tags != null && tags!.isNotEmpty) ...[
                    const SizedBox(height: 10),

                    Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      children: tags!
                          .map(
                            (tag) => Chip(
                              label: Text(
                                tag,
                                style: const TextStyle(fontSize: 12),
                              ),
                              materialTapTargetSize:
                                  MaterialTapTargetSize.shrinkWrap,
                              visualDensity: VisualDensity.compact,
                            ),
                          )
                          .toList(),
                    ),
                  ],
                ],
              ),
            ),

            /// Popup Menu
            PopupMenuButton<String>(
              icon: const Icon(Icons.more_vert),
              onSelected: (value) {
                if (value == AppStrings.edit.toLowerCase()) {
                  onEdit();
                } else if (value == AppStrings.delete.toLowerCase()) {
                  onDelete();
                }
              },
              itemBuilder: (context) => [
                PopupMenuItem(
                  value: AppStrings.edit.toLowerCase(),
                  child: Row(
                    children: [
                      const Icon(Icons.edit, size: 20),
                      const SizedBox(width: 8),
                      Text(AppStrings.edit),
                    ],
                  ),
                ),
                PopupMenuItem(
                  value: AppStrings.delete.toLowerCase(),
                  child: Row(
                    children: [
                      const Icon(Icons.delete, size: 20, color: Colors.red),
                      const SizedBox(width: 8),
                      Text(AppStrings.delete),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
