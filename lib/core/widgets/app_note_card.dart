import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/note_model.dart';
import '../../models/folder_model.dart';
import '../../providers/folder_provider.dart';

class AppNoteCard extends StatelessWidget {
  final NoteModel note;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  const AppNoteCard({
    super.key,
    required this.note,
    this.onEdit,
    this.onDelete,
  });

  String _formatDate(DateTime dt) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${dt.day.toString().padLeft(2, '0')} ${months[dt.month - 1]} ${dt.year}';
  }

  @override
  Widget build(BuildContext context) {
    final folderProv = context.watch<FolderProvider>();
    final folder = folderProv.folders.firstWhere(
      (f) => f.id == note.folderId,
      orElse: () => FolderModel(
        id: 'none',
        name: 'Unfiled',
        colorHex: 0xFF9E9E9E,
        createdAt: DateTime.now(),
      ),
    );

    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // ✅ الشريط الملون شمال
            Container(
              width: 8,
              decoration: BoxDecoration(
                color: Color(note.color),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(12),
                  bottomLeft: Radius.circular(12),
                ),
              ),
            ),

            // ✅ باقي الكارت
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // العنوان + الأكشنز
                    Row(
                      children: [
                        Expanded(
                          flex: 1,
                          child: Text(
                            note.title.isEmpty ? 'Untitled' : note.title,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: Colors.black, // 👈 أسود دايمًا
                            ),
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                          ),
                        ),
                        const SizedBox(width: 4), // مسافة صغيرة
                        // الأيكونات في Container مضغوط
                        Container(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              InkWell(
                                onTap: onEdit,
                                borderRadius: BorderRadius.circular(16),
                                child: Padding(
                                  padding: const EdgeInsets.all(6),
                                  child: Icon(
                                    Icons.edit_outlined,
                                    size: 18,
                                    color: Colors.black.withOpacity(0.7),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 2), // مسافة صغيرة جداً
                              InkWell(
                                onTap: onDelete,
                                borderRadius: BorderRadius.circular(16),
                                child: Padding(
                                  padding: const EdgeInsets.all(6),
                                  child: Icon(
                                    Icons.delete_outline,
                                    size: 18,
                                    color: Colors.red.withOpacity(0.7),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    // النص (سطر واحد)
                    const SizedBox(height: 2),
                    Text(
                      note.body,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.black,
                      ), // 👈 أسود
                    ),

                    const SizedBox(height: 4),

                    // ✅ التاريخ شمال + فولدر يمين
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Text(
                            _formatDate(note.createdAt),
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.black, // 👈 أسود
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Flexible(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              const Icon(
                                Icons.folder_outlined,
                                size: 14,
                                color: Colors.black,
                              ), // 👈 أسود
                              const SizedBox(width: 4),
                              Flexible(
                                child: Text(
                                  folder.name,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Colors.black, // 👈 أسود
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                  textAlign: TextAlign.right,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
