import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:rainwater_calculator/theme/theme.dart';

void main() {
  group('AppTheme design system', () {
    test('light theme uses navy, teal, and white palette', () {
      final theme = AppTheme.light;
      expect(theme.useMaterial3, isTrue);
      expect(theme.brightness, Brightness.light);
      expect(theme.colorScheme.primary, AppColors.navy);
      expect(theme.colorScheme.secondary, AppColors.teal);
      expect(theme.colorScheme.surface, AppColors.white);
      expect(theme.scaffoldBackgroundColor, AppColors.offWhite);
    });

    test('dark theme uses navy surfaces and teal primary accent', () {
      final theme = AppTheme.dark;
      expect(theme.useMaterial3, isTrue);
      expect(theme.brightness, Brightness.dark);
      expect(theme.colorScheme.primary, AppColors.tealLight);
      expect(theme.colorScheme.secondary, AppColors.teal);
      expect(theme.colorScheme.surface, AppColors.darkSurface);
      expect(theme.scaffoldBackgroundColor, AppColors.darkBackground);
    });

    test('typography and spacing tokens are consistent', () {
      final lightText = AppTypography.textTheme(Brightness.light);
      final darkText = AppTypography.textTheme(Brightness.dark);

      expect(lightText.headlineMedium?.color, AppColors.textPrimary);
      expect(darkText.headlineMedium?.color, AppColors.textOnDark);
      expect(AppSpacing.md, 16);
      expect(AppSpacing.radiusLg, 20);
    });

    testWidgets('reusable AppStyles decorations and buttons build cleanly', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Builder(
            builder: (context) {
              return Scaffold(
                body: Column(
                  children: [
                    Container(
                      decoration: AppStyles.cardDecoration(context),
                      child: const Text('Card'),
                    ),
                    Container(
                      decoration: AppStyles.accentPanelDecoration(context),
                      child: const Text('Accent'),
                    ),
                    FilledButton(
                      onPressed: () {},
                      style: AppStyles.tealButtonStyle(),
                      child: const Text('Teal CTA'),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      );

      expect(find.text('Card'), findsOneWidget);
      expect(find.text('Accent'), findsOneWidget);
      expect(find.text('Teal CTA'), findsOneWidget);
    });
  });
}
