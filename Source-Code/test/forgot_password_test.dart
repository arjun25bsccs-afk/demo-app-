import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:rainwater_calculator/screens/forgot_password_screen.dart';
import 'package:rainwater_calculator/theme/theme.dart';

void main() {
  group('ForgotPasswordScreen', () {
    testWidgets('validates empty and invalid email inputs', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: const ForgotPasswordScreen(),
        ),
      );

      final submitBtn = find.text('Send reset link');
      await tester.ensureVisible(submitBtn);
      await tester.tap(submitBtn);
      await tester.pump();
      expect(find.text('Please enter your email'), findsOneWidget);

      await tester.enterText(find.byType(TextFormField), 'invalid-email');
      await tester.tap(submitBtn);
      await tester.pump();
      expect(find.text('Enter a valid email address'), findsOneWidget);
    });

    testWidgets('shows frontend-only confirmation state and resets form', (tester) async {
      var wentBack = false;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: ForgotPasswordScreen(onBack: () => wentBack = true),
        ),
      );

      await tester.enterText(find.byType(TextFormField), 'user@salaryscope.io');
      final submitBtn = find.text('Send reset link');
      await tester.ensureVisible(submitBtn);
      await tester.tap(submitBtn);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      expect(find.text('Check your inbox (demo)'), findsOneWidget);
      expect(
        find.textContaining('A password reset request was simulated for user@salaryscope.io'),
        findsOneWidget,
      );

      // Reset back to form
      final resetBtn = find.text('Use a different email');
      await tester.ensureVisible(resetBtn);
      await tester.tap(resetBtn);
      await tester.pump();
      expect(find.text('Send reset link'), findsOneWidget);

      // Back button triggers callback
      await tester.tap(find.byTooltip('Back'));
      expect(wentBack, isTrue);
    });
  });
}
