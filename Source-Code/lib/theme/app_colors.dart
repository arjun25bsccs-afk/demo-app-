import 'package:material_ui/material_ui.dart';

/// Core color palette built around navy blue, teal, and white.
abstract final class AppColors {
  // Brand: Navy Blue
  static const Color navy = Color(0xFF0A2540);
  static const Color navyDark = Color(0xFF06182B);
  static const Color navyLight = Color(0xFF163A5F);
  static const Color navyMuted = Color(0xFF284D70);

  // Brand: Teal
  static const Color teal = Color(0xFF0E8A91);
  static const Color tealDark = Color(0xFF0A666C);
  static const Color tealLight = Color(0xFF2FB7C0);
  static const Color tealSoft = Color(0xFFE3F4F5);

  // Neutrals & Surfaces (Light)
  static const Color white = Color(0xFFFFFFFF);
  static const Color offWhite = Color(0xFFF5F9FA);
  static const Color surfaceMuted = Color(0xFFEAF2F4);
  static const Color borderLight = Color(0xFFD2E1E5);

  // Neutrals & Surfaces (Dark)
  static const Color darkBackground = Color(0xFF071624);
  static const Color darkSurface = Color(0xFF0D2235);
  static const Color darkSurfaceElevated = Color(0xFF143049);
  static const Color borderDark = Color(0xFF1F3D54);

  // Text
  static const Color textPrimary = navy;
  static const Color textSecondary = Color(0xFF4A6275);
  static const Color textOnDark = white;
  static const Color textOnDarkSecondary = Color(0xFFB5CAD8);

  // Semantic
  static const Color success = Color(0xFF15803D);
  static const Color warning = Color(0xFFD97706);
  static const Color error = Color(0xFFDC2626);
  static const Color info = teal;

  // Gradients
  static const LinearGradient heroGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [navy, teal],
  );

  static const LinearGradient accentGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [navyLight, tealLight],
  );
}
