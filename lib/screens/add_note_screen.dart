import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/note_model.dart';
import '../providers/note_provider.dart';
import '../providers/folder_provider.dart';

class AddNoteScreen extends StatefulWidget {
  final int? editIndex;
  final NoteModel? existing;
  const AddNoteScreen({super.key, this.editIndex, this.existing});

  @override
  State<AddNoteScreen> createState() => _AddNoteScreenState();
}

class _AddNoteScreenState extends State<AddNoteScreen> {
  final _titleCtrl = TextEditingController();
  final _bodyCtrl = TextEditingController();
  int _color = 0xFFFFFFFF;
  String? _folderId;

  final List<int> availableColors = [
    0xFFFFFFFF, // White
    0xFFFFF59D, // Yellow
    0xFFB3E5FC, // Light Blue
    0xFFC8E6C9, // Green
    0xFFFFCDD2, // Pink
    0xFFD1C4E9, // Purple
    0xFFFFAB91, // Orange
    0xFF80DEEA, // Cyan
    0xFFDCEDC8, // Light Green
    0xFFFFF176, // Light Yellow
    0xFFEF9A9A, // Red
    0xFF90CAF9, // Blue
    0xFFB39DDB, // Deep Purple
    0xFFFFE082, // Amber
    0xFF80CBC4, // Teal
  ];

  @override
  void initState() {
    super.initState();
    final n = widget.existing;
    if (n != null) {
      _titleCtrl.text = n.title;
      _bodyCtrl.text = n.body;
      _color = n.color;
      _folderId = n.folderId;
    }
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _bodyCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final noteProv = context.watch<NoteProvider>();
    final folderProv = context.watch<FolderProvider>();

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.editIndex == null ? 'Add Note' : 'Edit Note'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: _titleCtrl,
                keyboardType: TextInputType.text,
                decoration: const InputDecoration(labelText: 'Title'),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _bodyCtrl,
                keyboardType: TextInputType.text,
                decoration: const InputDecoration(labelText: 'Body'),
                maxLines: 6,
              ),
              const SizedBox(height: 8),
              DropdownButtonFormField<String?>(
                value: _folderId,
                items: [
                  const DropdownMenuItem(value: null, child: Text('Unfiled')),
                  ...folderProv.folders.map(
                    (f) => DropdownMenuItem(
                      value: f.id,
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 6,
                            backgroundColor: Color(f.colorHex),
                          ),
                          const SizedBox(width: 8),
                          Text(f.name),
                        ],
                      ),
                    ),
                  ),
                ],
                onChanged: (v) => setState(() => _folderId = v),
                decoration: const InputDecoration(labelText: 'Folder'),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  const Text('Color:'),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: () async {
                      final picked = await showDialog<int>(
                        context: context,
                        builder: (_) => SimpleDialog(
                          title: const Text('Pick a color'),
                          children: [
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: availableColors
                                  .map(
                                    (c) => InkWell(
                                      onTap: () => Navigator.pop(context, c),
                                      child: Container(
                                        width: 36,
                                        height: 36,
                                        decoration: BoxDecoration(
                                          color: Color(c),
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                            color: Colors.black12,
                                          ),
                                        ),
                                      ),
                                    ),
                                  )
                                  .toList(),
                            ),
                          ],
                        ),
                      );
                      if (picked != null) setState(() => _color = picked);
                    },
                    child: Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        color: Color(_color),
                        borderRadius: BorderRadius.circular(4),
                        border: Border.all(color: Colors.black12),
                      ),
                    ),
                  ),
                  const Spacer(),
                  ElevatedButton(
                    onPressed: () async {
                      if (_titleCtrl.text.trim().isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Title is required')),
                        );
                        return;
                      }
                      final isEdit = widget.editIndex != null;
                      final now = DateTime.now();
                      final note = NoteModel(
                        title: _titleCtrl.text.trim(),
                        body: _bodyCtrl.text.trim(),
                        createdAt: isEdit
                            ? (widget.existing?.createdAt ?? now)
                            : now,
                        color: _color,
                        folderId: _folderId,
                        isCompleted: widget.existing?.isCompleted ?? false,
                      );
                      if (isEdit) {
                        await noteProv.updateAt(widget.editIndex!, note);
                      } else {
                        await noteProv.add(note);
                      }
                      if (mounted) Navigator.pop(context);
                    },
                    child: Text(widget.editIndex == null ? 'Save' : 'Update'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
