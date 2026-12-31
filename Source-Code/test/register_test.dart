import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:rainwater_calculator/screens/register_screen.dart';
import 'package:rainwater_calculator/theme/theme.dart';

void main() {
  group('RegisterScreen', () {
    testWidgets('validates name, email, password, and confirmation fields', (tester) async {
      var registered = false;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: RegisterScreen(onRegisterSuccess: () => registered = true),
        ),
      );

      final submitBtn = find.text('Create account');
      await tester.ensureVisible(submitBtn);
      await tester.pumpAndSettle();
      await tester.tap(submitBtn);
      await tester.pump();

      expect(find.text('Please enter your name'), findsOneWidget);
      expect(find.text('Please enter your email'), findsOneWidget);
      expect(find.text('Please enter a password'), findsOneWidget);
      expect(find.text('Please confirm your password'), findsOneWidget);
      expect(registered, isFalse);

      // Mismatched passwords
      final fields = find.byType(TextFormField);
      await tester.enterText(fields.at(0), 'Alex Morgan');
      await tester.enterText(fields.at(1), 'alex@salaryscope.io');
      await tester.enterText(fields.at(2), 'secret123');
      await tester.enterText(fields.at(3), 'different123');

      await tester.ensureVisible(submitBtn);
      await tester.pumpAndSettle();
      await tester.tap(submitBtn);
      await tester.pump();

      expect(find.text('Passwords do not match'), findsOneWidget);
      expect(registered, isFalse);
    });

    testWidgets('toggles password visibility and submits valid registration', (tester) async {
      var registered = false;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: RegisterScreen(onRegisterSuccess: () => registered = true),
        ),
      );

      final showPassword = find.byTooltip('Show password');
      await tester.ensureVisible(showPassword);
      await tester.tap(showPassword);
      await tester.pump();
      expect(find.byTooltip('Hide password'), findsOneWidget);

      final showConfirm = find.byTooltip('Show confirm password');
      await tester.ensureVisible(showConfirm);
      await tester.tap(showConfirm);
      await tester.pump();
      expect(find.byTooltip('Hide confirm password'), findsOneWidget);

      final fields = find.byType(TextFormField);
      await tester.enterText(fields.at(0), 'Alex Morgan');
      await tester.enterText(fields.at(1), 'alex@salaryscope.io');
      await tester.enterText(fields.at(2), 'secret123');
      await tester.enterText(fields.at(3), 'secret123');

      final submitBtn = find.text('Create account');
      await tester.ensureVisible(submitBtn);
      await tester.pumpAndSettle();
      await tester.tap(submitBtn);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      expect(registered, isTrue);
    });

    testWidgets('sign in link and back button trigger callbacks', (tester) async {
      var signedIn = false;
      var wentBack = false;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: RegisterScreen(
            onRegisterSuccess: () {},
            onSignIn: () => signedIn = true,
            onBack: () => wentBack = true,
          ),
        ),
      );

      await tester.tap(find.byTooltip('Back'));
      expect(wentBack, isTrue);

      final signInLink = find.text('Already have an account? Sign in');
      await tester.ensureVisible(signInLink);
      await tester.pumpAndSettle();
      await tester.tap(signInLink);
      expect(signedIn, isTrue);
    });
  });
}
