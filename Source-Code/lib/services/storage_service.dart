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

  /// Whether the user has already completed or skipped onboarding.
  bool isOnboardingComplete() =>
      _prefs.getBool(AppConstants.onboardingCompleteKey) ?? false;

  /// Persists the onboarding completion flag.
  Future<bool> setOnboardingComplete(bool value) =>
      _prefs.setBool(AppConstants.onboardingCompleteKey, value);

  /// Reads the list of saved/bookmarked term IDs.
  List<String> getSavedTermIds() =>
      _prefs.getStringList(AppConstants.savedTermIdsKey) ?? const [];

  /// Persists the list of saved/bookmarked term IDs.
  Future<bool> setSavedTermIds(List<String> ids) =>
      _prefs.setStringList(AppConstants.savedTermIdsKey, ids);

  /// Reads the list of completed topic IDs.
  List<String> getCompletedTopicIds() =>
      _prefs.getStringList(AppConstants.completedTopicIdsKey) ?? const [];

  /// Persists the list of completed topic IDs.
  Future<bool> setCompletedTopicIds(List<String> ids) =>
      _prefs.setStringList(AppConstants.completedTopicIdsKey, ids);

  /// Reads saved quiz score records (encoded as `"score/total"`).
  List<String> getQuizScores() =>
      _prefs.getStringList(AppConstants.quizScoresKey) ?? const [];

  /// Persists quiz score records.
  Future<bool> setQuizScores(List<String> scores) =>
      _prefs.setStringList(AppConstants.quizScoresKey, scores);

  /// Reads the learner's display name.
  String? getProfileName() => _prefs.getString(AppConstants.profileNameKey);

  /// Persists the learner's display name.
  Future<bool> setProfileName(String name) =>
      _prefs.setString(AppConstants.profileNameKey, name);

  /// Reads the learner's role or bio subtitle.
  String? getProfileRole() => _prefs.getString(AppConstants.profileRoleKey);

  /// Persists the learner's role or bio subtitle.
  Future<bool> setProfileRole(String role) =>
      _prefs.setString(AppConstants.profileRoleKey, role);

  /// Reads the saved text size scale factor (defaults to 1.0).
  double getTextScale() => _prefs.getDouble(AppConstants.textScaleKey) ?? 1.0;

  /// Persists the selected text size scale factor.
  Future<bool> setTextScale(double scale) =>
      _prefs.setDouble(AppConstants.textScaleKey, scale);

  /// Reads whether daily learning reminder notifications are enabled.
  bool getNotificationsEnabled() =>
      _prefs.getBool(AppConstants.notificationsEnabledKey) ?? true;

  /// Persists the daily learning reminder preference.
  Future<bool> setNotificationsEnabled(bool enabled) =>
      _prefs.setBool(AppConstants.notificationsEnabledKey, enabled);
}
