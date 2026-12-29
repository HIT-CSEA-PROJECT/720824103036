import '../../../core/widgets/app_badges.dart';

/// Authenticated user roles supported by AssessFlowAI.
///
/// Role authority always comes from the verified backend JWT/session response,
/// never from a client-side picker.
enum UserRole {
  student,
  teacher,
  hod,
  admin,
  principal;

  String get apiValue => name.toUpperCase();

  String get displayName {
    switch (this) {
      case UserRole.student:
        return 'Student';
      case UserRole.teacher:
        return 'Teacher';
      case UserRole.hod:
        return 'Head of Department';
      case UserRole.admin:
        return 'Administrator';
      case UserRole.principal:
        return 'Principal';
    }
  }

  String get shortLabel {
    switch (this) {
      case UserRole.student:
        return 'Student';
      case UserRole.teacher:
        return 'Teacher';
      case UserRole.hod:
        return 'HOD';
      case UserRole.admin:
        return 'Admin';
      case UserRole.principal:
        return 'Principal';
    }
  }

  String get routePath {
    switch (this) {
      case UserRole.principal:
        return '/principal';
      case UserRole.admin:
        return '/role/admin';
      case UserRole.hod:
        return '/role/hod';
      case UserRole.teacher:
        return '/role/teacher';
      case UserRole.student:
        return '/role/student';
    }
  }

  BadgeTone get badgeTone {
    switch (this) {
      case UserRole.principal:
        return BadgeTone.cyan;
      case UserRole.admin:
        return BadgeTone.primary;
      case UserRole.hod:
        return BadgeTone.success;
      case UserRole.teacher:
        return BadgeTone.warning;
      case UserRole.student:
        return BadgeTone.neutral;
    }
  }

  static UserRole fromApi(String? value) {
    switch ((value ?? '').trim().toUpperCase()) {
      case 'PRINCIPAL':
        return UserRole.principal;
      case 'ADMIN':
        return UserRole.admin;
      case 'HOD':
        return UserRole.hod;
      case 'TEACHER':
        return UserRole.teacher;
      case 'STUDENT':
        return UserRole.student;
      default:
        throw FormatException('Unsupported user role: $value');
    }
  }
}
