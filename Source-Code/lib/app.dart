import 'package:material_ui/material_ui.dart';

import 'core/constants/app_constants.dart';
import 'providers/profile_controller.dart';
import 'providers/progress_controller.dart';
import 'providers/saved_terms_controller.dart';
import 'providers/theme_controller.dart';
import 'routes/app_routes.dart';
import 'theme/app_theme.dart';

/// Root application widget configuring theming, routes, and adaptive state.
class CourtaApp extends StatefulWidget {
  const CourtaApp({
    super.key,
    this.themeController,
    this.savedTermsController,
    this.progressController,
    this.profileController,
    this.initialRoute = AppRoutes.splash,
    this.onboardingCompleted = false,
    this.onOnboardingComplete,
  });

  final ThemeController? themeController;
  final SavedTermsController? savedTermsController;
  final ProgressController? progressController;
  final ProfileController? profileController;
  final String initialRoute;
  final bool onboardingCompleted;
  final Future<void> Function()? onOnboardingComplete;

  @override
  State<CourtaApp> createState() => _CourtaAppState();
}

class _CourtaAppState extends State<CourtaApp> {
  late final ThemeController _themeController;
  late final SavedTermsController _savedTermsController;
  late final ProgressController _progressController;
  late final ProfileController _profileController;
  late final bool _ownsThemeController;
  late final bool _ownsSavedController;
  late final bool _ownsProgressController;
  late final bool _ownsProfileController;
  late bool _onboardingCompleted;

  @override
  void initState() {
    super.initState();
    _ownsThemeController = widget.themeController == null;
    _ownsSavedController = widget.savedTermsController == null;
    _ownsProgressController = widget.progressController == null;
    _ownsProfileController = widget.profileController == null;
    _themeController = widget.themeController ?? ThemeController();
    _savedTermsController =
        widget.savedTermsController ?? SavedTermsController();
    _progressController = widget.progressController ?? ProgressController();
    _profileController = widget.profileController ?? ProfileController();
    _onboardingCompleted = widget.onboardingCompleted;
  }

  Future<void> _handleOnboardingComplete() async {
    _onboardingCompleted = true;
    await widget.onOnboardingComplete?.call();
  }

  @override
  void dispose() {
    if (_ownsThemeController) _themeController.dispose();
    if (_ownsSavedController) _savedTermsController.dispose();
    if (_ownsProgressController) _progressController.dispose();
    if (_ownsProfileController) _profileController.dispose();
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
          builder: (context, child) {
            return MediaQuery(
              data: MediaQuery.of(context).copyWith(
                textScaler: TextScaler.linear(_themeController.textScale),
              ),
              child: child ?? const SizedBox.shrink(),
            );
          },
          initialRoute: widget.initialRoute,
          onGenerateRoute: (settings) => AppRoutes.onGenerateRoute(
            settings,
            themeController: _themeController,
            savedTermsController: _savedTermsController,
            progressController: _progressController,
            profileController: _profileController,
            onboardingCompleted: _onboardingCompleted,
            onOnboardingComplete: _handleOnboardingComplete,
          ),
        );
      },
    );
  }
}
