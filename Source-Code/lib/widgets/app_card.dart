import 'package:material_ui/material_ui.dart';

import '../theme/theme.dart';

enum AppCardVariant { standard, accent, hero }

/// Reusable themed card supporting standard, teal-accent, and navy-teal hero variants.
class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
    this.variant = AppCardVariant.standard,
    this.padding = AppSpacing.cardPadding,
    this.onTap,
  });

  final Widget child;
  final AppCardVariant variant;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final decoration = switch (variant) {
      AppCardVariant.standard => AppStyles.cardDecoration(context),
      AppCardVariant.accent => AppStyles.accentPanelDecoration(context),
      AppCardVariant.hero => AppStyles.heroCardDecoration,
    };

    final borderRadius = switch (variant) {
      AppCardVariant.standard => AppSpacing.borderRadiusLg,
      AppCardVariant.accent => AppSpacing.borderRadiusMd,
      AppCardVariant.hero => AppSpacing.borderRadiusXl,
    };

    final content = Container(
      padding: padding,
      decoration: decoration,
      child: child,
    );

    if (onTap == null) return content;

    return Material(
      color: Colors.transparent,
      borderRadius: borderRadius,
      child: InkWell(
        onTap: onTap,
        borderRadius: borderRadius,
        child: content,
      ),
    );
  }
}
