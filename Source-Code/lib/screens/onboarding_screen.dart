import 'package:material_ui/material_ui.dart';

import '../theme/theme.dart';
import '../widgets/widgets.dart';

/// Simple onboarding & login entry screen following the splash screen.
class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({
    super.key,
    required this.onContinue,
  });

  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: AppSpacing.screenPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: AppSpacing.lg),
              AppCard(
                variant: AppCardVariant.hero,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(AppSpacing.xs),
                          decoration: BoxDecoration(
                            color: AppColors.white.withValues(alpha: 0.16),
                            borderRadius: AppSpacing.borderRadiusSm,
                          ),
                          child: const Icon(Icons.insights_rounded, color: AppColors.white, size: 24),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Text(
                          'Salary Scope',
                          style: textTheme.titleLarge?.copyWith(color: AppColors.white),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    Text(
                      'Plan with clarity',
                      style: textTheme.headlineMedium?.copyWith(color: AppColors.white),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      'Estimate potential, review saved calculations, and explore practical guidance in one place.',
                      style: textTheme.bodyMedium?.copyWith(color: AppColors.textOnDarkSecondary),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              AppCard(
                variant: AppCardVariant.accent,
                child: Row(
                  children: [
                    Icon(Icons.bolt_rounded, color: colors.secondary),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Text(
                        'Fast local calculations with saved history and light/dark support.',
                        style: textTheme.bodyMedium,
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              AppButton(
                label: 'Get started',
                icon: Icons.arrow_forward_rounded,
                isExpanded: true,
                onPressed: onContinue,
              ),
              const SizedBox(height: AppSpacing.sm),
              AppButton(
                label: 'Sign in',
                variant: AppButtonVariant.outlined,
                isExpanded: true,
                onPressed: onContinue,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
