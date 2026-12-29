import 'dart:convert';
import 'user_role.dart';

/// Authenticated user identity returned by the AssessFlowAI backend.
class SessionUser {
  const SessionUser({
    required this.userId,
    required this.email,
    required this.name,
    required this.role,
    this.studentProfileId,
    this.teacherProfileId,
    this.departmentId,
  });

  final String userId;
  final String email;
  final String name;
  final UserRole role;
  final String? studentProfileId;
  final String? teacherProfileId;
  final String? departmentId;

  String get initials {
    final parts = name
        .trim()
        .split(RegExp(r'\s+'))
        .where((p) => p.isNotEmpty)
        .toList();
    if (parts.isEmpty) return role.shortLabel.substring(0, 1).toUpperCase();
    if (parts.length == 1) return parts.first.substring(0, 1).toUpperCase();
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  factory SessionUser.fromJson(Map<String, dynamic> json) {
    return SessionUser(
      userId: (json['userId'] ?? json['id'] ?? '').toString(),
      email: (json['email'] ?? '').toString(),
      name: (json['name'] ?? '').toString(),
      role: UserRole.fromApi(json['role']?.toString()),
      studentProfileId: json['studentProfileId']?.toString(),
      teacherProfileId: json['teacherProfileId']?.toString(),
      departmentId: json['departmentId']?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
        'userId': userId,
        'email': email,
        'name': name,
        'role': role.apiValue,
        'studentProfileId': studentProfileId,
        'teacherProfileId': teacherProfileId,
        'departmentId': departmentId,
      };

  String toRawJson() => jsonEncode(toJson());

  factory SessionUser.fromRawJson(String raw) =>
      SessionUser.fromJson(jsonDecode(raw) as Map<String, dynamic>);
}
