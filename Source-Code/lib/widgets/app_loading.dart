import 'package:material_ui/material_ui.dart';

import '../theme/theme.dart';

/// Reusable loading indicator with optional descriptive message.
class AppLoadingIndicator extends StatelessWidget {
  const AppLoadingIndicator({
    super.key,
    this.message,
    this.size = 32,
    this.centered = true,
  });

  final String? message;
  final double size;
  final bool centered;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final content = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: size,
          height: size,
          child: CircularProgressIndicator(
            strokeWidth: 3,
            color: colors.secondary,
            backgroundColor: colors.secondary.withValues(alpha: 0.16),
          ),
        ),
        if (message != null) ...[
          const SizedBox(height: AppSpacing.sm),
          Text(
            message!,
            style: textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
            textAlign: TextAlign.center,
          ),
        ],
      ],
    );

    if (!centered) return content;
    return Center(child: content);
  }
}

/// Wraps [child] and displays a themed loading overlay when [isLoading] is true.
class AppLoadingOverlay extends StatelessWidget {
  const AppLoadingOverlay({
    super.key,
    required this.isLoading,
    required this.child,
    this.message,
  });

  final bool isLoading;
  final Widget child;
  final String? message;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Stack(
      children: [
        child,
        if (isLoading)
          Positioned.fill(
            child: ColoredBox(
              color: (isDark ? AppColors.navyDark : AppColors.white).withValues(alpha: 0.78),
              child: AppLoadingIndicator(message: message),
            ),
          ),
      ],
    );
  }
}
