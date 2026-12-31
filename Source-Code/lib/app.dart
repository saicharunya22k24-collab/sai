import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/app_localizations.dart';
import 'providers/locale_controller.dart';
import 'providers/subscription_controller.dart';
import 'screens/calculator_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/guide_screen.dart';
import 'screens/history_screen.dart';
import 'screens/onboarding_screen.dart';
import 'theme/app_theme.dart';

class RainWaterApp extends StatefulWidget {
  const RainWaterApp({
    super.key,
    this.showOnboarding = true,
    this.initialLanguageCode = AppLocalizations.defaultLanguageCode,
    this.initialSubscription = SubscriptionStatus.free,
  });

  final bool showOnboarding;
  final String initialLanguageCode;
  final SubscriptionStatus initialSubscription;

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
  late bool _showOnboarding = widget.showOnboarding;
  int _selectedIndex = 0;

  @override
  void dispose() {
    _localeController.dispose();
    _subscriptionController.dispose();
    super.dispose();
  }

  Future<void> _completeOnboarding() async {
    setState(() => _showOnboarding = false);
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(OnboardingScreen.storageKey, true);
    } catch (_) {
      // Non-fatal if local storage is unavailable.
    }
  }

  @override
  Widget build(BuildContext context) {
    return SubscriptionScope(
      controller: _subscriptionController,
      child: LocaleScope(
        controller: _localeController,
        child: AnimatedBuilder(
          animation: _localeController,
          builder: (context, _) {
            final l10n = AppLocalizations(_localeController.languageCode);

            final destinations = <Widget>[
              DashboardScreen(onCalculate: () => setState(() => _selectedIndex = 1)),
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
                child: _showOnboarding
                    ? OnboardingScreen(
                        key: const ValueKey('onboarding'),
                        onComplete: _completeOnboarding,
                      )
                    : mainShell,
              ),
            );
          },
        ),
      ),
    );
  }
}
