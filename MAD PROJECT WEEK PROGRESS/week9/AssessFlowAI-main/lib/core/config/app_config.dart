/// Environment and backend API configuration for AssessFlowAI mobile app.
///
/// Defaults to the production AssessFlowAI backend on Vercel.
/// Override at build/run time with:
/// `--dart-define=API_BASE_URL=https://your-host.example.com`
abstract final class AppConfig {
  static const String apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://assessflow-ai.vercel.app',
  );

  static const Duration connectTimeout = Duration(seconds: 20);
  static const Duration receiveTimeout = Duration(seconds: 25);

  // Auth endpoints
  static const String loginPath = '/api/auth/login';
  static const String sessionPath = '/api/auth/session';
  static const String logoutPath = '/api/auth/logout';

  // Shared endpoints
  static const String notificationsPath = '/api/notifications';
  static const String announcementsPath = '/api/announcements';

  // Principal endpoints (read-only + server-side AI)
  static const String principalOverviewPath = '/api/principal/overview';
  static const String principalAiPath = '/api/principal/ai';

  // Role overview endpoints
  static const String adminOverviewPath = '/api/admin/overview';
  static const String hodOverviewPath = '/api/hod/overview';
  static const String teacherOverviewPath = '/api/teacher/overview';
  static const String studentOverviewPath = '/api/student/overview';
}
