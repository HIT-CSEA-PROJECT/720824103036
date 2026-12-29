import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import '../features/auth/domain/user_role.dart';
import '../features/auth/presentation/login_screen.dart';
import '../features/foundation/presentation/foundation_shell.dart';
import '../features/onboarding/presentation/onboarding_screen.dart';
import '../features/principal/presentation/principal_dashboard_screen.dart';
import '../features/role_hub/presentation/role_placeholder_screen.dart';
import '../features/splash/presentation/splash_screen.dart';
import '../features/student/presentation/student_dashboard_screen.dart';

/// Named route paths for AssessFlowAI mobile app (Phases 1–3).
abstract final class AppRoutes {
  static const String splash = '/splash';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String foundation = '/foundation';
  static const String principal = '/principal';
  static const String admin = '/role/admin';
  static const String hod = '/role/hod';
  static const String teacher = '/role/teacher';
  static const String student = '/role/student';
}

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: AppRoutes.splash,
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        name: 'splash',
        pageBuilder: (context, state) => _fadeSlidePage(
          state: state,
          child: const SplashScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.onboarding,
        name: 'onboarding',
        pageBuilder: (context, state) => _fadeSlidePage(
          state: state,
          child: const OnboardingScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.login,
        name: 'login',
        pageBuilder: (context, state) => _fadeSlidePage(
          state: state,
          child: const LoginScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.foundation,
        name: 'foundation',
        pageBuilder: (context, state) => _fadeSlidePage(
          state: state,
          child: const FoundationShellScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.principal,
        name: 'principal',
        pageBuilder: (context, state) => _fadeSlidePage(
          state: state,
          child: const PrincipalDashboardScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.admin,
        name: 'admin',
        pageBuilder: (context, state) => _fadeSlidePage(
          state: state,
          child: const RoleLandingScreen(expectedRole: UserRole.admin),
        ),
      ),
      GoRoute(
        path: AppRoutes.hod,
        name: 'hod',
        pageBuilder: (context, state) => _fadeSlidePage(
          state: state,
          child: const RoleLandingScreen(expectedRole: UserRole.hod),
        ),
      ),
      GoRoute(
        path: AppRoutes.teacher,
        name: 'teacher',
        pageBuilder: (context, state) => _fadeSlidePage(
          state: state,
          child: const RoleLandingScreen(expectedRole: UserRole.teacher),
        ),
      ),
      GoRoute(
        path: AppRoutes.student,
        name: 'student',
        pageBuilder: (context, state) => _fadeSlidePage(
          state: state,
          child: const StudentDashboardScreen(),
        ),
      ),
    ],
  );
});

CustomTransitionPage<void> _fadeSlidePage({
  required GoRouterState state,
  required Widget child,
}) {
  return CustomTransitionPage<void>(
    key: state.pageKey,
    child: child,
    transitionDuration: const Duration(milliseconds: 340),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final curved = CurvedAnimation(
        parent: animation,
        curve: Curves.easeOutCubic,
      );
      return FadeTransition(
        opacity: curved,
        child: SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0.03, 0),
            end: Offset.zero,
          ).animate(curved),
          child: child,
        ),
      );
    },
  );
}
