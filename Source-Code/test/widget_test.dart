import 'package:flutter_test/flutter_test.dart';

import 'package:rainwater_calculator/app.dart';

void main() {
  testWidgets('Splash transitions to multi-page onboarding and main shell', (tester) async {
    await tester.pumpWidget(
      const RainWaterApp(splashDuration: Duration(milliseconds: 200)),
    );

    expect(find.text('Salary Scope'), findsOneWidget);
    expect(find.text('Loading workspace...'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 250));
    await tester.pumpAndSettle();

    // Page 1: Introduce Salary Scope
    expect(find.text('Welcome to Salary Scope'), findsOneWidget);
    expect(find.text('Next'), findsOneWidget);
    expect(find.text('Back'), findsNothing);

    // Page 2: Salary Benchmarking
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Salary Benchmarking'), findsOneWidget);
    expect(find.text('Back'), findsOneWidget);

    // Navigate back and forward to verify Back button
    await tester.tap(find.text('Back'));
    await tester.pumpAndSettle();
    expect(find.text('Welcome to Salary Scope'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();

    // Page 3: Anonymous Salary Sharing
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Anonymous Salary Sharing'), findsOneWidget);

    // Page 4: Main Features
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Main Features'), findsOneWidget);
    expect(find.text('Get started'), findsOneWidget);
    expect(find.text('Sign in'), findsOneWidget);

    await tester.tap(find.text('Get started'));
    await tester.pumpAndSettle();

    expect(find.text('RainWater'), findsOneWidget);
    expect(find.text('Calculate'), findsOneWidget);
  });

  testWidgets('Skip button exits onboarding directly to main shell', (tester) async {
    await tester.pumpWidget(
      const RainWaterApp(splashDuration: Duration(milliseconds: 100)),
    );
    await tester.pump(const Duration(milliseconds: 150));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();

    expect(find.text('RainWater'), findsOneWidget);
  });

  testWidgets('App shell renders navigation when splash is skipped', (tester) async {
    await tester.pumpWidget(const RainWaterApp(skipSplash: true));
    expect(find.text('RainWater'), findsOneWidget);
    expect(find.text('Calculate'), findsOneWidget);
    expect(find.text('History'), findsOneWidget);
    expect(find.text('Guide'), findsOneWidget);
  });
}
