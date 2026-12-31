import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/app_localizations.dart';
import 'providers/locale_controller.dart';
import 'providers/subscription_controller.dart';
import 'providers/user_profile_controller.dart';
import 'screens/calculator_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/guide_screen.dart';
import 'screens/history_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/welcome_screen.dart';
import 'theme/app_theme.dart';

class RainWaterApp extends StatefulWidget {
  const RainWaterApp({
    super.key,
    this.showOnboarding = true,
    this.showWelcome = false,
    this.initialLanguageCode = AppLocalizations.defaultLanguageCode,
    this.initialSubscription = SubscriptionStatus.free,
    this.initialProfile = const UserProfile(),
  });

  final bool showOnboarding;
  final bool showWelcome;
  final String initialLanguageCode;
  final SubscriptionStatus initialSubscription;
  final UserProfile initialProfile;

  @override
  State<RainWaterApp> createState() => _RainWaterAppState();
}

class _RainWaterAppState extends State<RainWaterApp> {
  final ThemeMode _themeMode = ThemeMode.system;
  late final LocaleController _localeController = LocaleController(
    initialLanguageCode: widget.initialLanguageCode,
  );
  late final SubscriptionController _subscriptionController = SubscriptionController(
    initialStatus: widget.initialSubscription,
  );
  late final UserProfileController _userProfileController = UserProfileController(
    initialProfile: widget.initialProfile,
  );
  late bool _showOnboarding = widget.showOnboarding;
  late bool _showWelcome = widget.showWelcome;
  int _selectedIndex = 0;

  @override
  void dispose() {
    _localeController.dispose();
    _subscriptionController.dispose();
    _userProfileController.dispose();
    super.dispose();
  }

  Future<void> _completeOnboarding() async {
    setState(() {
      _showOnboarding = false;
      _showWelcome = true;
    });
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(OnboardingScreen.storageKey, true);
    } catch (_) {
      // Non-fatal if local storage is unavailable.
    }
  }

  void _completeWelcome() {
    setState(() => _showWelcome = false);
  }

  @override
  Widget build(BuildContext context) {
    return UserProfileScope(
      controller: _userProfileController,
      child: SubscriptionScope(
        controller: _subscriptionController,
        child: LocaleScope(
          controller: _localeController,
          child: AnimatedBuilder(
            animation: _localeController,
            builder: (context, _) {
              final l10n = AppLocalizations(_localeController.languageCode);

              final destinations = <Widget>[
                DashboardScreen(
                  onCalculate: () => setState(() => _selectedIndex = 1),
                  onOpenWelcome: () => setState(() => _showWelcome = true),
                ),
                const CalculatorScreen(),
                const HistoryScreen(),
                const GuideScreen(),
              ];

              final mainShell = Scaffold(
                key: const ValueKey('main_shell'),
                body: IndexedStack(index: _selectedIndex, children: destinations),
                bottomNavigationBar: NavigationBar(
                  selectedIndex: _selectedIndex,
                  onDestinationSelected: (index) => setState(() => _selectedIndex = index),
                  destinations: [
                    NavigationDestination(
                      icon: const Icon(Icons.home_outlined),
                      selectedIcon: const Icon(Icons.home),
                      label: l10n.navHome,
                    ),
                    NavigationDestination(
                      icon: const Icon(Icons.calculate_outlined),
                      selectedIcon: const Icon(Icons.calculate),
                      label: l10n.navCalculate,
                    ),
                    NavigationDestination(
                      icon: const Icon(Icons.history_outlined),
                      selectedIcon: const Icon(Icons.history),
                      label: l10n.navHistory,
                    ),
                    NavigationDestination(
                      icon: const Icon(Icons.menu_book_outlined),
                      selectedIcon: const Icon(Icons.menu_book),
                      label: l10n.navGuide,
                    ),
                  ],
                ),
              );

              final Widget currentScreen;
              if (_showOnboarding) {
                currentScreen = OnboardingScreen(
                  key: const ValueKey('onboarding'),
                  onComplete: _completeOnboarding,
                );
              } else if (_showWelcome) {
                currentScreen = WelcomeScreen(
                  key: const ValueKey('welcome'),
                  onContinue: _completeWelcome,
                );
              } else {
                currentScreen = mainShell;
              }

              return MaterialApp(
                title: l10n.appTitle,
                debugShowCheckedModeBanner: false,
                locale: _localeController.locale,
                supportedLocales: AppLocalizations.supportedLanguages
                    .map((lang) => lang.locale)
                    .toList(),
                theme: AppTheme.light,
                darkTheme: AppTheme.dark,
                themeMode: _themeMode,
                home: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 320),
                  switchInCurve: Curves.easeOutCubic,
                  switchOutCurve: Curves.easeInCubic,
                  child: currentScreen,
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
