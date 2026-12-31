import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rainwater_calculator/app.dart';
import 'package:rainwater_calculator/core/app_localizations.dart';
import 'package:rainwater_calculator/providers/locale_controller.dart';
import 'package:rainwater_calculator/screens/dashboard_screen.dart';
import 'package:rainwater_calculator/widgets/language_selector.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('Switches language from English to Tamil and persists it', (tester) async {
    await tester.pumpWidget(const RainWaterApp(showOnboarding: false));
    expect(find.text('Collection planner'), findsOneWidget);
    final dashboardLangButton = find.descendant(
      of: find.byType(DashboardScreen),
      matching: find.byType(LanguageButton),
    );
    expect(dashboardLangButton, findsOneWidget);
    expect(find.descendant(of: dashboardLangButton, matching: find.text('EN')), findsOneWidget);

    await tester.tap(dashboardLangButton);
    await tester.pumpAndSettle();

    expect(find.text('Choose language'), findsOneWidget);
    expect(find.text('தமிழ்'), findsOneWidget);
    expect(find.text('हिन्दी'), findsOneWidget);
    expect(find.text('Español'), findsOneWidget);

    await tester.tap(find.text('தமிழ்'));
    await tester.pumpAndSettle();

    expect(find.text('சேகரிப்புத் திட்டமிடுபவர்'), findsOneWidget);
    expect(find.descendant(of: dashboardLangButton, matching: find.text('TA')), findsOneWidget);

    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString(LocaleController.storageKey), 'ta');
  });

  testWidgets('Search filters languages in picker and switches to Hindi', (tester) async {
    await tester.pumpWidget(const RainWaterApp(showOnboarding: true));
    expect(find.text('HARVEST SMARTER'), findsOneWidget);

    await tester.tap(find.text('EN'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'Hindi');
    await tester.pumpAndSettle();

    expect(find.text('हिन्दी'), findsOneWidget);
    expect(find.text('தமிழ்'), findsNothing);

    await tester.tap(find.text('हिन्दी'));
    await tester.pumpAndSettle();

    expect(find.text('स्मार्ट जल संचयन'), findsOneWidget);
    expect(find.text('आगे'), findsOneWidget);
    expect(find.text('छोड़ें'), findsOneWidget);
  });

  test('Supports English, Tamil, Hindi, Telugu, Malayalam, Kannada, and Spanish', () {
    final codes = AppLocalizations.supportedLanguages.map((l) => l.code).toList();
    expect(codes, containsAll(['en', 'ta', 'hi', 'te', 'ml', 'kn', 'es']));
    expect(AppLocalizations.normalizeCode('unknown'), 'en');
    expect(const AppLocalizations('es').navCalculate, 'Calcular');
    expect(const AppLocalizations('te').navHome, 'హోమ్');
    expect(const AppLocalizations('ml').navGuide, 'ഗൈഡ്');
    expect(const AppLocalizations('kn').navHistory, 'ಇತಿಹಾಸ');
  });
}
