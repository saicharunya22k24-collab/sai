import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'core/app_localizations.dart';
import 'providers/locale_controller.dart';
import 'screens/onboarding_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  bool hasCompletedOnboarding = false;
  String initialLanguageCode = AppLocalizations.defaultLanguageCode;
  try {
    final prefs = await SharedPreferences.getInstance();
    hasCompletedOnboarding = prefs.getBool(OnboardingScreen.storageKey) ?? false;
    initialLanguageCode = AppLocalizations.normalizeCode(
      prefs.getString(LocaleController.storageKey),
    );
  } catch (_) {
    hasCompletedOnboarding = false;
    initialLanguageCode = AppLocalizations.defaultLanguageCode;
  }
  runApp(
    RainWaterApp(
      showOnboarding: !hasCompletedOnboarding,
      initialLanguageCode: initialLanguageCode,
    ),
  );
}
