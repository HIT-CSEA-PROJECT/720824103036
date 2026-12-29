/// Immutable domain models for the Student Dashboard (Phase 4).
/// Maps directly to `GET /api/student/overview`.
class StudentProfileInfo {
  const StudentProfileInfo({
    required this.registerNumber,
    required this.semester,
    required this.section,
    required this.departmentCode,
    required this.departmentName,
  });

  final String registerNumber;
  final int semester;
  final String section;
  final String departmentCode;
  final String departmentName;

  factory StudentProfileInfo.fromJson(Map<String, dynamic> json) {
    final dept = (json['department'] as Map<String, dynamic>?) ?? const {};
    return StudentProfileInfo(
      registerNumber: (json['registerNumber'] ?? '').toString(),
      semester: _toInt(json['semester']),
      section: (json['section'] ?? 'A').toString(),
      departmentCode: (dept['code'] ?? '').toString(),
      departmentName: (dept['name'] ?? '').toString(),
    );
  }
}

class StudentStats {
  const StudentStats({
    required this.overallAttendancePct,
    required this.pendingAssignmentsCount,
    required this.upcomingQuizzesCount,
    required this.avgInternalMarks,
    required this.certificatesCount,
  });

  final double overallAttendancePct;
  final int pendingAssignmentsCount;
  final int upcomingQuizzesCount;
  final double avgInternalMarks;
  final int certificatesCount;

  factory StudentStats.fromJson(Map<String, dynamic> json) {
    return StudentStats(
      overallAttendancePct: _toDouble(json['overallAttendancePct'], 0),
      pendingAssignmentsCount: _toInt(json['pendingAssignmentsCount']),
      upcomingQuizzesCount: _toInt(json['upcomingQuizzesCount']),
      avgInternalMarks: _toDouble(json['avgInternalMarks'], 0),
      certificatesCount: _toInt(json['certificatesCount']),
    );
  }
}

class SubjectAttendanceItem {
  const SubjectAttendanceItem({
    required this.subjectId,
    required this.code,
    required this.name,
    required this.attended,
    required this.total,
    required this.percentage,
    required this.ar2025Eligible,
  });

  final String subjectId;
  final String code;
  final String name;
  final int attended;
  final int total;
  final double percentage;
  final bool ar2025Eligible;

  factory SubjectAttendanceItem.fromJson(Map<String, dynamic> json) {
    return SubjectAttendanceItem(
      subjectId: (json['subjectId'] ?? '').toString(),
      code: (json['code'] ?? '').toString(),
      name: (json['name'] ?? '').toString(),
      attended: _toInt(json['attended']),
      total: _toInt(json['total']),
      percentage: _toDouble(json['percentage'], 0),
      ar2025Eligible: json['ar2025Eligible'] == true,
    );
  }
}

class StudentInternalMarkItem {
  const StudentInternalMarkItem({
    required this.subjectCode,
    required this.subjectName,
    required this.assignmentMarks,
    required this.quizMarks,
    required this.caseStudyMarks,
    required this.labMarks,
    required this.attendanceMarks,
    required this.totalMarks,
    required this.maxMarks,
    required this.attendancePct,
    required this.isExamEligible,
  });

  final String subjectCode;
  final String subjectName;
  final double assignmentMarks;
  final double quizMarks;
  final double caseStudyMarks;
  final double labMarks;
  final double attendanceMarks;
  final double totalMarks;
  final double maxMarks;
  final double attendancePct;
  final bool isExamEligible;

  factory StudentInternalMarkItem.fromJson(Map<String, dynamic> json) {
    final subject = (json['subject'] as Map<String, dynamic>?) ?? const {};
    return StudentInternalMarkItem(
      subjectCode: (subject['code'] ?? '').toString(),
      subjectName: (subject['name'] ?? '').toString(),
      assignmentMarks: _toDouble(json['assignmentMarks']),
      quizMarks: _toDouble(json['quizMarks']),
      caseStudyMarks: _toDouble(json['caseStudyMarks']),
      labMarks: _toDouble(json['labMarks']),
      attendanceMarks: _toDouble(json['attendanceMarks']),
      totalMarks: _toDouble(json['totalMarks']),
      maxMarks: _toDouble(subject['internalMaxMarks'], 40),
      attendancePct: _toDouble(json['attendancePct']),
      isExamEligible: json['isExamEligible'] != false,
    );
  }
}

class StudentAssignmentItem {
  const StudentAssignmentItem({
    required this.id,
    required this.title,
    required this.subjectCode,
    required this.subjectName,
    required this.dueDate,
    required this.maxMarks,
    required this.isSubmitted,
    required this.statusLabel,
  });

  final String id;
  final String title;
  final String subjectCode;
  final String subjectName;
  final DateTime? dueDate;
  final double maxMarks;
  final bool isSubmitted;
  final String statusLabel;

  factory StudentAssignmentItem.fromJson(Map<String, dynamic> json) {
    final subject = (json['subject'] as Map<String, dynamic>?) ?? const {};
    final submissions = (json['submissions'] as List?) ?? const [];
    final firstSub =
        submissions.isNotEmpty && submissions.first is Map<String, dynamic>
            ? submissions.first as Map<String, dynamic>
            : null;
    return StudentAssignmentItem(
      id: (json['id'] ?? '').toString(),
      title: (json['title'] ?? '').toString(),
      subjectCode: (subject['code'] ?? '').toString(),
      subjectName: (subject['name'] ?? '').toString(),
      dueDate: json['dueDate'] != null
          ? DateTime.tryParse(json['dueDate'].toString())
          : null,
      maxMarks: _toDouble(json['maxMarks'], 10),
      isSubmitted: firstSub != null,
      statusLabel: firstSub?['status']?.toString() ?? 'PENDING',
    );
  }
}

class StudentQuizItem {
  const StudentQuizItem({
    required this.id,
    required this.title,
    required this.subjectCode,
    required this.durationMinutes,
    required this.isOpen,
    required this.hasAttempted,
    this.score,
  });

  final String id;
  final String title;
  final String subjectCode;
  final int durationMinutes;
  final bool isOpen;
  final bool hasAttempted;
  final double? score;

  factory StudentQuizItem.fromJson(Map<String, dynamic> json) {
    final subject = (json['subject'] as Map<String, dynamic>?) ?? const {};
    final attempt = json['attempt'] as Map<String, dynamic>?;
    return StudentQuizItem(
      id: (json['id'] ?? '').toString(),
      title: (json['title'] ?? '').toString(),
      subjectCode: (subject['code'] ?? '').toString(),
      durationMinutes: _toInt(json['durationMinutes'], 20),
      isOpen: json['isOpen'] == true,
      hasAttempted: attempt != null,
      score: attempt?['score'] is num
          ? (attempt!['score'] as num).toDouble()
          : null,
    );
  }
}

class StudentRiskItem {
  const StudentRiskItem({
    required this.subjectCode,
    required this.riskLevel,
    required this.advisoryNote,
  });

  final String subjectCode;
  final String riskLevel;
  final String advisoryNote;

  factory StudentRiskItem.fromJson(Map<String, dynamic> json) {
    final subject = (json['subject'] as Map<String, dynamic>?) ?? const {};
    return StudentRiskItem(
      subjectCode: (subject['code'] ?? '').toString(),
      riskLevel: (json['riskLevel'] ?? 'LOW').toString().toUpperCase(),
      advisoryNote: (json['advisoryNote'] ?? '').toString(),
    );
  }
}

class StudentAnnouncementItem {
  const StudentAnnouncementItem({
    required this.id,
    required this.title,
    required this.content,
    required this.scope,
    required this.isPinned,
    required this.authorName,
    this.subjectCode,
  });

  final String id;
  final String title;
  final String content;
  final String scope;
  final bool isPinned;
  final String authorName;
  final String? subjectCode;

  factory StudentAnnouncementItem.fromJson(Map<String, dynamic> json) {
    final author = (json['author'] as Map<String, dynamic>?) ?? const {};
    final subject = json['subject'] as Map<String, dynamic>?;
    return StudentAnnouncementItem(
      id: (json['id'] ?? '').toString(),
      title: (json['title'] ?? '').toString(),
      content: (json['content'] ?? '').toString(),
      scope: (json['scope'] ?? 'INSTITUTION').toString(),
      isPinned: json['isPinned'] == true,
      authorName: (author['name'] ?? '').toString(),
      subjectCode: subject?['code']?.toString(),
    );
  }
}

class StudentOverviewData {
  const StudentOverviewData({
    required this.profile,
    required this.stats,
    required this.subjectAttendance,
    required this.internals,
    required this.assignments,
    required this.quizzes,
    required this.risks,
    required this.announcements,
  });

  final StudentProfileInfo profile;
  final StudentStats stats;
  final List<SubjectAttendanceItem> subjectAttendance;
  final List<StudentInternalMarkItem> internals;
  final List<StudentAssignmentItem> assignments;
  final List<StudentQuizItem> quizzes;
  final List<StudentRiskItem> risks;
  final List<StudentAnnouncementItem> announcements;

  factory StudentOverviewData.fromJson(Map<String, dynamic> json) {
    return StudentOverviewData(
      profile: StudentProfileInfo.fromJson(
        (json['profile'] as Map<String, dynamic>?) ?? const {},
      ),
      stats: StudentStats.fromJson(
        (json['stats'] as Map<String, dynamic>?) ?? const {},
      ),
      subjectAttendance: ((json['subjectAttendance'] as List?) ?? const [])
          .whereType<Map<String, dynamic>>()
          .map(SubjectAttendanceItem.fromJson)
          .toList(),
      internals: ((json['internals'] as List?) ?? const [])
          .whereType<Map<String, dynamic>>()
          .map(StudentInternalMarkItem.fromJson)
          .toList(),
      assignments: ((json['assignments'] as List?) ?? const [])
          .whereType<Map<String, dynamic>>()
          .map(StudentAssignmentItem.fromJson)
          .toList(),
      quizzes: ((json['quizzes'] as List?) ?? const [])
          .whereType<Map<String, dynamic>>()
          .map(StudentQuizItem.fromJson)
          .toList(),
      risks: ((json['risks'] as List?) ?? const [])
          .whereType<Map<String, dynamic>>()
          .map(StudentRiskItem.fromJson)
          .toList(),
      announcements: ((json['announcements'] as List?) ?? const [])
          .whereType<Map<String, dynamic>>()
          .map(StudentAnnouncementItem.fromJson)
          .toList(),
    );
  }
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
