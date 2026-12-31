import 'package:material_ui/material_ui.dart';

import '../providers/theme_controller.dart';
import '../screens/app_shell.dart';
import '../screens/splash_screen.dart';

/// Centralized route names and transitions for top-level navigation.
abstract final class AppRoutes {
  static const String splash = '/';
  static const String home = '/home';

  static Route<dynamic> onGenerateRoute(
    RouteSettings settings, {
    required ThemeController themeController,
  }) {
    switch (settings.name) {
      case home:
        return PageRouteBuilder<void>(
          settings: settings,
          transitionDuration: const Duration(milliseconds: 450),
          reverseTransitionDuration: const Duration(milliseconds: 300),
          pageBuilder: (_, _, _) =>
              AppShell(themeController: themeController),
          transitionsBuilder: (_, animation, _, child) {
            final curved = CurvedAnimation(
              parent: animation,
              curve: Curves.easeOutCubic,
            );
            return FadeTransition(
              opacity: curved,
              child: ScaleTransition(
                scale: Tween<double>(begin: 0.985, end: 1.0).animate(curved),
                child: child,
              ),
            );
          },
        );
      case splash:
      default:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const SplashScreen(),
        );
    }
  }
}
