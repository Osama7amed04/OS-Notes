import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/theme_provider.dart';
import 'providers/folder_provider.dart';
import 'providers/note_provider.dart';
import 'providers/ui_settings_provider.dart';
import 'core/app_theme.dart';

import 'database/database_helper.dart';

import 'screens/splash_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await DatabaseHelper.instance.database;

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final themeProvider = ThemeProvider();
  final folderProvider = FolderProvider();
  final noteProvider = NoteProvider();
  final uiSettingsProvider = UiSettingsProvider();

  @override
  void initState() {
    super.initState();
    themeProvider.load();
    folderProvider.init().then((_) {
      noteProvider.init();
    });
    uiSettingsProvider.load();
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: themeProvider),
        ChangeNotifierProvider.value(value: folderProvider),
        ChangeNotifierProvider.value(value: noteProvider),
        ChangeNotifierProvider.value(value: uiSettingsProvider),
      ],
      child: Consumer<ThemeProvider>(
        builder: (_, tp, __) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Notes',
            themeMode: tp.themeMode,
            theme: AppTheme.light(),
            darkTheme: AppTheme.dark(),
            home: const SplashScreen(),
          );
        },
      ),
    );
  }
}
