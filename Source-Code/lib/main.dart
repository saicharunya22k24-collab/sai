import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'screens/onboarding_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  bool hasCompletedOnboarding = false;
  try {
    final prefs = await SharedPreferences.getInstance();
    hasCompletedOnboarding = prefs.getBool(OnboardingScreen.storageKey) ?? false;
  } catch (_) {
    hasCompletedOnboarding = false;
  }
  runApp(RainWaterApp(showOnboarding: !hasCompletedOnboarding));
}
