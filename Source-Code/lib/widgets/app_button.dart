import 'package:material_ui/material_ui.dart';

import '../theme/theme.dart';

enum AppButtonVariant { primary, secondary, outlined, text, hero }

/// Reusable button supporting primary, secondary (teal), outlined, text, and hero variants.
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.variant = AppButtonVariant.primary,
    this.isLoading = false,
    this.isExpanded = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final AppButtonVariant variant;
  final bool isLoading;
  final bool isExpanded;

  @override
  Widget build(BuildContext context) {
    final effectiveOnPressed = isLoading ? null : onPressed;
    final child = _buildContent(context);
    final button = _buildButton(context, effectiveOnPressed, child);

    if (!isExpanded) return button;
    return SizedBox(width: double.infinity, child: button);
  }

  Widget _buildContent(BuildContext context) {
    if (isLoading) {
      final spinnerColor = switch (variant) {
        AppButtonVariant.outlined || AppButtonVariant.text => Theme.of(context).colorScheme.primary,
        AppButtonVariant.hero => AppColors.navy,
        AppButtonVariant.primary || AppButtonVariant.secondary => AppColors.white,
      };
      return SizedBox(
        height: 18,
        width: 18,
        child: CircularProgressIndicator(strokeWidth: 2.2, color: spinnerColor),
      );
    }

    if (icon == null) return Text(label);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 18),
        const SizedBox(width: AppSpacing.xs),
        Flexible(child: Text(label, overflow: TextOverflow.ellipsis)),
      ],
    );
  }

  Widget _buildButton(BuildContext context, VoidCallback? callback, Widget child) {
    return switch (variant) {
      AppButtonVariant.primary => FilledButton(onPressed: callback, child: child),
      AppButtonVariant.secondary => FilledButton(
          onPressed: callback,
          style: AppStyles.tealButtonStyle(),
          child: child,
        ),
      AppButtonVariant.outlined => OutlinedButton(onPressed: callback, child: child),
      AppButtonVariant.text => TextButton(onPressed: callback, child: child),
      AppButtonVariant.hero => FilledButton(
          onPressed: callback,
          style: AppStyles.heroPrimaryButtonStyle(context),
          child: child,
        ),
    };
  }
}
