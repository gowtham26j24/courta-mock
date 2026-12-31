import 'package:shared_preferences/shared_preferences.dart';

import '../core/constants/app_constants.dart';

/// Lightweight local key-value storage wrapper backed by [SharedPreferences].
class StorageService {
  StorageService(this._prefs);

  final SharedPreferences _prefs;

  /// Creates and initializes a [StorageService] instance.
  static Future<StorageService> init() async {
    final prefs = await SharedPreferences.getInstance();
    return StorageService(prefs);
  }

  /// Reads the stored theme mode name (`system`, `light`, or `dark`).
  String? getThemeMode() => _prefs.getString(AppConstants.themeModeKey);

  /// Persists the selected theme mode name.
  Future<bool> setThemeMode(String mode) =>
      _prefs.setString(AppConstants.themeModeKey, mode);
}
