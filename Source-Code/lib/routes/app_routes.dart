import 'package:material_ui/material_ui.dart';

import '../core/data/courta_data.dart';
import '../models/learning_item.dart';
import '../providers/profile_controller.dart';
import '../providers/progress_controller.dart';
import '../providers/saved_terms_controller.dart';
import '../providers/theme_controller.dart';
import '../screens/app_shell.dart';
import '../screens/category_detail_screen.dart';
import '../screens/court_procedure_screen.dart';
import '../screens/court_structure_screen.dart';
import '../screens/court_terms_screen.dart';
import '../screens/flashcards_screen.dart';
import '../screens/legal_rights_screen.dart';
import '../screens/onboarding_screen.dart';
import '../screens/progress_screen.dart';
import '../screens/quiz_screen.dart';
import '../screens/real_life_examples_screen.dart';
import '../screens/responsibilities_screen.dart';
import '../screens/scenarios_screen.dart';
import '../screens/splash_screen.dart';
import '../screens/term_detail_screen.dart';

/// Centralized route names and transitions for top-level navigation.
abstract final class AppRoutes {
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String home = '/home';
  static const String categoryDetail = '/category';
  static const String courtTerms = '/court-terms';
  static const String courtStructure = '/court-structure';
  static const String courtProcedure = '/court-procedure';
  static const String legalRights = '/legal-rights';
  static const String responsibilities = '/responsibilities';
  static const String termDetail = '/term-detail';
  static const String quiz = '/quiz';
  static const String progress = '/progress';
  static const String flashcards = '/flashcards';
  static const String realLifeExamples = '/real-life-examples';
  static const String scenarios = '/scenarios';

  static Route<dynamic> onGenerateRoute(
    RouteSettings settings, {
    required ThemeController themeController,
    required SavedTermsController savedTermsController,
    required ProgressController progressController,
    required ProfileController profileController,
    bool onboardingCompleted = false,
    Future<void> Function()? onOnboardingComplete,
  }) {
    switch (settings.name) {
      case home:
        return _buildFadeScaleRoute(
          settings,
          AppShell(
            themeController: themeController,
            savedTermsController: savedTermsController,
            progressController: progressController,
            profileController: profileController,
          ),
        );
      case onboarding:
        return _buildFadeScaleRoute(
          settings,
          OnboardingScreen(onComplete: onOnboardingComplete),
        );
      case categoryDetail:
        final category = settings.arguments is LearningCategory
            ? settings.arguments! as LearningCategory
            : CourtaData.categories.first;
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => CategoryDetailScreen(category: category),
        );
      case courtTerms:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => CourtTermsScreen(
            savedTermsController: savedTermsController,
          ),
        );
      case courtStructure:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const CourtStructureScreen(),
        );
      case courtProcedure:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const CourtProcedureScreen(),
        );
      case legalRights:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const LegalRightsScreen(),
        );
      case responsibilities:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const ResponsibilitiesScreen(),
        );
      case termDetail:
        final entry = settings.arguments is LearningEntry
            ? settings.arguments! as LearningEntry
            : CourtaData.termOfTheDay;
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => TermDetailScreen(
            entry: entry,
            savedTermsController: savedTermsController,
            progressController: progressController,
          ),
        );
      case quiz:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => QuizScreen(
            progressController: progressController,
          ),
        );
      case progress:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => ProgressScreen(
            progressController: progressController,
          ),
        );
      case flashcards:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const FlashcardsScreen(),
        );
      case realLifeExamples:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const RealLifeExamplesScreen(),
        );
      case scenarios:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const ScenariosScreen(),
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
