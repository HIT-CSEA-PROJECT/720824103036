/// Immutable domain models for the Principal Dashboard (Phase 3).
/// Maps directly to `/api/principal/overview` and `/api/principal/ai`.
class PrincipalInstitutionInfo {
  const PrincipalInstitutionInfo({
    required this.name,
    required this.regulationCode,
    required this.academicYear,
    required this.activeSemesterType,
    required this.minAttendancePct,
  });

  final String name;
  final String regulationCode;
  final String academicYear;
  final String activeSemesterType;
  final double minAttendancePct;

  factory PrincipalInstitutionInfo.fromJson(Map<String, dynamic> json) {
    return PrincipalInstitutionInfo(
      name: (json['name'] ?? 'AssessFlowAI Institute').toString(),
      regulationCode: (json['regulationCode'] ?? 'AR2025').toString(),
      academicYear: (json['academicYear'] ?? '2025-2026').toString(),
      activeSemesterType: (json['activeSemesterType'] ?? 'ODD').toString(),
      minAttendancePct: _toDouble(json['minAttendancePct'], 80),
    );
  }
}

class PrincipalStats {
  const PrincipalStats({
    required this.totalStudents,
    required this.totalTeachers,
    required this.totalDepartments,
    required this.totalSubjects,
    required this.activeUsers,
    required this.overallAttendancePct,
    required this.avgInternalMarks,
    required this.internalMaxMarks,
    required this.passPercentage,
    required this.highRiskCount,
    required this.mediumRiskCount,
    required this.lowRiskCount,
    required this.unreadNotifications,
  });

  final int totalStudents;
  final int totalTeachers;
  final int totalDepartments;
  final int totalSubjects;
  final int activeUsers;
  final double overallAttendancePct;
  final double avgInternalMarks;
  final double internalMaxMarks;
  final double passPercentage;
  final int highRiskCount;
  final int mediumRiskCount;
  final int lowRiskCount;
  final int unreadNotifications;

  factory PrincipalStats.fromJson(Map<String, dynamic> json) {
    return PrincipalStats(
      totalStudents: _toInt(json['totalStudents']),
      totalTeachers: _toInt(json['totalTeachers']),
      totalDepartments: _toInt(json['totalDepartments']),
      totalSubjects: _toInt(json['totalSubjects']),
      activeUsers: _toInt(json['activeUsers']),
      overallAttendancePct: _toDouble(json['overallAttendancePct']),
      avgInternalMarks: _toDouble(json['avgInternalMarks']),
      internalMaxMarks: _toDouble(json['internalMaxMarks'], 40),
      passPercentage: _toDouble(json['passPercentage']),
      highRiskCount: _toInt(json['highRiskCount']),
      mediumRiskCount: _toInt(json['mediumRiskCount']),
      lowRiskCount: _toInt(json['lowRiskCount']),
      unreadNotifications: _toInt(json['unreadNotifications']),
    );
  }
}

class InternalAssessmentComponents {
  const InternalAssessmentComponents({
    required this.assignment,
    required this.quiz,
    required this.caseStudy,
    required this.lab,
    required this.attendance,
    required this.total,
    required this.maxTotal,
  });

  final double assignment;
  final double quiz;
  final double caseStudy;
  final double lab;
  final double attendance;
  final double total;
  final double maxTotal;

  factory InternalAssessmentComponents.fromJson(Map<String, dynamic> json) {
    return InternalAssessmentComponents(
      assignment: _toDouble(json['assignment']),
      quiz: _toDouble(json['quiz']),
      caseStudy: _toDouble(json['caseStudy']),
      lab: _toDouble(json['lab']),
      attendance: _toDouble(json['attendance']),
      total: _toDouble(json['total']),
      maxTotal: _toDouble(json['maxTotal'], 40),
    );
  }
}

class ScoreBands {
  const ScoreBands({
    required this.distinction,
    required this.firstClass,
    required this.pass,
    required this.needsSupport,
  });

  final int distinction;
  final int firstClass;
  final int pass;
  final int needsSupport;

  factory ScoreBands.fromJson(Map<String, dynamic> json) {
    return ScoreBands(
      distinction: _toInt(json['distinction']),
      firstClass: _toInt(json['firstClass']),
      pass: _toInt(json['pass']),
      needsSupport: _toInt(json['needsSupport']),
    );
  }
}

class DepartmentMetric {
  const DepartmentMetric({
    required this.id,
    required this.code,
    required this.name,
    required this.hodName,
    required this.students,
    required this.teachers,
    required this.subjects,
    required this.avgInternalMarks,
    required this.avgAttendancePct,
    required this.passPercentage,
    required this.highRiskCount,
  });

  final String id;
  final String code;
  final String name;
  final String hodName;
  final int students;
  final int teachers;
  final int subjects;
  final double avgInternalMarks;
  final double avgAttendancePct;
  final double passPercentage;
  final int highRiskCount;

  factory DepartmentMetric.fromJson(Map<String, dynamic> json) {
    return DepartmentMetric(
      id: (json['id'] ?? '').toString(),
      code: (json['code'] ?? '').toString(),
      name: (json['name'] ?? '').toString(),
      hodName: (json['hodName'] ?? 'Unassigned').toString(),
      students: _toInt(json['students']),
      teachers: _toInt(json['teachers']),
      subjects: _toInt(json['subjects']),
      avgInternalMarks: _toDouble(json['avgInternalMarks']),
      avgAttendancePct: _toDouble(json['avgAttendancePct']),
      passPercentage: _toDouble(json['passPercentage']),
      highRiskCount: _toInt(json['highRiskCount']),
    );
  }
}

class FacultyMetric {
  const FacultyMetric({
    required this.id,
    required this.employeeId,
    required this.name,
    required this.email,
    required this.designation,
    required this.departmentCode,
    required this.departmentName,
    required this.assignedSubjectsCount,
    required this.avgStudentMarks,
    required this.avgAttendancePct,
    required this.isActive,
  });

  final String id;
  final String employeeId;
  final String name;
  final String email;
  final String designation;
  final String departmentCode;
  final String departmentName;
  final int assignedSubjectsCount;
  final double avgStudentMarks;
  final double avgAttendancePct;
  final bool isActive;

  factory FacultyMetric.fromJson(Map<String, dynamic> json) {
    return FacultyMetric(
      id: (json['id'] ?? '').toString(),
      employeeId: (json['employeeId'] ?? '').toString(),
      name: (json['name'] ?? '').toString(),
      email: (json['email'] ?? '').toString(),
      designation: (json['designation'] ?? '').toString(),
      departmentCode: (json['departmentCode'] ?? '').toString(),
      departmentName: (json['departmentName'] ?? '').toString(),
      assignedSubjectsCount: _toInt(json['assignedSubjectsCount']),
      avgStudentMarks: _toDouble(json['avgStudentMarks']),
      avgAttendancePct: _toDouble(json['avgAttendancePct']),
      isActive: json['isActive'] != false,
    );
  }
}

class RiskIndicatorItem {
  const RiskIndicatorItem({
    required this.id,
    required this.studentName,
    required this.registerNumber,
    required this.semester,
    required this.departmentCode,
    required this.subjectCode,
    required this.subjectName,
    required this.riskLevel,
    required this.reasons,
    required this.advisoryNote,
    this.teacherDecision,
  });

  final String id;
  final String studentName;
  final String registerNumber;
  final int semester;
  final String departmentCode;
  final String subjectCode;
  final String subjectName;
  final String riskLevel;
  final List<String> reasons;
  final String advisoryNote;
  final String? teacherDecision;

  factory RiskIndicatorItem.fromJson(Map<String, dynamic> json) {
    final rawReasons = json['reasons'];
    return RiskIndicatorItem(
      id: (json['id'] ?? '').toString(),
      studentName: (json['studentName'] ?? '').toString(),
      registerNumber: (json['registerNumber'] ?? '').toString(),
      semester: _toInt(json['semester']),
      departmentCode: (json['departmentCode'] ?? '').toString(),
      subjectCode: (json['subjectCode'] ?? '').toString(),
      subjectName: (json['subjectName'] ?? '').toString(),
      riskLevel: (json['riskLevel'] ?? 'LOW').toString().toUpperCase(),
      reasons: rawReasons is List
          ? rawReasons.map((e) => e.toString()).toList()
          : const [],
      advisoryNote: (json['advisoryNote'] ?? '').toString(),
      teacherDecision: json['teacherDecision']?.toString(),
    );
  }
}

class AnnouncementItem {
  const AnnouncementItem({
    required this.id,
    required this.title,
    required this.content,
    required this.scope,
    required this.isPinned,
    required this.authorName,
    required this.authorRole,
    this.departmentCode,
    this.createdAt,
  });

  final String id;
  final String title;
  final String content;
  final String scope;
  final bool isPinned;
  final String authorName;
  final String authorRole;
  final String? departmentCode;
  final DateTime? createdAt;

  factory AnnouncementItem.fromJson(Map<String, dynamic> json) {
    return AnnouncementItem(
      id: (json['id'] ?? '').toString(),
      title: (json['title'] ?? '').toString(),
      content: (json['content'] ?? '').toString(),
      scope: (json['scope'] ?? 'INSTITUTION').toString(),
      isPinned: json['isPinned'] == true,
      authorName: (json['authorName'] ?? '').toString(),
      authorRole: (json['authorRole'] ?? '').toString(),
      departmentCode: json['departmentCode']?.toString(),
      createdAt: json['createdAt'] != null
          ? DateTime.tryParse(json['createdAt'].toString())
          : null,
    );
  }
}

class InstitutionalInsight {
  const InstitutionalInsight({
    required this.title,
    required this.detail,
    required this.tone,
  });

  final String title;
  final String detail;
  final String tone;

  factory InstitutionalInsight.fromJson(Map<String, dynamic> json) {
    return InstitutionalInsight(
      title: (json['title'] ?? '').toString(),
      detail: (json['detail'] ?? '').toString(),
      tone: (json['tone'] ?? 'primary').toString(),
    );
  }
}

class PrincipalOverviewData {
  const PrincipalOverviewData({
    required this.institution,
    required this.stats,
    required this.components,
    required this.scoreBands,
    required this.totalEvaluatedRecords,
    required this.departments,
    required this.faculty,
    required this.riskIndicators,
    required this.announcements,
    required this.insights,
    required this.aiProviderConfigured,
  });

  final PrincipalInstitutionInfo institution;
  final PrincipalStats stats;
  final InternalAssessmentComponents components;
  final ScoreBands scoreBands;
  final int totalEvaluatedRecords;
  final List<DepartmentMetric> departments;
  final List<FacultyMetric> faculty;
  final List<RiskIndicatorItem> riskIndicators;
  final List<AnnouncementItem> announcements;
  final List<InstitutionalInsight> insights;
  final bool aiProviderConfigured;

  factory PrincipalOverviewData.fromJson(Map<String, dynamic> json) {
    final ia = (json['internalAssessmentAnalytics'] as Map<String, dynamic>?) ??
        const {};
    return PrincipalOverviewData(
      institution: PrincipalInstitutionInfo.fromJson(
        (json['institution'] as Map<String, dynamic>?) ?? const {},
      ),
      stats: PrincipalStats.fromJson(
        (json['stats'] as Map<String, dynamic>?) ?? const {},
      ),
      components: InternalAssessmentComponents.fromJson(
        (ia['components'] as Map<String, dynamic>?) ?? const {},
      ),
      scoreBands: ScoreBands.fromJson(
        (ia['bands'] as Map<String, dynamic>?) ?? const {},
      ),
      totalEvaluatedRecords: _toInt(ia['totalEvaluatedRecords']),
      departments: ((json['departmentPerformance'] as List?) ?? const [])
          .whereType<Map<String, dynamic>>()
          .map(DepartmentMetric.fromJson)
          .toList(),
      faculty: ((json['facultyOverview'] as List?) ?? const [])
          .whereType<Map<String, dynamic>>()
          .map(FacultyMetric.fromJson)
          .toList(),
      riskIndicators: ((json['riskIndicators'] as List?) ?? const [])
          .whereType<Map<String, dynamic>>()
          .map(RiskIndicatorItem.fromJson)
          .toList(),
      announcements: ((json['announcements'] as List?) ?? const [])
          .whereType<Map<String, dynamic>>()
          .map(AnnouncementItem.fromJson)
          .toList(),
      insights: ((json['aiInsights'] as List?) ?? const [])
          .whereType<Map<String, dynamic>>()
          .map(InstitutionalInsight.fromJson)
          .toList(),
      aiProviderConfigured: json['aiProviderConfigured'] == true,
    );
  }
}

class PrincipalAiMessage {
  const PrincipalAiMessage({
    required this.isUser,
    required this.text,
    required this.timestamp,
    this.isError = false,
  });

  final bool isUser;
  final String text;
  final DateTime timestamp;
  final bool isError;
}

int _toInt(Object? value, [int fallback = 0]) {
  if (value is int) return value;
  if (value is num) return value.round();
  return int.tryParse(value?.toString() ?? '') ?? fallback;
}

double _toDouble(Object? value, [double fallback = 0]) {
  if (value is double) return value;
  if (value is num) return value.toDouble();
  return double.tryParse(value?.toString() ?? '') ?? fallback;
}
