/// Application-wide constants for AssessFlowAI mobile foundation.
abstract final class AppConstants {
  static const String appName = 'AssessFlowAI';
  static const String tagline = 'From Performance to Potential';
  static const String productIdentity = 'AI-Powered Academic Intelligence Platform';
  static const String regulationCode = 'AR2025';
  static const String academicCycle = 'Academic Regulations 2025';
  static const String foundationPhaseBadge = 'Phase 1 • Mobile Foundation';

  // Local persistence keys (SharedPreferences)
  static const String prefOnboardingCompleted = 'assessflow_onboarding_completed';
  static const String prefThemeMode = 'assessflow_theme_mode';

  // Responsive layout breakpoints (logical pixels)
  static const double tabletBreakpoint = 600;
  static const double largeTabletBreakpoint = 900;
  static const double maxPhoneContentWidth = 540;
  static const double maxTabletContentWidth = 1040;
}
