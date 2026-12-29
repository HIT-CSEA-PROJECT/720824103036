import 'package:material_ui/material_ui.dart';

/// Core brand and semantic colors for AssessFlowAI.
abstract final class AppColors {
  // Primary Brand Palette
  static const Color deepBlue = Color(0xFF123B70);
  static const Color primaryBlue = Color(0xFF2878E5);
  static const Color electricCyan = Color(0xFF22C7D6);

  // Light Mode Surfaces & Ink
  static const Color lightBackground = Color(0xFFF5F8FD);
  static const Color white = Color(0xFFFFFFFF);
  static const Color darkText = Color(0xFF14243A);
  static const Color lightMutedText = Color(0xFF546881);
  static const Color lightSubtleText = Color(0xFF7D90A8);
  static const Color lightBorder = Color(0xFFDCE6F4);
  static const Color lightSurfaceElevated = Color(0xFFEDF3FC);

  // Dark Mode Surfaces & Ink
  static const Color darkBackground = Color(0xFF0A1424);
  static const Color darkSurface = Color(0xFF111F36);
  static const Color darkSurfaceElevated = Color(0xFF172947);
  static const Color darkTextPrimary = Color(0xFFEEF4FF);
  static const Color darkMutedText = Color(0xFFA3B6D1);
  static const Color darkSubtleText = Color(0xFF7890B0);
  static const Color darkBorder = Color(0xFF22385C);

  // Semantic Accents
  static const Color success = Color(0xFF18A979);
  static const Color warning = Color(0xFFF4A340);
  static const Color danger = Color(0xFFE65B67);
  static const Color info = Color(0xFF2878E5);

  // Signature Gradients
  static const LinearGradient brandHeroGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF0E2F5B),
      deepBlue,
      Color(0xFF1C5CB7),
      primaryBlue,
    ],
    stops: [0.0, 0.35, 0.72, 1.0],
  );

  static const LinearGradient aiAccentGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      primaryBlue,
      Color(0xFF1E9FE0),
      electricCyan,
    ],
  );

  static const LinearGradient splashCanvasGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFF0C274D),
      deepBlue,
      Color(0xFF174F99),
    ],
  );
}

/// Custom theme extension providing adaptive brand tokens for light and dark themes.
@immutable
class AssessFlowPalette extends ThemeExtension<AssessFlowPalette> {
  const AssessFlowPalette({
    required this.background,
    required this.cardSurface,
    required this.elevatedSurface,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.border,
    required this.deepBlue,
    required this.primaryBlue,
    required this.cyan,
    required this.success,
    required this.warning,
    required this.danger,
    required this.shadowColor,
  });

  final Color background;
  final Color cardSurface;
  final Color elevatedSurface;
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;
  final Color border;
  final Color deepBlue;
  final Color primaryBlue;
  final Color cyan;
  final Color success;
  final Color warning;
  final Color danger;
  final Color shadowColor;

  static const AssessFlowPalette light = AssessFlowPalette(
    background: AppColors.lightBackground,
    cardSurface: AppColors.white,
    elevatedSurface: AppColors.lightSurfaceElevated,
    textPrimary: AppColors.darkText,
    textSecondary: AppColors.lightMutedText,
    textMuted: AppColors.lightSubtleText,
    border: AppColors.lightBorder,
    deepBlue: AppColors.deepBlue,
    primaryBlue: AppColors.primaryBlue,
    cyan: AppColors.electricCyan,
    success: AppColors.success,
    warning: AppColors.warning,
    danger: AppColors.danger,
    shadowColor: Color(0x14123B70),
  );

  static const AssessFlowPalette dark = AssessFlowPalette(
    background: AppColors.darkBackground,
    cardSurface: AppColors.darkSurface,
    elevatedSurface: AppColors.darkSurfaceElevated,
    textPrimary: AppColors.darkTextPrimary,
    textSecondary: AppColors.darkMutedText,
    textMuted: AppColors.darkSubtleText,
    border: AppColors.darkBorder,
    deepBlue: AppColors.deepBlue,
    primaryBlue: Color(0xFF4C95F5),
    cyan: AppColors.electricCyan,
    success: Color(0xFF28C690),
    warning: AppColors.warning,
    danger: Color(0xFFEF727D),
    shadowColor: Color(0x55000000),
  );

  @override
  AssessFlowPalette copyWith({
    Color? background,
    Color? cardSurface,
    Color? elevatedSurface,
    Color? textPrimary,
    Color? textSecondary,
    Color? textMuted,
    Color? border,
    Color? deepBlue,
    Color? primaryBlue,
    Color? cyan,
    Color? success,
    Color? warning,
    Color? danger,
    Color? shadowColor,
  }) {
    return AssessFlowPalette(
      background: background ?? this.background,
      cardSurface: cardSurface ?? this.cardSurface,
      elevatedSurface: elevatedSurface ?? this.elevatedSurface,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textMuted: textMuted ?? this.textMuted,
      border: border ?? this.border,
      deepBlue: deepBlue ?? this.deepBlue,
      primaryBlue: primaryBlue ?? this.primaryBlue,
      cyan: cyan ?? this.cyan,
      success: success ?? this.success,
      warning: warning ?? this.warning,
      danger: danger ?? this.danger,
      shadowColor: shadowColor ?? this.shadowColor,
    );
  }

  @override
  AssessFlowPalette lerp(ThemeExtension<AssessFlowPalette>? other, double t) {
    if (other is! AssessFlowPalette) return this;
    return AssessFlowPalette(
      background: Color.lerp(background, other.background, t)!,
      cardSurface: Color.lerp(cardSurface, other.cardSurface, t)!,
      elevatedSurface: Color.lerp(elevatedSurface, other.elevatedSurface, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      border: Color.lerp(border, other.border, t)!,
      deepBlue: Color.lerp(deepBlue, other.deepBlue, t)!,
      primaryBlue: Color.lerp(primaryBlue, other.primaryBlue, t)!,
      cyan: Color.lerp(cyan, other.cyan, t)!,
      success: Color.lerp(success, other.success, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      danger: Color.lerp(danger, other.danger, t)!,
      shadowColor: Color.lerp(shadowColor, other.shadowColor, t)!,
    );
  }
}

extension AssessFlowThemeX on BuildContext {
  AssessFlowPalette get palette =>
      Theme.of(this).extension<AssessFlowPalette>() ?? AssessFlowPalette.light;

  bool get isDarkMode => Theme.of(this).brightness == Brightness.dark;
}
