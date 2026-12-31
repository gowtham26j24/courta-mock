import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'providers/progress_controller.dart';
import 'providers/saved_terms_controller.dart';
import 'providers/theme_controller.dart';
import 'services/storage_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  ThemeController themeController;
  SavedTermsController savedTermsController;
  ProgressController progressController;
  StorageService? storage;
  var onboardingCompleted = false;

  try {
    storage = await StorageService.init();
    onboardingCompleted = storage.isOnboardingComplete();
    themeController = ThemeController(storage: storage);
    await themeController.load();
    savedTermsController = SavedTermsController(storage: storage)..load();
    progressController = ProgressController(storage: storage)..load();
  } catch (_) {
    themeController = ThemeController();
    savedTermsController = SavedTermsController();
    progressController = ProgressController();
  }

  runApp(
    CourtaApp(
      themeController: themeController,
      savedTermsController: savedTermsController,
      progressController: progressController,
      onboardingCompleted: onboardingCompleted,
      onOnboardingComplete: () async {
        await storage?.setOnboardingComplete(true);
      },
    ),
  );
}
