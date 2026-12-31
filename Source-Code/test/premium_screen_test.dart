import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rainwater_calculator/app.dart';
import 'package:rainwater_calculator/providers/subscription_controller.dart';
import 'package:rainwater_calculator/screens/premium_screen.dart';
import 'package:rainwater_calculator/theme/app_theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('Switches between Monthly and Yearly plans and completes purchase', (tester) async {
    final controller = SubscriptionController();

    await tester.pumpWidget(
      SubscriptionScope(
        controller: controller,
        child: MaterialApp(
          theme: AppTheme.light,
          home: const PremiumScreen(processingDelay: Duration.zero),
        ),
      ),
    );

    expect(find.text('Monthly'), findsOneWidget);
    expect(find.text('Yearly'), findsOneWidget);
    expect(find.text(r'Subscribe Now • $39.99/ yr'), findsOneWidget);

    await tester.tap(find.text('Monthly'));
    await tester.pumpAndSettle();
    expect(find.text(r'Subscribe Now • $4.99/ mo'), findsOneWidget);

    await tester.tap(find.text('Yearly'));
    await tester.pumpAndSettle();

    await tester.tap(find.text(r'Subscribe Now • $39.99/ yr'));
    await tester.pumpAndSettle();

    expect(find.text('Confirm Subscription'), findsOneWidget);
    await tester.tap(find.text('Confirm Purchase'));
    await tester.pumpAndSettle();

    expect(find.text('Welcome to Pro!'), findsOneWidget);
    expect(controller.isPremium, isTrue);
    expect(controller.status.activePlan, SubscriptionPlan.yearly);
    expect(controller.status.transactionId, startsWith('RW-'));

    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();

    expect(find.text('PRO ACTIVE'), findsWidgets);
    expect(find.text('Cancel Subscription'), findsOneWidget);

    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getBool(SubscriptionController.keyIsActive), isTrue);
    expect(prefs.getString(SubscriptionController.keyPlan), 'yearly');
  });

  testWidgets('Cancels active subscription after confirmation', (tester) async {
    final controller = SubscriptionController(
      initialStatus: SubscriptionStatus(
        isActive: true,
        activePlan: SubscriptionPlan.monthly,
        purchaseDate: DateTime.now(),
        expiryDate: DateTime.now().add(const Duration(days: 30)),
        transactionId: 'RW-20261231-1234',
      ),
    );

    await tester.pumpWidget(
      SubscriptionScope(
        controller: controller,
        child: MaterialApp(
          theme: AppTheme.dark,
          home: const PremiumScreen(processingDelay: Duration.zero),
        ),
      ),
    );

    await tester.tap(find.text('Cancel Subscription'));
    await tester.pumpAndSettle();
    expect(find.text('Cancel Pro subscription?'), findsOneWidget);

    await tester.tap(find.text('Cancel Plan'));
    await tester.pumpAndSettle();

    expect(controller.isPremium, isFalse);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getBool(SubscriptionController.keyIsActive), isFalse);
  });

  testWidgets('Opens PremiumScreen from DashboardScreen', (tester) async {
    await tester.pumpWidget(const RainWaterApp(showOnboarding: false));
    expect(find.text('Upgrade to Pro'), findsOneWidget);

    await tester.tap(find.text('Upgrade to Pro'));
    await tester.pumpAndSettle();

    expect(find.text('RainWater Pro'), findsOneWidget);
    expect(find.text('BEST VALUE • SAVE 33%'), findsOneWidget);
  });
}
