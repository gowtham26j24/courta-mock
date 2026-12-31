import 'package:material_ui/material_ui.dart';

/// Curated brand color tokens for Courta (light and dark surfaces).
abstract final class AppColors {
  // Brand core
  static const Color primary = Color(0xFF1E3A5F);
  static const Color primaryDark = Color(0xFF9CC3F5);
  static const Color secondary = Color(0xFF2A7B7C);
  static const Color secondaryDark = Color(0xFF7CCFD0);
  static const Color accent = Color(0xFFC88A2E);
  static const Color accentDark = Color(0xFFF0C070);

  // Light surfaces & borders
  static const Color lightBackground = Color(0xFFF5F7FA);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceMuted = Color(0xFFECF0F5);
  static const Color lightBorder = Color(0xFFDDE3EC);
  static const Color lightTextPrimary = Color(0xFF111827);
  static const Color lightTextSecondary = Color(0xFF526071);

  // Dark surfaces & borders
  static const Color darkBackground = Color(0xFF0E141B);
  static const Color darkSurface = Color(0xFF161F29);
  static const Color darkSurfaceMuted = Color(0xFF1E2936);
  static const Color darkBorder = Color(0xFF2A3646);
  static const Color darkTextPrimary = Color(0xFFE9EEF5);
  static const Color darkTextSecondary = Color(0xFF9BA8B8);

  // Semantic accents
  static const Color success = Color(0xFF1F7A54);
  static const Color successDark = Color(0xFF6DD4A6);
  static const Color warning = Color(0xFFB7791F);
  static const Color error = Color(0xFFC53030);

  /// Maps a light-mode brand accent token to a readable dark-mode counterpart.
  static Color resolveAccent(Color lightAccent, Brightness brightness) {
    if (brightness == Brightness.light) return lightAccent;
    if (lightAccent == primary) return primaryDark;
    if (lightAccent == secondary) return secondaryDark;
    if (lightAccent == accent) return accentDark;
    if (lightAccent == success) return successDark;
    return lightAccent;
  }

  /// Readable foreground color placed on top of a resolved accent surface.
  static Color onAccent(Brightness brightness) {
    return brightness == Brightness.dark ? darkBackground : Colors.white;
  }
}
