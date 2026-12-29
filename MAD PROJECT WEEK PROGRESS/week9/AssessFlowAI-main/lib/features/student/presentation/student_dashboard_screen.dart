import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import '../../../app/router.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/theme_provider.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/widgets/widgets.dart';
import '../../auth/application/auth_controller.dart';
import '../data/student_repository.dart';
import '../domain/student_models.dart';

/// Phase 4 Student Dashboard connected to real `/api/student/overview` data.
/// Enforces AR2025 80% attendance eligibility and 40-mark internal scale.
class StudentDashboardScreen extends ConsumerStatefulWidget {
  const StudentDashboardScreen({super.key});

  @override
  ConsumerState<StudentDashboardScreen> createState() =>
      _StudentDashboardScreenState();
}

class _StudentDashboardScreenState
    extends ConsumerState<StudentDashboardScreen> {
  int _selectedIndex = 0;

  static const _destinations = <NavDestinationSpec>[
    NavDestinationSpec(
      label: 'Home',
      icon: Icons.home_outlined,
      selectedIcon: Icons.home_rounded,
    ),
    NavDestinationSpec(
      label: 'Attend',
      icon: Icons.fact_check_outlined,
      selectedIcon: Icons.fact_check_rounded,
    ),
    NavDestinationSpec(
      label: 'Marks',
      icon: Icons.analytics_outlined,
      selectedIcon: Icons.analytics_rounded,
    ),
    NavDestinationSpec(
      label: 'Tasks',
      icon: Icons.assignment_outlined,
      selectedIcon: Icons.assignment_rounded,
    ),
    NavDestinationSpec(
      label: 'Profile',
      icon: Icons.person_outline_rounded,
      selectedIcon: Icons.person_rounded,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final overviewAsync = ref.watch(studentOverviewProvider);
    final authUser = ref.watch(authControllerProvider).user;

    return AdaptiveAppScaffold(
      selectedIndex: _selectedIndex,
      onDestinationSelected: (idx) => setState(() => _selectedIndex = idx),
      destinations: _destinations,
      titleWidget: Row(
        children: [
          const AssessFlowLogoMark(size: 30),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Student Portal',
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  overviewAsync.value?.profile.registerNumber.isNotEmpty == true
                      ? overviewAsync.value!.profile.registerNumber
                      : 'AR2025',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: context.palette.textSecondary,
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
      actions: [
        IconButton(
          tooltip: 'Refresh academic data',
          icon: const Icon(Icons.refresh_rounded),
          onPressed: () => ref.invalidate(studentOverviewProvider),
        ),
        const ThemeToggleButton(),
      ],
      body: switch (_selectedIndex) {
        0 => _buildHomeTab(context, overviewAsync, authUser?.name),
        1 => _buildAttendanceTab(context, overviewAsync),
        2 => _buildMarksTab(context, overviewAsync),
        3 => _buildTasksTab(context, overviewAsync),
        _ => _buildProfileTab(context, overviewAsync),
      },
    );
  }

  Widget _buildAsyncBody(
    BuildContext context,
    AsyncValue<StudentOverviewData> asyncData,
    Widget Function(StudentOverviewData data) builder,
  ) {
    return asyncData.when(
      loading: () => const Center(
        child: Padding(
          padding: EdgeInsets.all(32),
          child: CircularProgressIndicator(),
        ),
      ),
      error: (err, _) => Center(
        child: Padding(
          padding: EdgeInsets.all(Responsive.horizontalPadding(context)),
          child: AssessFlowCard(
            padding: const EdgeInsets.all(22),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.cloud_off_rounded,
                  color: AppColors.danger,
                  size: 40,
                ),
                const SizedBox(height: 12),
                Text(
                  'Unable to Load Academic Overview',
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(fontWeight: FontWeight.w700),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  err.toString(),
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(color: context.palette.textSecondary),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                AssessFlowPrimaryButton(
                  label: 'Retry',
                  icon: Icons.refresh_rounded,
                  onPressed: () => ref.invalidate(studentOverviewProvider),
                ),
              ],
            ),
          ),
        ),
      ),
      data: (data) => RefreshIndicator(
        onRefresh: () async => ref.refresh(studentOverviewProvider.future),
        child: builder(data),
      ),
    );
  }

  Widget _buildHomeTab(
    BuildContext context,
    AsyncValue<StudentOverviewData> asyncData,
    String? userName,
  ) {
    return _buildAsyncBody(context, asyncData, (data) {
      final pad = Responsive.horizontalPadding(context);
      final stats = data.stats;
      final eligible = stats.overallAttendancePct >= 80;

      return ListView(
        padding: EdgeInsets.fromLTRB(pad, 14, pad, 24),
        children: [
          AssessFlowHeroCard(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: [
                    StatusBadge(
                      label:
                          '${data.profile.departmentCode} • Sem ${data.profile.semester} (${data.profile.section})',
                      tone: BadgeTone.cyan,
                      compact: true,
                    ),
                    StatusBadge(
                      label: eligible ? 'AR2025 Eligible' : 'Attendance Alert',
                      tone: eligible ? BadgeTone.success : BadgeTone.danger,
                      compact: true,
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Text(
                  'Hello, ${userName ?? 'Student'}',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Reg No: ${data.profile.registerNumber} • ${data.profile.departmentName}',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Colors.white.withValues(alpha: 0.86),
                      ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: _HeroStat(
                        value:
                            '${stats.overallAttendancePct.toStringAsFixed(1)}%',
                        label: 'Attendance',
                      ),
                    ),
                    Expanded(
                      child: _HeroStat(
                        value:
                            '${stats.avgInternalMarks.toStringAsFixed(1)}/40',
                        label: 'Internal Avg',
                      ),
                    ),
                    Expanded(
                      child: _HeroStat(
                        value: '${stats.certificatesCount}',
                        label: 'Certificates',
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          const SectionHeader(title: 'Quick Statistics'),
          const SizedBox(height: 10),
          GridView.count(
            crossAxisCount: Responsive.isTabletOrLarger(context) ? 4 : 2,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: Responsive.isTabletOrLarger(context) ? 1.35 : 1.15,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              StatMetricCard(
                title: 'Attendance',
                value: '${stats.overallAttendancePct.toStringAsFixed(1)}%',
                icon: Icons.fact_check_rounded,
                accentColor: eligible ? AppColors.success : AppColors.danger,
              ),
              StatMetricCard(
                title: 'Internal Avg',
                value: '${stats.avgInternalMarks.toStringAsFixed(1)}/40',
                icon: Icons.grade_rounded,
                accentColor: AppColors.primaryBlue,
              ),
              StatMetricCard(
                title: 'Pending Tasks',
                value: '${stats.pendingAssignmentsCount}',
                icon: Icons.assignment_late_rounded,
                accentColor: stats.pendingAssignmentsCount > 0
                    ? AppColors.warning
                    : AppColors.success,
              ),
              StatMetricCard(
                title: 'Open Quizzes',
                value: '${stats.upcomingQuizzesCount}',
                icon: Icons.quiz_rounded,
                accentColor: AppColors.electricCyan,
              ),
            ],
          ),
          if (data.risks.any((r) => r.riskLevel != 'LOW')) ...[
            const SizedBox(height: 18),
            const SectionHeader(
              title: 'Academic Risk Advisories',
              subtitle: 'Faculty-reviewed guidance based on AR2025 metrics',
            ),
            const SizedBox(height: 10),
            ...data.risks.where((r) => r.riskLevel != 'LOW').map(
                  (risk) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: AssessFlowCard(
                      padding: const EdgeInsets.all(14),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.warning_amber_rounded,
                            color: risk.riskLevel == 'HIGH'
                                ? AppColors.danger
                                : AppColors.warning,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        risk.subjectCode,
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleSmall
                                            ?.copyWith(
                                              fontWeight: FontWeight.w700,
                                            ),
                                      ),
                                    ),
                                    StatusBadge(
                                      label: risk.riskLevel,
                                      tone: risk.riskLevel == 'HIGH'
                                          ? BadgeTone.danger
                                          : BadgeTone.warning,
                                      compact: true,
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  risk.advisoryNote,
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall
                                      ?.copyWith(
                                        color: context.palette.textSecondary,
                                      ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
          ],
          const SizedBox(height: 18),
          const SectionHeader(title: 'Recent Announcements'),
          const SizedBox(height: 10),
          if (data.announcements.isEmpty)
            AssessFlowCard(
              padding: const EdgeInsets.all(16),
              child: Text(
                'No academic announcements right now.',
                style: Theme.of(context)
                    .textTheme
                    .bodySmall
                    ?.copyWith(color: context.palette.textSecondary),
              ),
            )
          else
            ...data.announcements.take(4).map(
                  (a) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: AssessFlowCard(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  a.title,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleSmall
                                      ?.copyWith(fontWeight: FontWeight.w700),
                                ),
                              ),
                              StatusBadge(
                                label: a.subjectCode ?? a.scope,
                                tone: a.isPinned
                                    ? BadgeTone.cyan
                                    : BadgeTone.neutral,
                                compact: true,
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            a.content,
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(
                                  color: context.palette.textSecondary,
                                  height: 1.35,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
        ],
      );
    });
  }

  Widget _buildAttendanceTab(
    BuildContext context,
    AsyncValue<StudentOverviewData> asyncData,
  ) {
    return _buildAsyncBody(context, asyncData, (data) {
      final pad = Responsive.horizontalPadding(context);
      return ListView(
        padding: EdgeInsets.fromLTRB(pad, 14, pad, 24),
        children: [
          const SectionHeader(
            title: 'AR2025 Attendance Analytics',
            subtitle: 'Minimum 80% attendance required for exam eligibility',
          ),
          const SizedBox(height: 12),
          ...data.subjectAttendance.map(
            (s) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: AssessFlowCard(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    AnimatedProgressRing(
                      progress: (s.percentage / 100).clamp(0.0, 1.0),
                      size: 62,
                      strokeWidth: 7,
                      label: '${s.percentage.toInt()}%',
                      color: s.ar2025Eligible
                          ? AppColors.success
                          : AppColors.danger,
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${s.code} • ${s.name}',
                            style: Theme.of(context)
                                .textTheme
                                .titleSmall
                                ?.copyWith(fontWeight: FontWeight.w700),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Attended ${s.attended} of ${s.total} effective sessions',
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(
                                  color: context.palette.textSecondary,
                                ),
                          ),
                          const SizedBox(height: 6),
                          StatusBadge(
                            label: s.ar2025Eligible
                                ? 'Eligible (≥ 80%)'
                                : 'Below 80% Threshold',
                            tone: s.ar2025Eligible
                                ? BadgeTone.success
                                : BadgeTone.danger,
                            compact: true,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      );
    });
  }

  Widget _buildMarksTab(
    BuildContext context,
    AsyncValue<StudentOverviewData> asyncData,
  ) {
    return _buildAsyncBody(context, asyncData, (data) {
      final pad = Responsive.horizontalPadding(context);
      return ListView(
        padding: EdgeInsets.fromLTRB(pad, 14, pad, 24),
        children: [
          const SectionHeader(
            title: 'Internal Assessment Marks',
            subtitle: 'AR2025 Continuous Assessment (40-mark scale)',
          ),
          const SizedBox(height: 12),
          if (data.internals.isEmpty)
            AssessFlowCard(
              padding: const EdgeInsets.all(16),
              child: Text(
                'No internal assessment records published yet.',
                style: Theme.of(context)
                    .textTheme
                    .bodySmall
                    ?.copyWith(color: context.palette.textSecondary),
              ),
            )
          else
            ...data.internals.map(
              (m) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: AssessFlowCard(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              '${m.subjectCode} • ${m.subjectName}',
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(fontWeight: FontWeight.w700),
                            ),
                          ),
                          StatusBadge(
                            label:
                                '${m.totalMarks.toStringAsFixed(1)} / ${m.maxMarks.toInt()}',
                            tone: m.totalMarks >= m.maxMarks * 0.5
                                ? BadgeTone.primary
                                : BadgeTone.danger,
                            compact: true,
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        runSpacing: 6,
                        children: [
                          _MiniChip('Assign', m.assignmentMarks),
                          _MiniChip('Quiz', m.quizMarks),
                          _MiniChip('Case', m.caseStudyMarks),
                          _MiniChip('Lab', m.labMarks),
                          _MiniChip('Attend', m.attendanceMarks),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      );
    });
  }

  Widget _buildTasksTab(
    BuildContext context,
    AsyncValue<StudentOverviewData> asyncData,
  ) {
    return _buildAsyncBody(context, asyncData, (data) {
      final pad = Responsive.horizontalPadding(context);
      return ListView(
        padding: EdgeInsets.fromLTRB(pad, 14, pad, 24),
        children: [
          const SectionHeader(title: 'Assignments'),
          const SizedBox(height: 10),
          if (data.assignments.isEmpty)
            AssessFlowCard(
              padding: const EdgeInsets.all(16),
              child: Text(
                'No assignments posted yet.',
                style: Theme.of(context)
                    .textTheme
                    .bodySmall
                    ?.copyWith(color: context.palette.textSecondary),
              ),
            )
          else
            ...data.assignments.map(
              (a) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: AssessFlowCard(
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    children: [
                      Icon(
                        a.isSubmitted
                            ? Icons.check_circle_rounded
                            : Icons.pending_actions_rounded,
                        color: a.isSubmitted
                            ? AppColors.success
                            : AppColors.warning,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              a.title,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(fontWeight: FontWeight.w700),
                            ),
                            Text(
                              '${a.subjectCode} • Max ${a.maxMarks.toInt()} marks',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(
                                    color: context.palette.textSecondary,
                                  ),
                            ),
                          ],
                        ),
                      ),
                      StatusBadge(
                        label: a.statusLabel,
                        tone: a.isSubmitted
                            ? BadgeTone.success
                            : BadgeTone.warning,
                        compact: true,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          const SizedBox(height: 16),
          const SectionHeader(title: 'Online Quizzes'),
          const SizedBox(height: 10),
          if (data.quizzes.isEmpty)
            AssessFlowCard(
              padding: const EdgeInsets.all(16),
              child: Text(
                'No published quizzes right now.',
                style: Theme.of(context)
                    .textTheme
                    .bodySmall
                    ?.copyWith(color: context.palette.textSecondary),
              ),
            )
          else
            ...data.quizzes.map(
              (q) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: AssessFlowCard(
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.quiz_rounded,
                        color: AppColors.electricCyan,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              q.title,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(fontWeight: FontWeight.w700),
                            ),
                            Text(
                              '${q.subjectCode} • ${q.durationMinutes} min',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(
                                    color: context.palette.textSecondary,
                                  ),
                            ),
                          ],
                        ),
                      ),
                      StatusBadge(
                        label: q.hasAttempted
                            ? (q.score != null
                                ? '${q.score!.toStringAsFixed(1)} pts'
                                : 'Submitted')
                            : (q.isOpen ? 'Open' : 'Closed'),
                        tone: q.hasAttempted
                            ? BadgeTone.success
                            : (q.isOpen ? BadgeTone.cyan : BadgeTone.neutral),
                        compact: true,
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      );
    });
  }

  Widget _buildProfileTab(
    BuildContext context,
    AsyncValue<StudentOverviewData> asyncData,
  ) {
    final user = ref.watch(authControllerProvider).user;
    final themeMode = ref.watch(themeModeProvider);
    final pad = Responsive.horizontalPadding(context);

    return ListView(
      padding: EdgeInsets.fromLTRB(pad, 14, pad, 24),
      children: [
        AssessFlowHeroCard(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              CircleAvatar(
                radius: 28,
                backgroundColor: Colors.white.withValues(alpha: 0.2),
                child: Text(
                  user?.initials ?? 'S',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      user?.name ?? 'Student',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                          ),
                    ),
                    Text(
                      user?.email ?? '',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Colors.white.withValues(alpha: 0.85),
                          ),
                    ),
                    const SizedBox(height: 6),
                    StatusBadge(
                      label: asyncData.value?.profile.registerNumber ?? 'Student',
                      tone: BadgeTone.cyan,
                      compact: true,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        AssessFlowCard(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Appearance Mode',
                style: Theme.of(context)
                    .textTheme
                    .titleSmall
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 10),
              SegmentedButton<ThemeMode>(
                segments: const [
                  ButtonSegment(
                    value: ThemeMode.light,
                    label: Text('Light'),
                    icon: Icon(Icons.light_mode_outlined),
                  ),
                  ButtonSegment(
                    value: ThemeMode.system,
                    label: Text('System'),
                    icon: Icon(Icons.settings_brightness_outlined),
                  ),
                  ButtonSegment(
                    value: ThemeMode.dark,
                    label: Text('Dark'),
                    icon: Icon(Icons.dark_mode_outlined),
                  ),
                ],
                selected: {themeMode},
                onSelectionChanged: (selection) => ref
                    .read(themeModeProvider.notifier)
                    .setThemeMode(selection.first),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        AssessFlowPrimaryButton(
          label: 'Sign Out Securely',
          icon: Icons.logout_rounded,
          onPressed: () async {
            await ref.read(authControllerProvider.notifier).signOut();
            if (context.mounted) context.go(AppRoutes.login);
          },
        ),
      ],
    );
  }
}

class _HeroStat extends StatelessWidget {
  const _HeroStat({
    required this.value,
    required this.label,
  });

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w800,
              ),
        ),
        Text(
          label,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: Colors.white.withValues(alpha: 0.78),
              ),
        ),
      ],
    );
  }
}

class _MiniChip extends StatelessWidget {
  const _MiniChip(this.label, this.value);

  final String label;
  final double value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: context.palette.elevatedSurface,
        borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
        border: Border.all(color: context.palette.border),
      ),
      child: Text(
        '$label: ${value.toStringAsFixed(1)}',
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
      ),
    );
  }
}
