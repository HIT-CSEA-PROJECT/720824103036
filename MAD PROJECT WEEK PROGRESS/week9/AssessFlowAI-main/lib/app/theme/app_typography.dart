import 'package:material_ui/material_ui.dart';

/// Typography hierarchy tailored for dense academic clarity and crisp mobile readability.
abstract final class AppTypography {
  static TextTheme buildTextTheme({
    required Color primaryText,
    required Color secondaryText,
  }) {
    return TextTheme(
      displaySmall: TextStyle(
        fontSize: 30,
        height: 1.18,
        fontWeight: FontWeight.w800,
        letterSpacing: -0.6,
        color: primaryText,
      ),
      headlineMedium: TextStyle(
        fontSize: 24,
        height: 1.24,
        fontWeight: FontWeight.w800,
        letterSpacing: -0.4,
        color: primaryText,
      ),
      headlineSmall: TextStyle(
        fontSize: 20,
        height: 1.28,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.25,
        color: primaryText,
      ),
      titleLarge: TextStyle(
        fontSize: 18,
        height: 1.32,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.15,
        color: primaryText,
      ),
      titleMedium: TextStyle(
        fontSize: 16,
        height: 1.35,
        fontWeight: FontWeight.w600,
        color: primaryText,
      ),
      titleSmall: TextStyle(
        fontSize: 14,
        height: 1.35,
        fontWeight: FontWeight.w600,
        color: primaryText,
      ),
      bodyLarge: TextStyle(
        fontSize: 15,
        height: 1.5,
        fontWeight: FontWeight.w400,
        color: primaryText,
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        height: 1.48,
        fontWeight: FontWeight.w400,
        color: secondaryText,
      ),
      bodySmall: TextStyle(
        fontSize: 12.5,
        height: 1.4,
        fontWeight: FontWeight.w400,
        color: secondaryText,
      ),
      labelLarge: TextStyle(
        fontSize: 14.5,
        height: 1.2,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.1,
        color: primaryText,
      ),
      labelMedium: TextStyle(
        fontSize: 12,
        height: 1.2,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.2,
        color: secondaryText,
      ),
      labelSmall: TextStyle(
        fontSize: 11,
        height: 1.2,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.35,
        color: secondaryText,
      ),
    );
  }
}
