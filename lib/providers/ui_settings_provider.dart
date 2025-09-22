import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UiSettingsProvider extends ChangeNotifier {
  static const _keyGrid = 'notes_grid';
  bool _grid = true;
  bool get grid => _grid;

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    _grid = prefs.getBool(_keyGrid) ?? true;
    notifyListeners();
  }

  Future<void> toggleGrid() async {
    _grid = !_grid;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyGrid, _grid);
    notifyListeners();
  }
}
