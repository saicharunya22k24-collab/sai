import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rainwater_calculator/app.dart';
import 'package:rainwater_calculator/providers/user_profile_controller.dart';
import 'package:rainwater_calculator/screens/welcome_screen.dart';
import 'package:rainwater_calculator/theme/app_theme.dart';
import 'package:rainwater_calculator/widgets/profile_avatar.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('Displays personalized time-of-day greeting, name, and avatar', (tester) async {
    final controller = UserProfileController(
      initialProfile: const UserProfile(name: 'Priya', avatarIndex: 2),
    );
    var continued = false;

    await tester.pumpWidget(
      UserProfileScope(
        controller: controller,
        child: MaterialApp(
          theme: AppTheme.light,
          home: WelcomeScreen(
            nowOverride: DateTime(2026, 12, 31, 9, 30),
            onContinue: () => continued = true,
          ),
        ),
      ),
    );

    expect(find.text('Good morning'), findsOneWidget);
    expect(find.text('Priya'), findsOneWidget);
    expect(find.byType(ProfileAvatar), findsOneWidget);

    await tester.tap(find.text('Continue to Dashboard'));
    await tester.pumpAndSettle();
    expect(continued, isTrue);
  });

  testWidgets('Edits user name and profile picture preset and persists locally', (tester) async {
    final controller = UserProfileController();

    await tester.pumpWidget(
      UserProfileScope(
        controller: controller,
        child: MaterialApp(
          theme: AppTheme.dark,
          home: WelcomeScreen(
            nowOverride: DateTime(2026, 12, 31, 18, 0),
            onContinue: () {},
          ),
        ),
      ),
    );

    expect(find.text('Good evening'), findsOneWidget);
    expect(find.text('Alex'), findsOneWidget);

    await tester.tap(find.text('Edit Profile'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'Sai Charunya');
    await tester.tap(find.bySemanticsLabel('Avatar 6'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Save Profile'));
    await tester.pumpAndSettle();

    expect(find.text('Sai Charunya'), findsOneWidget);
    expect(find.text('SC'), findsOneWidget);

    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString(UserProfileController.keyName), 'Sai Charunya');
    expect(prefs.getInt(UserProfileController.keyAvatarIndex), 5);
  });

  testWidgets('Dashboard avatar reopens WelcomeScreen', (tester) async {
    await tester.pumpWidget(const RainWaterApp(showOnboarding: false));
    expect(find.text('Collection planner'), findsOneWidget);

    await tester.tap(find.byType(ProfileAvatar));
    await tester.pumpAndSettle();

    expect(find.text('Continue to Dashboard'), findsOneWidget);
  });
}
