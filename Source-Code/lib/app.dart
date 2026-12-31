import 'package:material_ui/material_ui.dart';

import 'core/constants/app_constants.dart';
import 'providers/theme_controller.dart';
import 'routes/app_routes.dart';
import 'theme/app_theme.dart';

/// Root application widget configuring theming, routes, and adaptive state.
class CourtaApp extends StatefulWidget {
  const CourtaApp({
    super.key,
    this.themeController,
    this.initialRoute = AppRoutes.splash,
    this.onboardingCompleted = false,
    this.onOnboardingComplete,
  });

  final ThemeController? themeController;
  final String initialRoute;
  final bool onboardingCompleted;
  final Future<void> Function()? onOnboardingComplete;

  @override
  State<CourtaApp> createState() => _CourtaAppState();
}

class _CourtaAppState extends State<CourtaApp> {
  late final ThemeController _themeController;
  late final bool _ownsController;
  late bool _onboardingCompleted;

  @override
  void initState() {
    super.initState();
    _ownsController = widget.themeController == null;
    _themeController = widget.themeController ?? ThemeController();
    _onboardingCompleted = widget.onboardingCompleted;
  }

  Future<void> _handleOnboardingComplete() async {
    _onboardingCompleted = true;
    await widget.onOnboardingComplete?.call();
  }

  @override
  void dispose() {
    if (_ownsController) {
      _themeController.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _themeController,
      builder: (context, _) {
        return MaterialApp(
          title: AppConstants.appName,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: _themeController.themeMode,
          initialRoute: widget.initialRoute,
          onGenerateRoute: (settings) => AppRoutes.onGenerateRoute(
            settings,
            themeController: _themeController,
            onboardingCompleted: _onboardingCompleted,
            onOnboardingComplete: _handleOnboardingComplete,
          ),
        );
      },
    );
  }
}
