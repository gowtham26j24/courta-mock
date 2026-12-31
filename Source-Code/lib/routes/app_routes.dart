import 'package:material_ui/material_ui.dart';

import '../providers/theme_controller.dart';
import '../screens/app_shell.dart';

/// Centralized route names and factory for top-level navigation.
abstract final class AppRoutes {
  static const String home = '/';

  static Route<dynamic> onGenerateRoute(
    RouteSettings settings, {
    required ThemeController themeController,
  }) {
    switch (settings.name) {
      case home:
      default:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => AppShell(themeController: themeController),
        );
    }
  }
}
