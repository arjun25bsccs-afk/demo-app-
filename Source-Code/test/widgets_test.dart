import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:rainwater_calculator/theme/theme.dart';
import 'package:rainwater_calculator/widgets/widgets.dart';

void main() {
  group('Reusable UI widgets', () {
    testWidgets('AppButton renders variants and loading state', (tester) async {
      var tapped = false;
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: Column(
              children: [
                AppButton(
                  label: 'Primary',
                  icon: Icons.check,
                  onPressed: () => tapped = true,
                ),
                const AppButton(
                  label: 'Loading',
                  isLoading: true,
                  onPressed: null,
                ),
                AppButton(
                  label: 'Outlined',
                  variant: AppButtonVariant.outlined,
                  onPressed: () {},
                ),
              ],
            ),
          ),
        ),
      );

      expect(find.text('Primary'), findsOneWidget);
      expect(find.text('Outlined'), findsOneWidget);
      expect(find.byType(CircularProgressIndicator), findsOneWidget);

      await tester.tap(find.text('Primary'));
      expect(tapped, isTrue);
    });

    testWidgets('AppTextField renders label, hint, and suffix', (tester) async {
      final controller = TextEditingController();
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: Padding(
              padding: const EdgeInsets.all(16),
              child: AppTextField(
                controller: controller,
                label: 'Roof Area',
                hint: 'Enter area',
                suffixText: 'm²',
              ),
            ),
          ),
        ),
      );

      expect(find.text('Roof Area'), findsOneWidget);
      expect(find.text('m²'), findsOneWidget);
      await tester.enterText(find.byType(TextFormField), '120');
      expect(controller.text, '120');
    });

    testWidgets('AppCard, AppTopBar, AppSectionHeader, and AppLoadingIndicator render', (tester) async {
      var cardTapped = false;
      var actionTapped = false;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            appBar: const AppTopBar(title: 'Calculator', subtitle: 'Estimate potential'),
            body: AppLoadingOverlay(
              isLoading: false,
              child: ListView(
                children: [
                  AppSectionHeader(
                    title: 'Overview',
                    actionLabel: 'See all',
                    onAction: () => actionTapped = true,
                  ),
                  AppCard(
                    variant: AppCardVariant.accent,
                    onTap: () => cardTapped = true,
                    child: const Text('Card body'),
                  ),
                  const AppLoadingIndicator(message: 'Calculating...'),
                ],
              ),
            ),
          ),
        ),
      );

      expect(find.text('Calculator'), findsOneWidget);
      expect(find.text('Estimate potential'), findsOneWidget);
      expect(find.text('Overview'), findsOneWidget);
      expect(find.text('Card body'), findsOneWidget);
      expect(find.text('Calculating...'), findsOneWidget);

      await tester.tap(find.text('Card body'));
      await tester.tap(find.text('See all'));
      expect(cardTapped, isTrue);
      expect(actionTapped, isTrue);
    });
  });
}
