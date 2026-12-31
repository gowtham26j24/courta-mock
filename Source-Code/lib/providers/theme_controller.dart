import 'package:material_ui/material_ui.dart';

import '../services/storage_service.dart';

/// Manages the active [ThemeMode] and optionally persists user preference.
class ThemeController extends ChangeNotifier {
  ThemeController({StorageService? storage, ThemeMode initialMode = ThemeMode.system})
      : _storage = storage,
        _themeMode = initialMode;

  final StorageService? _storage;
  ThemeMode _themeMode;

  ThemeMode get themeMode => _themeMode;

  /// Loads any previously persisted theme mode from local storage.
  Future<void> load() async {
    final saved = _storage?.getThemeMode();
    final parsed = _parseMode(saved);
    if (parsed != null && parsed != _themeMode) {
      _themeMode = parsed;
      notifyListeners();
    }
  }

  /// Updates the active theme mode and persists it when storage is available.
  Future<void> setThemeMode(ThemeMode mode) async {
    if (_themeMode == mode) return;
    _themeMode = mode;
    notifyListeners();
    await _storage?.setThemeMode(mode.name);
  }

  /// Human-readable label for the current [themeMode].
  String get modeLabel => switch (_themeMode) {
        ThemeMode.system => 'System default',
        ThemeMode.light => 'Light',
        ThemeMode.dark => 'Dark',
      };

  static ThemeMode? _parseMode(String? raw) {
    return switch (raw) {
      'system' => ThemeMode.system,
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => null,
    };
  }
}
