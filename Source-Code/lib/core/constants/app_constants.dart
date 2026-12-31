/// Application-wide constants for Courta.
abstract final class AppConstants {
  static const String appName = 'Courta';
  static const String appTagline = 'Legal literacy & court learning';
  static const String appVersion = '1.0.0';

  // Local storage keys
  static const String themeModeKey = 'courta_theme_mode';
  static const String onboardingCompleteKey = 'courta_onboarding_complete';
  static const String savedTermIdsKey = 'courta_saved_term_ids';
  static const String completedTopicIdsKey = 'courta_completed_topic_ids';
  static const String quizScoresKey = 'courta_quiz_scores';
  static const String profileNameKey = 'courta_profile_name';
  static const String profileRoleKey = 'courta_profile_role';
  static const String textScaleKey = 'courta_text_scale';
  static const String notificationsEnabledKey = 'courta_notifications_enabled';

  // Responsive layout breakpoints (logical pixels)
  static const double compactBreakpoint = 600;
  static const double expandedBreakpoint = 1024;
  static const double maxContentWidth = 1200;
}
