import 'package:material_ui/material_ui.dart';

import '../services/storage_service.dart';

/// Manages persisted appearance and notification preferences for Courta.
class ThemeController extends ChangeNotifier {
  ThemeController({
    StorageService? storage,
    ThemeMode initialMode = ThemeMode.system,
    double initialTextScale = 1.0,
    bool initialNotificationsEnabled = true,
  })  : _storage = storage, // ignore: prefer_initializing_formals
        _themeMode = initialMode,
        _textScale = initialTextScale,
        _notificationsEnabled = initialNotificationsEnabled;

  final StorageService? _storage;
  ThemeMode _themeMode;
  double _textScale;
  bool _notificationsEnabled;

  ThemeMode get themeMode => _themeMode;
  double get textScale => _textScale;
  bool get notificationsEnabled => _notificationsEnabled;

  /// Loads persisted theme mode, text size, and notification settings.
  Future<void> load() async {
    final saved = _storage?.getThemeMode();
    final parsed = _parseMode(saved);
    if (parsed != null) _themeMode = parsed;

    final scale = _storage?.getTextScale();
    if (scale != null && scale >= 0.8 && scale <= 1.4) {
      _textScale = scale;
    }

    final notif = _storage?.getNotificationsEnabled();
    if (notif != null) {
      _notificationsEnabled = notif;
    }

    notifyListeners();
  }

  /// Updates the active theme mode and persists it when storage is available.
  Future<void> setThemeMode(ThemeMode mode) async {
    if (_themeMode == mode) return;
    _themeMode = mode;
    notifyListeners();
    await _storage?.setThemeMode(mode.name);
  }

  /// Updates the global text scale factor and persists it.
  Future<void> setTextScale(double scale) async {
    if (_textScale == scale) return;
    _textScale = scale;
    notifyListeners();
    await _storage?.setTextScale(scale);
  }

  /// Toggles daily learning reminder notifications and persists the preference.
  Future<void> setNotificationsEnabled(bool enabled) async {
    if (_notificationsEnabled == enabled) return;
    _notificationsEnabled = enabled;
    notifyListeners();
    await _storage?.setNotificationsEnabled(enabled);
  }

  /// Human-readable label for the current [themeMode].
  String get modeLabel => switch (_themeMode) {
        ThemeMode.system => 'System default',
        ThemeMode.light => 'Light',
        ThemeMode.dark => 'Dark',
      };

  /// Human-readable label for the current [textScale].
  String get textScaleLabel {
    if (_textScale <= 0.92) return 'Small';
    if (_textScale >= 1.1) return 'Large';
    return 'Normal';
  }

  static ThemeMode? _parseMode(String? raw) {
    return switch (raw) {
      'system' => ThemeMode.system,
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => null,
    };
  }
}
