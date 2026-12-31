import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'providers/theme_controller.dart';
import 'services/storage_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  ThemeController themeController;
  StorageService? storage;
  var onboardingCompleted = false;

  try {
    storage = await StorageService.init();
    onboardingCompleted = storage.isOnboardingComplete();
    themeController = ThemeController(storage: storage);
    await themeController.load();
  } catch (_) {
    themeController = ThemeController();
  }

  runApp(
    CourtaApp(
      themeController: themeController,
      onboardingCompleted: onboardingCompleted,
      onOnboardingComplete: () async {
        await storage?.setOnboardingComplete(true);
      },
    ),
  );
}
