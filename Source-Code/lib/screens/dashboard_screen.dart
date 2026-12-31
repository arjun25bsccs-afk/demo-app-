import 'package:material_ui/material_ui.dart';

import '../theme/theme.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key, required this.onCalculate});

  final VoidCallback onCalculate;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;
    return SafeArea(
      child: ListView(
        padding: AppSpacing.screenPadding,
        children: [
          Text('RainWater', style: textTheme.headlineMedium),
          const SizedBox(height: AppSpacing.xxs),
          Text('Collection planner', style: textTheme.titleMedium?.copyWith(color: colors.onSurfaceVariant)),
          const SizedBox(height: AppSpacing.xl),
          Container(
            padding: AppSpacing.cardPadding,
            decoration: AppStyles.heroCardDecoration,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'READY TO PLAN?',
                  style: textTheme.labelMedium?.copyWith(color: Colors.white70, letterSpacing: 0.8),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Estimate your rainwater potential',
                  style: textTheme.headlineSmall?.copyWith(color: AppColors.white),
                ),
                const SizedBox(height: AppSpacing.lg),
                FilledButton.icon(
                  onPressed: onCalculate,
                  style: AppStyles.heroPrimaryButtonStyle(context),
                  icon: const Icon(Icons.calculate),
                  label: const Text('Start calculation'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
