import 'package:material_ui/material_ui.dart';

import '../theme/theme.dart';
import '../widgets/widgets.dart';

class _OnboardingPageData {
  const _OnboardingPageData({
    required this.eyebrow,
    required this.title,
    required this.description,
    required this.highlight,
    required this.icon,
    this.bullets = const [],
  });

  final String eyebrow;
  final String title;
  final String description;
  final String highlight;
  final IconData icon;
  final List<String> bullets;
}

/// Multi-page onboarding flow introducing Salary Scope, benchmarking,
/// anonymous salary sharing, and core app features.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({
    super.key,
    required this.onContinue,
    this.onSignIn,
  });

  final VoidCallback onContinue;
  final VoidCallback? onSignIn;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  static const _pages = <_OnboardingPageData>[
    _OnboardingPageData(
      eyebrow: 'INTRODUCING',
      title: 'Welcome to Salary Scope',
      description:
          'Understand your market worth with clear compensation insights, structured estimates, and practical planning tools.',
      highlight: 'Built for transparent, data-informed career and income decisions.',
      icon: Icons.insights_rounded,
    ),
    _OnboardingPageData(
      eyebrow: 'BENCHMARKING',
      title: 'Salary Benchmarking',
      description:
          'Compare compensation ranges across roles, experience levels, and locations so you always know where you stand.',
      highlight: 'Spot market gaps and prepare for salary reviews or job offers with confidence.',
      icon: Icons.bar_chart_rounded,
    ),
    _OnboardingPageData(
      eyebrow: 'PRIVACY FIRST',
      title: 'Anonymous Salary Sharing',
      description:
          'Contribute compensation figures without exposing your identity. Submissions are aggregated without personal details.',
      highlight: 'Anonymous sharing keeps the community accurate, safe, and fair for everyone.',
      icon: Icons.verified_user_outlined,
    ),
    _OnboardingPageData(
      eyebrow: 'WHAT YOU GET',
      title: 'Main Features',
      description:
          'Everything you need to estimate, compare, and track your numbers in one clean workspace.',
      highlight: 'Switch seamlessly between light and dark themes anytime.',
      icon: Icons.dashboard_customize_outlined,
      bullets: [
        'Interactive calculator & estimator',
        'Saved calculation history',
        'Practical guide & benchmarking tips',
      ],
    ),
  ];

  late final PageController _pageController;
  int _currentPage = 0;

  bool get _isFirstPage => _currentPage == 0;
  bool get _isLastPage => _currentPage == _pages.length - 1;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _goToPage(int index) {
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: AppSpacing.screenPadding,
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      for (var i = 0; i < _pages.length; i++)
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 220),
                          margin: const EdgeInsets.only(right: AppSpacing.xs),
                          width: i == _currentPage ? 24 : 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: i == _currentPage
                                ? colors.secondary
                                : colors.outline,
                            borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
                          ),
                        ),
                    ],
                  ),
                  AppButton(
                    label: 'Skip',
                    variant: AppButtonVariant.text,
                    onPressed: widget.onContinue,
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: _pages.length,
                  onPageChanged: (index) => setState(() => _currentPage = index),
                  itemBuilder: (context, index) => _OnboardingPageView(
                    data: _pages[index],
                    textTheme: textTheme,
                    colors: colors,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              Row(
                children: [
                  if (!_isFirstPage) ...[
                    Expanded(
                      child: AppButton(
                        label: 'Back',
                        variant: AppButtonVariant.outlined,
                        onPressed: () => _goToPage(_currentPage - 1),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                  ],
                  Expanded(
                    flex: 2,
                    child: AppButton(
                      label: _isLastPage ? 'Get started' : 'Next',
                      icon: _isLastPage ? Icons.check_rounded : Icons.arrow_forward_rounded,
                      onPressed: _isLastPage
                          ? widget.onContinue
                          : () => _goToPage(_currentPage + 1),
                    ),
                  ),
                ],
              ),
              if (_isLastPage) ...[
                const SizedBox(height: AppSpacing.xs),
                AppButton(
                  label: 'Sign in',
                  variant: AppButtonVariant.text,
                  isExpanded: true,
                  onPressed: widget.onSignIn ?? widget.onContinue,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _OnboardingPageView extends StatelessWidget {
  const _OnboardingPageView({
    required this.data,
    required this.textTheme,
    required this.colors,
  });

  final _OnboardingPageData data;
  final TextTheme textTheme;
  final ColorScheme colors;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppCard(
            variant: AppCardVariant.hero,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: AppColors.white.withValues(alpha: 0.16),
                    borderRadius: AppSpacing.borderRadiusMd,
                  ),
                  child: Icon(data.icon, color: AppColors.white, size: 28),
                ),
                const SizedBox(height: AppSpacing.lg),
                Text(
                  data.eyebrow,
                  style: textTheme.labelMedium?.copyWith(
                    color: AppColors.textOnDarkSecondary,
                    letterSpacing: 1.0,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  data.title,
                  style: textTheme.headlineMedium?.copyWith(color: AppColors.white),
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  data.description,
                  style: textTheme.bodyLarge?.copyWith(color: AppColors.textOnDarkSecondary),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          AppCard(
            variant: AppCardVariant.accent,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.lightbulb_outline_rounded, color: colors.secondary),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text(data.highlight, style: textTheme.bodyMedium),
                ),
              ],
            ),
          ),
          if (data.bullets.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.md),
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (var i = 0; i < data.bullets.length; i++) ...[
                    Row(
                      children: [
                        Icon(Icons.check_circle_outline, size: 18, color: colors.secondary),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: Text(data.bullets[i], style: textTheme.bodyMedium),
                        ),
                      ],
                    ),
                    if (i < data.bullets.length - 1) const SizedBox(height: AppSpacing.sm),
                  ],
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
