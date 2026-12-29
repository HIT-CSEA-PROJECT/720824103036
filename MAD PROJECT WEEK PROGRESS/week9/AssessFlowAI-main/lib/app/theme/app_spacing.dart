import 'package:material_ui/material_ui.dart';

/// Consistent spacing, corner radius, and elevation tokens.
abstract final class AppSpacing {
  static const double xxs = 4;
  static const double xs = 8;
  static const double sm = 12;
  static const double md = 16;
  static const double lg = 20;
  static const double xl = 24;
  static const double xxl = 32;
  static const double xxxl = 48;

  static const double radiusSm = 12;
  static const double radiusMd = 16;
  static const double radiusLg = 20;
  static const double radiusXl = 24;
  static const double radiusPill = 999;

  static List<BoxShadow> softCardShadow(Color shadowColor) => [
        BoxShadow(
          color: shadowColor,
          blurRadius: 20,
          offset: const Offset(0, 8),
        ),
      ];

  static List<BoxShadow> subtleGlowShadow(Color accentColor) => [
        BoxShadow(
          color: accentColor.withValues(alpha: 0.24),
          blurRadius: 18,
          offset: const Offset(0, 8),
        ),
      ];
}
