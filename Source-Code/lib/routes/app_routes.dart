import 'package:material_ui/material_ui.dart';

import '../providers/theme_controller.dart';
import '../screens/app_shell.dart';
import '../screens/onboarding_screen.dart';
import '../screens/splash_screen.dart';

/// Centralized route names and transitions for top-level navigation.
abstract final class AppRoutes {
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String home = '/home';

  static Route<dynamic> onGenerateRoute(
    RouteSettings settings, {
    required ThemeController themeController,
    bool onboardingCompleted = false,
    Future<void> Function()? onOnboardingComplete,
  }) {
    switch (settings.name) {
      case home:
        return _buildFadeScaleRoute(
          settings,
          AppShell(themeController: themeController),
        );
      case onboarding:
        return _buildFadeScaleRoute(
          settings,
          OnboardingScreen(onComplete: onOnboardingComplete),
        );
      case splash:
      default:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => SplashScreen(
            nextRoute: onboardingCompleted ? home : onboarding,
          ),
        );
    }
  }

  static PageRouteBuilder<void> _buildFadeScaleRoute(
    RouteSettings settings,
    Widget page,
  ) {
    return PageRouteBuilder<void>(
      settings: settings,
      transitionDuration: const Duration(milliseconds: 420),
      reverseTransitionDuration: const Duration(milliseconds: 280),
      pageBuilder: (_, _, _) => page,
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
  }
}
