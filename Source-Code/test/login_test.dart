import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:rainwater_calculator/screens/login_screen.dart';
import 'package:rainwater_calculator/theme/theme.dart';

void main() {
  group('LoginScreen', () {
    testWidgets('validates empty and invalid email/password inputs', (tester) async {
      var loggedIn = false;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: LoginScreen(onLoginSuccess: () => loggedIn = true),
        ),
      );

      // Submit empty form
      await tester.tap(find.text('Sign in'));
      await tester.pump();
      expect(find.text('Please enter your email'), findsOneWidget);
      expect(find.text('Please enter your password'), findsOneWidget);
      expect(loggedIn, isFalse);

      // Enter invalid email and short password
      final fields = find.byType(TextFormField);
      await tester.enterText(fields.at(0), 'not-an-email');
      await tester.enterText(fields.at(1), '123');
      await tester.tap(find.text('Sign in'));
      await tester.pump();

      expect(find.text('Enter a valid email address'), findsOneWidget);
      expect(find.text('Password must be at least 6 characters'), findsOneWidget);
      expect(loggedIn, isFalse);
    });

    testWidgets('toggles password visibility and logs in with valid credentials', (tester) async {
      var loggedIn = false;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: LoginScreen(onLoginSuccess: () => loggedIn = true),
        ),
      );

      // Toggle password visibility
      expect(find.byTooltip('Show password'), findsOneWidget);
      await tester.tap(find.byTooltip('Show password'));
      await tester.pump();
      expect(find.byTooltip('Hide password'), findsOneWidget);

      // Enter valid credentials and submit
      final fields = find.byType(TextFormField);
      await tester.enterText(fields.at(0), 'user@salaryscope.io');
      await tester.enterText(fields.at(1), 'secret123');
      await tester.tap(find.text('Sign in'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      expect(loggedIn, isTrue);
    });

    testWidgets('continue as guest and back button trigger callbacks', (tester) async {
      var loggedIn = false;
      var wentBack = false;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: LoginScreen(
            onLoginSuccess: () => loggedIn = true,
            onBack: () => wentBack = true,
          ),
        ),
      );

      await tester.tap(find.byTooltip('Back'));
      expect(wentBack, isTrue);

      await tester.ensureVisible(find.text('Continue as guest'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Continue as guest'));
      expect(loggedIn, isTrue);
    });
  });
}
