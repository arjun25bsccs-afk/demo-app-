import 'package:flutter_test/flutter_test.dart';

import 'package:rainwater_calculator/app.dart';

void main() {
  testWidgets('Splash screen displays Salary Scope and transitions to onboarding', (tester) async {
    await tester.pumpWidget(
      const RainWaterApp(splashDuration: Duration(milliseconds: 200)),
    );

    expect(find.text('Salary Scope'), findsOneWidget);
    expect(find.text('Loading workspace...'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 250));
    await tester.pumpAndSettle();

    expect(find.text('Plan with clarity'), findsOneWidget);
    expect(find.text('Get started'), findsOneWidget);
    expect(find.text('Sign in'), findsOneWidget);

    await tester.tap(find.text('Get started'));
    await tester.pumpAndSettle();

    expect(find.text('RainWater'), findsOneWidget);
    expect(find.text('Calculate'), findsOneWidget);
  });

  testWidgets('App shell renders navigation when splash is skipped', (tester) async {
    await tester.pumpWidget(const RainWaterApp(skipSplash: true));
    expect(find.text('RainWater'), findsOneWidget);
    expect(find.text('Calculate'), findsOneWidget);
    expect(find.text('History'), findsOneWidget);
    expect(find.text('Guide'), findsOneWidget);
  });
}
