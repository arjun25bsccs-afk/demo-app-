import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';
import 'app_spacing.dart';

/// Reusable decorations, button styles, and layout styles for screens and widgets.
abstract final class AppStyles {
  /// Standard bordered surface card decoration adapting to light/dark mode.
  static BoxDecoration cardDecoration(BuildContext context, {Color? color}) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return BoxDecoration(
      color: color ?? (isDark ? AppColors.darkSurface : AppColors.white),
      borderRadius: AppSpacing.borderRadiusLg,
      border: Border.all(
        color: isDark ? AppColors.borderDark : AppColors.borderLight,
      ),
    );
  }

  /// Highlighted navy-to-teal gradient card for hero banners and primary summaries.
  static const BoxDecoration heroCardDecoration = BoxDecoration(
    gradient: AppColors.heroGradient,
    borderRadius: AppSpacing.borderRadiusXl,
  );

  /// Subtle teal-tinted container for callouts, tips, and metric highlights.
  static BoxDecoration accentPanelDecoration(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return BoxDecoration(
      color: isDark ? AppColors.darkSurfaceElevated : AppColors.tealSoft,
      borderRadius: AppSpacing.borderRadiusMd,
      border: Border.all(
        color: isDark ? AppColors.borderDark : AppColors.teal.withValues(alpha: 0.25),
      ),
    );
  }

  /// High-contrast white pill button for use on dark/gradient hero surfaces.
  static ButtonStyle heroPrimaryButtonStyle(BuildContext context) {
    return FilledButton.styleFrom(
      backgroundColor: AppColors.white,
      foregroundColor: AppColors.navy,
      padding: AppSpacing.buttonPadding,
      shape: const RoundedRectangleBorder(borderRadius: AppSpacing.borderRadiusMd),
    );
  }

  /// Teal accent button for secondary CTAs on light or dark surfaces.
  static ButtonStyle tealButtonStyle() {
    return FilledButton.styleFrom(
      backgroundColor: AppColors.teal,
      foregroundColor: AppColors.white,
      padding: AppSpacing.buttonPadding,
      shape: const RoundedRectangleBorder(borderRadius: AppSpacing.borderRadiusMd),
    );
  }
}
