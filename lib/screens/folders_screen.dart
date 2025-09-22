import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/folder_provider.dart';
import '../providers/note_provider.dart';

class FoldersScreen extends StatelessWidget {
  const FoldersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final folderProv = context.watch<FolderProvider>();
    final noteProv = context.watch<NoteProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Folders')),
      body: ListView(
        children: [
          ...folderProv.folders.map((f) => ListTile(
            leading: CircleAvatar(backgroundColor: Color(f.colorHex)),
            title: Text(f.name),
            subtitle: Text(f.id == FolderProvider.unfiledId ? 'System Folder' : f.id),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  tooltip: 'Rename',
                  icon: const Icon(Icons.edit_outlined),
                  onPressed: f.id == FolderProvider.unfiledId ? null : () async {
                    final newName = await _promptText(context, 'Rename Folder', f.name);
                    if (newName != null && newName.trim().isNotEmpty) {
                      await folderProv.rename(f.id, newName.trim());
                    }
                  },
                ),
                IconButton(
                  tooltip: 'Color',
                  icon: const Icon(Icons.color_lens_outlined),
                  onPressed: () async {
                    final newColor = await _pickColor(context, f.colorHex);
                    if (newColor != null) {
                      await folderProv.changeColor(f.id, newColor);
                    }
                  },
                ),
                IconButton(
                  tooltip: 'Delete',
                  icon: const Icon(Icons.delete_outline),
                  onPressed: f.id == FolderProvider.unfiledId ? null : () async {
                    final action = await showDialog<String>(
                      context: context,
                      builder: (_) => AlertDialog(
                        title: const Text('Delete Folder?'),
                        content: const Text('Move notes to Unfiled or delete them with the folder?'),
                        actions: [
                          TextButton(onPressed: () => Navigator.pop(context, 'cancel'), child: const Text('Cancel')),
                          TextButton(onPressed: () => Navigator.pop(context, 'move'), child: const Text('Move to Unfiled')),
                          ElevatedButton(onPressed: () => Navigator.pop(context, 'delete'), child: const Text('Delete Notes')),
                        ],
                      ),
                    );
                    if (action == 'move') {
                      await noteProv.handleFolderDeletion(f.id, moveToUnfiled: true);
                      await folderProv.delete(f.id);
                    } else if (action == 'delete') {
                      await noteProv.handleFolderDeletion(f.id, moveToUnfiled: false);
                      await folderProv.delete(f.id);
                    }
                  },
                ),
              ],
            ),
          )),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.add),
            title: const Text('Add Folder'),
            onTap: () async {
              final id = await _promptText(context, 'Folder ID (unique)', '');
              if (id == null || id.trim().isEmpty) return;
              final name = await _promptText(context, 'Folder Name', '');
              if (name == null || name.trim().isEmpty) return;
              final color = await _pickColor(context, 0xFF9E9E9E) ?? 0xFF9E9E9E;
              await folderProv.create(id.trim(), name.trim(), color);
            },
          ),
        ],
      ),
    );
  }

  Future<String?> _promptText(BuildContext context, String title, String initial) async {
    final ctrl = TextEditingController(text: initial);
    return showDialog<String?>(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(title),
        content: TextField(
          controller: ctrl,
          keyboardType: TextInputType.text,
          decoration: const InputDecoration(),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, null), child: const Text('Cancel')),
          ElevatedButton(onPressed: () => Navigator.pop(context, ctrl.text), child: const Text('OK')),
        ],
      ),
    );
  }

  Future<int?> _pickColor(BuildContext context, int initial) async {
    final palette = [0xFF9E9E9E, 0xFFFFF59D, 0xFFB3E5FC, 0xFFC8E6C9, 0xFFFFCDD2, 0xFFD1C4E9];
    return showDialog<int?>(
      context: context,
      builder: (_) => SimpleDialog(
        title: const Text('Pick folder color'),
        children: [
          Wrap(
            spacing: 8, runSpacing: 8,
            children: palette.map((c) => InkWell(
              onTap: () => Navigator.pop(context, c),
              child: Container(
                width: 32, height: 32,
                decoration: BoxDecoration(
                  color: Color(c),
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.black12),
                ),
              ),
            )).toList(),
          ),
        ],
      ),
    );
  }
}