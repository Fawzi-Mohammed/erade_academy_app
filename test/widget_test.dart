import 'package:erade_academy_app/app/app.dart';
import 'package:erade_academy_app/app/di.dart';
import 'package:erade_academy_app/app/router.dart';
import 'package:erade_academy_app/core/constants/app_keys.dart';
import 'package:erade_academy_app/core/constants/app_routes.dart';
import 'package:erade_academy_app/core/constants/app_texts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() async {
    final binding = TestWidgetsFlutterBinding.ensureInitialized();
    binding.platformDispatcher.views.first
      ..physicalSize = const Size(1080, 2400)
      ..devicePixelRatio = 1.0;

    SharedPreferences.setMockInitialValues({});
    await Di.sl.reset();
    await Di.initDependencies();
    appRouter.go(AppRoutes.splash);
  });

  tearDown(() {
    final binding = TestWidgetsFlutterBinding.ensureInitialized();
    binding.platformDispatcher.views.first.resetPhysicalSize();
    binding.platformDispatcher.views.first.resetDevicePixelRatio();
  });

  testWidgets('shows onboarding first when onboarding is not completed', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.pump(const Duration(milliseconds: 800));
    await tester.pumpAndSettle();

    expect(find.text(AppTexts.next), findsOneWidget);
    expect(find.text('Auth Gate Page'), findsNothing);
  });

  testWidgets('goes to auth gate when onboarding is already completed', (
    WidgetTester tester,
  ) async {
    await Di.sl.reset();
    SharedPreferences.setMockInitialValues({AppKeys.onboardingDone: true});
    await Di.initDependencies();
    appRouter.go(AppRoutes.splash);

    await tester.pumpWidget(const MyApp());
    await tester.pump(const Duration(milliseconds: 800));
    await tester.pumpAndSettle();

    expect(find.text('Auth Gate Page'), findsOneWidget);
    expect(find.text(AppTexts.next), findsNothing);
  });
}
