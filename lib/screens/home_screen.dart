import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../providers/note_provider.dart';
import '../providers/folder_provider.dart';
import '../providers/theme_provider.dart';
import '../providers/ui_settings_provider.dart';
import '../core/widgets/app_note_card.dart';

import 'add_note_screen.dart';
import 'folders_screen.dart';
import 'login_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String? _selectedFolderId;

  Future<void> _logout() async {
    final sp = await SharedPreferences.getInstance();
    await sp.remove('email');
    if (!mounted) return;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final noteProv = context.watch<NoteProvider>();
    final folderProv = context.watch<FolderProvider>();
    final notes = noteProv.notesByFolder(_selectedFolderId);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notes'),
        actions: [
          // ✅ زرار التبديل
          Builder(
            builder: (context) {
              final ui = context.watch<UiSettingsProvider>();
              return IconButton(
                tooltip: ui.grid ? 'List view' : 'Grid view',
                icon: Icon(ui.grid ? Icons.view_list : Icons.grid_view),
                onPressed: () =>
                    context.read<UiSettingsProvider>().toggleGrid(),
              );
            },
          ),
          // ✅ الثيم
          PopupMenuButton<String>(
            onSelected: (val) async {
              final tp = context.read<ThemeProvider>();
              if (val == 'system') await tp.setThemeMode(ThemeMode.system);
              if (val == 'light') await tp.setThemeMode(ThemeMode.light);
              if (val == 'dark') await tp.setThemeMode(ThemeMode.dark);
            },
            itemBuilder: (_) => const [
              PopupMenuItem(value: 'system', child: Text('Theme: System')),
              PopupMenuItem(value: 'light', child: Text('Theme: Light')),
              PopupMenuItem(value: 'dark', child: Text('Theme: Dark')),
            ],
            icon: const Icon(Icons.color_lens_outlined),
          ),
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const FoldersScreen()),
              );
            },
            icon: const Icon(Icons.create_new_folder_outlined),
            tooltip: 'Manage Folders',
          ),
          IconButton(
            onPressed: _logout,
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
          ),
        ],
      ),

      body: Column(
        children: [
          // ✅ فلتر بالفولدر
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: Row(
              children: [
                const Text('Folder:'),
                const SizedBox(width: 8),
                DropdownButton<String?>(
                  value: _selectedFolderId,
                  hint: const Text('All'),
                  items: [
                    const DropdownMenuItem(value: null, child: Text('All')),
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
                  onChanged: (v) => setState(() => _selectedFolderId = v),
                ),
              ],
            ),
          ),

          Expanded(
            child: Consumer<UiSettingsProvider>(
              builder: (context, ui, _) {
                if (ui.grid) {
                  // ✅ GridView
                  return GridView.builder(
                    padding: const EdgeInsets.all(8),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2, // اتنين جنب بعض
                          childAspectRatio: 3 / 2,
                        ),
                    itemCount: notes.length,
                    itemBuilder: (_, i) {
                      final note = notes[i];
                      return AppNoteCard(
                        note: note,
                        onEdit: () async {
                          await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  AddNoteScreen(editIndex: i, existing: note),
                            ),
                          );
                        },
                        onDelete: () => noteProv.deleteAt(i),
                      );
                    },
                  );
                } else {
                  // ✅ ListView (كارت واحد في الصف)
                  return ListView.builder(
                    itemCount: notes.length,
                    itemBuilder: (_, i) {
                      final note = notes[i];
                      return AppNoteCard(
                        note: note,
                        onEdit: () async {
                          await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  AddNoteScreen(editIndex: i, existing: note),
                            ),
                          );
                        },
                        onDelete: () => noteProv.deleteAt(i),
                      );
                    },
                  );
                }
              },
            ),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        tooltip: 'Add Note',
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddNoteScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
