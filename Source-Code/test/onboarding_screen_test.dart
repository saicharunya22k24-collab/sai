import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rainwater_calculator/app.dart';
import 'package:rainwater_calculator/screens/onboarding_screen.dart';
import 'package:rainwater_calculator/theme/app_theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('Shows three slides with Next then Get Started', (tester) async {
    var completed = false;
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: OnboardingScreen(onComplete: () => completed = true),
      ),
    );

    // Slide 1
    expect(find.text('HARVEST SMARTER'), findsOneWidget);
    expect(find.text('Skip'), findsOneWidget);
    expect(find.text('Next'), findsOneWidget);
    expect(find.text('Get Started'), findsNothing);

    // Advance to Slide 2
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('PRECISION SIZING'), findsOneWidget);
    expect(find.text('Next'), findsOneWidget);
    expect(find.text('Get Started'), findsNothing);

    // Advance to Slide 3
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('SUSTAINABLE IMPACT'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);
    expect(find.text('Next'), findsNothing);

    // Finish onboarding
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();
    expect(completed, isTrue);
  });

  testWidgets('Skip completes onboarding and transitions to welcome then main app', (tester) async {
    await tester.pumpWidget(const RainWaterApp());
    expect(find.text('HARVEST SMARTER'), findsOneWidget);

    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();

    expect(find.text('Continue to Dashboard'), findsOneWidget);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getBool(OnboardingScreen.storageKey), isTrue);

    await tester.tap(find.text('Continue to Dashboard'));
    await tester.pumpAndSettle();

    expect(find.text('Collection planner'), findsOneWidget);
    expect(find.text('Calculate'), findsOneWidget);
  });

  testWidgets('Get Started on final slide transitions to welcome then main app', (tester) async {
    await tester.pumpWidget(const RainWaterApp());

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    expect(find.text('Continue to Dashboard'), findsOneWidget);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getBool(OnboardingScreen.storageKey), isTrue);

    await tester.tap(find.text('Continue to Dashboard'));
    await tester.pumpAndSettle();

    expect(find.text('Collection planner'), findsOneWidget);
  });

  testWidgets('Supports swipe navigation between slides', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.dark,
        home: OnboardingScreen(onComplete: () {}),
      ),
    );

    await tester.drag(find.byType(PageView), const Offset(-450, 0));
    await tester.pumpAndSettle();
    expect(find.text('PRECISION SIZING'), findsOneWidget);

    await tester.drag(find.byType(PageView), const Offset(-450, 0));
    await tester.pumpAndSettle();
    expect(find.text('SUSTAINABLE IMPACT'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);
  });
}
