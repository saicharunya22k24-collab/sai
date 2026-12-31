import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'core/app_localizations.dart';
import 'providers/locale_controller.dart';
import 'providers/subscription_controller.dart';
import 'providers/user_profile_controller.dart';
import 'screens/onboarding_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  bool hasCompletedOnboarding = false;
  String initialLanguageCode = AppLocalizations.defaultLanguageCode;
  SubscriptionStatus initialSubscription = SubscriptionStatus.free;
  UserProfile initialProfile = const UserProfile();
  try {
    final prefs = await SharedPreferences.getInstance();
    hasCompletedOnboarding = prefs.getBool(OnboardingScreen.storageKey) ?? false;
    initialLanguageCode = AppLocalizations.normalizeCode(
      prefs.getString(LocaleController.storageKey),
    );
    initialSubscription = await SubscriptionController.loadFromPrefs(prefs);
    initialProfile = await UserProfileController.loadFromPrefs(prefs);
  } catch (_) {
    hasCompletedOnboarding = false;
    initialLanguageCode = AppLocalizations.defaultLanguageCode;
    initialSubscription = SubscriptionStatus.free;
    initialProfile = const UserProfile();
  }
  runApp(
    RainWaterApp(
      showOnboarding: !hasCompletedOnboarding,
      showWelcome: hasCompletedOnboarding,
      initialLanguageCode: initialLanguageCode,
      initialSubscription: initialSubscription,
      initialProfile: initialProfile,
    ),
  );
}
